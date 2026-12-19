//! DWARF debug information: a line table mapping machine code back to Train
//! source, plus one `DW_TAG_subprogram` per function. Written with `gimli`
//! into the object file's `.debug_*` sections, with relocations against the
//! function symbols.

use std::collections::HashMap;

use cranelift_object::object::write::{Relocation, SymbolId};
use cranelift_object::object::{BinaryFormat, RelocationEncoding, RelocationFlags, RelocationKind, SectionKind};
use cranelift_object::ObjectProduct;
use gimli::write::{
    Address, AttributeValue, DwarfUnit, EndianVec, LineProgram, LineString, Range, RangeList, Sections, Writer,
};
use gimli::{Encoding, Format, LineEncoding, RunTimeEndian, SectionId};

use crate::{DebugState, LocateFn};

/// What a relocation in a debug section points at.
#[derive(Clone)]
enum Target {
    Section(SectionId),
    /// Index into the function symbol list.
    Symbol(usize),
}

#[derive(Clone)]
struct Reloc {
    offset: u32,
    size: u8,
    target: Target,
    addend: i64,
}

/// A gimli writer that records relocations instead of resolving addresses.
#[derive(Clone)]
struct RelocWriter {
    data: EndianVec<RunTimeEndian>,
    relocs: Vec<Reloc>,
}

impl Writer for RelocWriter {
    type Endian = RunTimeEndian;

    fn endian(&self) -> RunTimeEndian {
        self.data.endian()
    }

    fn len(&self) -> usize {
        self.data.len()
    }

    fn write(&mut self, bytes: &[u8]) -> gimli::write::Result<()> {
        self.data.write(bytes)
    }

    fn write_at(&mut self, offset: usize, bytes: &[u8]) -> gimli::write::Result<()> {
        self.data.write_at(offset, bytes)
    }

    fn write_address(&mut self, address: Address, size: u8) -> gimli::write::Result<()> {
        match address {
            Address::Constant(v) => self.write_udata(v, size),
            Address::Symbol { symbol, addend } => {
                let offset = self.len() as u32;
                self.relocs.push(Reloc { offset, size, target: Target::Symbol(symbol), addend });
                self.write_udata(0, size)
            }
        }
    }

    fn write_offset(&mut self, val: usize, section: SectionId, size: u8) -> gimli::write::Result<()> {
        let offset = self.len() as u32;
        self.relocs.push(Reloc { offset, size, target: Target::Section(section), addend: val as i64 });
        self.write_udata(0, size)
    }

    fn write_offset_at(&mut self, offset: usize, val: usize, section: SectionId, size: u8) -> gimli::write::Result<()> {
        self.relocs.push(Reloc { offset: offset as u32, size, target: Target::Section(section), addend: val as i64 });
        self.write_udata_at(offset, 0, size)
    }
}

