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
    if format != BinaryFormat::Elf {
        return Err("debug info (-g) is only supported for ELF targets (Linux) so far; CodeView/PDB for Windows and DWARF for Mach-O are not implemented"
            .into());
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
        let section = obj.add_section(segment, id.name().as_bytes().to_vec(), SectionKind::Debug);
        obj.append_section_data(section, w.data.slice(), 1);
        ids.insert(id, section);
        Ok(())
    })?;
    sections.for_each(|id, w| -> Result<(), String> {
        let Some(&section) = ids.get(&id) else { return Ok(()) };
        for r in &w.relocs {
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