pub(crate) fn write_dwarf(product: &mut ObjectProduct, debug: &DebugState, locate: LocateFn) -> Result<(), String> {
    let format = product.object.format();
    // MSVC's link.exe truncates the `.debug_*` section names in executables,
    // and Windows debuggers read CodeView/PDB rather than DWARF.
    if format == BinaryFormat::Coff {
        return codeview(product, debug, locate);
    }
    if !matches!(format, BinaryFormat::Elf | BinaryFormat::MachO) {
        return Err("unsupported object format for debug info".into());
    }
    let encoding = Encoding { format: Format::Dwarf32, version: 4, address_size: 8 };
    let resolved: Vec<(String, u32, u32)> = debug.locs.iter().map(|&s| locate(s)).collect();
    let cwd = std::env::current_dir().map(|p| p.to_string_lossy().replace('\\', "/")).unwrap_or_else(|_| ".".into());
    let main_file = resolved.first().map_or_else(|| "main.train".to_string(), |r| r.0.clone());

    let mut dwarf = DwarfUnit::new(encoding);
    let mut lines = LineProgram::new(
        encoding,
        LineEncoding::default(),
        LineString::String(cwd.clone().into_bytes()),
        None,
        LineString::String(main_file.clone().into_bytes()),
        None,
    );
    let dir = lines.default_directory();
    let mut files = HashMap::new();
    let mut symbols: Vec<SymbolId> = Vec::new();
    let mut ranges = Vec::new();
    let mut types = HashMap::new();
    for (func, name, size, rows) in &debug.funcs {
        let symbol = symbols.len();
        symbols.push(product.function_symbol(*func));
        let start = Address::Symbol { symbol, addend: 0 };
        lines.begin_sequence(Some(start));
        for &(offset, loc) in rows {
            let Some((path, line, col)) = resolved.get(loc as usize - 1) else { continue };
            let file = *files
                .entry(path.clone())
                .or_insert_with(|| lines.add_file(LineString::String(path.clone().into_bytes()), dir, None));
            let row = lines.row();
            row.address_offset = u64::from(offset);
            row.file = file;
            row.line = u64::from(*line);
            row.column = u64::from(*col);
            lines.generate_row();
        }
        lines.end_sequence(u64::from(*size));
        ranges.push(Range::StartLength { begin: start, length: u64::from(*size) });
        let root = dwarf.unit.root();
        let sub = dwarf.unit.add(root, gimli::DW_TAG_subprogram);
        let entry = dwarf.unit.get_mut(sub);
        entry.set(gimli::DW_AT_name, AttributeValue::String(name.clone().into_bytes()));
        entry.set(gimli::DW_AT_low_pc, AttributeValue::Address(start));
        entry.set(gimli::DW_AT_high_pc, AttributeValue::Udata(u64::from(*size)));
        for local in debug.locals.get(func).into_iter().flatten().filter(|l| !l.name.is_empty()) {
            use train_types::Ty;
            let encoding = match local.ty {
                Ty::Bool => gimli::DW_ATE_boolean,
                Ty::Char => gimli::DW_ATE_UTF,
                t if t.is_float() => gimli::DW_ATE_float,
                t if t.is_signed() => gimli::DW_ATE_signed,
                Ty::U8 | Ty::U16 | Ty::U32 | Ty::U64 => gimli::DW_ATE_unsigned,
                _ => continue,
            };
            let ty = *types.entry(local.ty).or_insert_with(|| {
                let id = dwarf.unit.add(root, gimli::DW_TAG_base_type);
                let e = dwarf.unit.get_mut(id);
                e.set(gimli::DW_AT_name, AttributeValue::String(local.ty.to_string().into_bytes()));
                e.set(gimli::DW_AT_encoding, AttributeValue::Encoding(encoding));
                e.set(
                    gimli::DW_AT_byte_size,
                    AttributeValue::Udata(crate::scalar_ty(local.ty).unwrap().bytes() as u64),
                );
                id
            });
            let tag = if local.parameter { gimli::DW_TAG_formal_parameter } else { gimli::DW_TAG_variable };
            let id = dwarf.unit.add(sub, tag);
            let e = dwarf.unit.get_mut(id);
            e.set(gimli::DW_AT_name, AttributeValue::String(local.name.clone().into_bytes()));
            e.set(gimli::DW_AT_type, AttributeValue::UnitRef(ty));
            if !local.ranges.is_empty() {
                use gimli::write::{Expression, Location, LocationList};
                let list = local
                    .ranges
                    .iter()
                    .map(|&(a, b, r)| {
                        let mut data = Expression::new();
                        data.op_reg(gimli::Register(r));
                        Location::StartLength {
                            begin: Address::Symbol { symbol, addend: a.into() },
                            length: (b - a).into(),
                            data,
                        }
                    })
                    .collect();
                let loc = dwarf.unit.locations.add(LocationList(list));
                dwarf.unit.get_mut(id).set(gimli::DW_AT_location, AttributeValue::LocationListRef(loc));
            }
        }
    }
    dwarf.unit.line_program = lines;
    let range_list = dwarf.unit.ranges.add(RangeList(ranges));
    let root = dwarf.unit.root();
    let entry = dwarf.unit.get_mut(root);
    entry.set(gimli::DW_AT_producer, AttributeValue::String(b"trainc (Train compiler, Cranelift)".to_vec()));
    entry.set(gimli::DW_AT_name, AttributeValue::String(main_file.into_bytes()));
    entry.set(gimli::DW_AT_comp_dir, AttributeValue::String(cwd.into_bytes()));
    entry.set(gimli::DW_AT_low_pc, AttributeValue::Address(Address::Constant(0)));
    entry.set(gimli::DW_AT_ranges, AttributeValue::RangeListRef(range_list));

    let mut sections = Sections::new(RelocWriter { data: EndianVec::new(RunTimeEndian::Little), relocs: Vec::new() });
    dwarf.write(&mut sections).map_err(|e| format!("writing debug info failed: {e}"))?;

    let obj = &mut product.object;
    let mut ids = HashMap::new();
    sections.for_each(|id, w| -> Result<(), String> {
        if w.data.slice().is_empty() {
            return Ok(());
        }
        let segment = obj.segment_name(cranelift_object::object::write::StandardSegment::Debug).to_vec();
        let section = obj.add_section(
            segment,
            if format == BinaryFormat::MachO {
                id.name().replacen(".", "__", 1).into_bytes()
            } else {
                id.name().as_bytes().to_vec()
            },
            SectionKind::Debug,
        );
        obj.append_section_data(section, w.data.slice(), 1);
        ids.insert(id, section);
        Ok(())
    })?;
    sections.for_each(|id, w| -> Result<(), String> {
        let Some(&section) = ids.get(&id) else { return Ok(()) };
        for r in &w.relocs {
            if format == BinaryFormat::MachO && matches!(r.target, Target::Section(_)) {
                let at = r.offset as usize;
                obj.section_mut(section).data_mut()[at..at + r.size as usize]
                    .copy_from_slice(&r.addend.to_le_bytes()[..r.size as usize]);
                continue;
            }
            let (symbol, kind) = match r.target {
                Target::Symbol(i) => (symbols[i], RelocationKind::Absolute),
                Target::Section(s) => {
                    let Some(&target) = ids.get(&s) else { continue };
                    // COFF section-relative offsets use SECREL relocations.
                    let kind = if format == BinaryFormat::Coff {
                        RelocationKind::SectionOffset
                    } else {
                        RelocationKind::Absolute
                    };
                    (obj.section_symbol(target), kind)
                }
            };
            let flags = RelocationFlags::Generic { kind, encoding: RelocationEncoding::Generic, size: r.size * 8 };
            obj.add_relocation(section, Relocation { offset: u64::from(r.offset), symbol, addend: r.addend, flags })
                .map_err(|e| format!("debug info relocation failed: {e}"))?;
        }
        Ok(())
    })
}

// CodeView C13. File IDs are byte offsets into the checksum subsection.
// Each function has a relocated contribution header and per-file line blocks.
fn codeview(product: &mut ObjectProduct, debug: &DebugState, locate: LocateFn) -> Result<(), String> {
    fn word(buf: &mut Vec<u8>, v: u32) {
        buf.extend(v.to_le_bytes());
    }
    fn subsection(buf: &mut Vec<u8>, kind: u32, data: &[u8]) {
        word(buf, kind);
        word(buf, data.len() as u32);
        buf.extend(data);
        buf.resize(buf.len().next_multiple_of(4), 0);
    }
    let mut bytes = 4u32.to_le_bytes().to_vec();
    let mut names = vec![0];
    let mut files = vec![];
    let mut ids = HashMap::new();
    let mut locations = vec![];
    for &span in &debug.locs {
        let (path, line, _) = locate(span);
        let id = *ids.entry(path.clone()).or_insert_with(|| {
            let id = files.len() as u32;
            word(&mut files, names.len() as u32);
            word(&mut files, 0);
            names.extend(path.as_bytes());
            names.push(0);
            id
        });
        locations.push((id, line));
    }
    let mut relocs = vec![];
    for (func, name, size, rows) in &debug.funcs {
        let symbol = product.function_symbol(*func);
        let base = bytes.len() as u64 + 8;
        let mut records = vec![];
        // S_GPROC32, followed by S_LOCAL and register live ranges.
        let mut proc = vec![0; 12];
        word(&mut proc, *size);
        proc.extend([0; 19]);
        proc.extend(name.as_bytes());
        proc.push(0);
        relocs.push((base + 32, symbol));
        cv_record(&mut records, 0x1110, proc)?;
        for local in debug.locals.get(func).into_iter().flatten().filter(|l| !l.name.is_empty()) {
            use train_types::Ty;
            let index = match local.ty {
                Ty::Bool => 0x30,
                Ty::Char => 0x7b,
                Ty::I8 => 0x68,
                Ty::U8 => 0x69,
                Ty::I16 => 0x72,
                Ty::U16 => 0x73,
                Ty::I32 => 0x74,
                Ty::U32 => 0x75,
                Ty::I64 => 0x76,
                Ty::U64 => 0x77,
                Ty::F32 => 0x40,
                Ty::F64 => 0x41,
                _ => continue,
            };
            let mut data = vec![];
            word(&mut data, index);
            data.extend(u16::from(local.parameter).to_le_bytes());
            data.extend(local.name.as_bytes());
            data.push(0);
            cv_record(&mut records, 0x113e, data)?;
            for &(start, end, r) in &local.ranges {
                let arch = product.object.architecture();
                let Some(reg) = cv_register(arch, r, local.ty) else { continue };
                for at in (start..end).step_by(0xf000) {
                    let mut range = vec![];
                    word(&mut range, u32::from(reg));
                    word(&mut range, at);
                    range.extend([0, 0]);
                    range.extend(((end - at).min(0xf000) as u16).to_le_bytes());
                    relocs.push((base + records.len() as u64 + 8, symbol));
                    cv_record(&mut records, 0x1141, range)?;
                }
            }
        }
        cv_record(&mut records, 6, vec![])?;
        subsection(&mut bytes, 0xf1, &records);
        let mut data = vec![0; 8];
        word(&mut data, *size);
        let mut groups: Vec<(u32, Vec<u8>)> = vec![];
        for &(pc, loc) in rows {
            let Some(&(file, line)) = locations.get(loc.wrapping_sub(1) as usize) else { continue };
            if pc >= *size {
                continue;
            }
            if groups.last().is_none_or(|g| g.0 != file) {
                groups.push((file, vec![]));
            }
            let entries = &mut groups.last_mut().unwrap().1;
            word(entries, pc);
            word(entries, 0x80000000 | (line & 0xffffff));
        }
        if groups.is_empty() {
            continue;
        }
        for (id, entries) in groups {
            word(&mut data, id);
            word(&mut data, entries.len() as u32 / 8);
            word(&mut data, entries.len() as u32 + 12);
            data.extend(entries);
        }
        relocs.push((bytes.len() as u64 + 8, product.function_symbol(*func)));
        subsection(&mut bytes, 0xf2, &data);
    }
    subsection(&mut bytes, 0xf4, &files);
    subsection(&mut bytes, 0xf3, &names);
    let obj = &mut product.object;
    let section = obj.add_section(vec![], b".debug$S".to_vec(), SectionKind::Debug);
    obj.append_section_data(section, &bytes, 4);
    for (base, symbol) in relocs {
        for (offset, kind, size) in
            [(base, RelocationKind::SectionOffset, 32), (base + 4, RelocationKind::SectionIndex, 16)]
        {
            let flags = RelocationFlags::Generic { kind, encoding: RelocationEncoding::Generic, size };
            obj.add_relocation(section, Relocation { offset, symbol, addend: 0, flags }).map_err(|e| e.to_string())?;
        }
    }
    Ok(())
}

fn cv_record(buf: &mut Vec<u8>, kind: u16, mut data: Vec<u8>) -> Result<(), String> {
    data.resize(data.len().next_multiple_of(4), 0);
    let len = u16::try_from(data.len() + 2).map_err(|_| "CodeView symbol too long")?;
    buf.extend(len.to_le_bytes());
    buf.extend(kind.to_le_bytes());
    buf.extend(data);
    Ok(())
}

fn cv_register(arch: cranelift_object::object::Architecture, r: u16, t: train_types::Ty) -> Option<u16> {
    use cranelift_object::object::Architecture;
    let width = crate::scalar_ty(t)?.bytes();
    match arch {
        Architecture::X86_64 if (17..=32).contains(&r) => Some(if r < 25 { 154 + r - 17 } else { 252 + r - 25 }),
        Architecture::X86_64 if r < 16 => {
            // DWARF and CodeView order the first eight integer registers differently.
            let i = r as usize;
            Some(match width {
                8 => *[328, 331, 330, 329, 332, 333, 334, 335, 336, 337, 338, 339, 340, 341, 342, 343].get(i)?,
                4 => *[17, 19, 18, 20, 23, 24, 22, 21, 360, 361, 362, 363, 364, 365, 366, 367].get(i)?,
                2 => *[9, 11, 10, 12, 15, 16, 14, 13, 352, 353, 354, 355, 356, 357, 358, 359].get(i)?,
                _ => *[1, 3, 2, 4, 324, 325, 326, 327, 344, 345, 346, 347, 348, 349, 350, 351].get(i)?,
            })
        }
        _ => None,
    }
}
