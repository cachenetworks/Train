# Train Grammar (v2.0.0)

EBNF for the syntax accepted by the v0.1 parser
([crates/train-parser](../crates/train-parser/src/lib.rs)). Terminals are
quoted. `IDENT`, `INT`, `FLOAT`, `CHAR` and `STRING` are defined in
[SPECIFICATION.md §2](SPECIFICATION.md#2-lexical-structure).

```ebnf
program     = { item } EOF ;
item        = fn_decl | unsafe_fn | struct_decl | enum_decl | impl_block | trait_decl | depart | carriage | board | async_fn | foreign_fn | export_fn | signal_decl ;
trait_decl  = [ "pub" ] "trait" IDENT "{" { "fn" IDENT "(" [ params ] ")" [ "->" type ] ";" } "}" ;
struct_decl = [ "pub" ] ( "struct" | "extern" '"C"' ( "struct" | "union" ) ) IDENT [ generics ] "{" [ field { "," field } [ "," ] ] "}" ;
field       = [ "pub" ] IDENT ":" type ;
enum_decl   = [ "pub" ] "enum" IDENT [ generics ] "{" [ variant { "," variant } [ "," ] ] "}" ;
variant     = IDENT [ "(" [ type { "," type } [ "," ] ] ")" ] ;
impl_block  = "impl" [ generics ] [ type "for" ] type "{" { [ "pub" ] [ "unsafe" ] fn_decl } "}" ;   (* no "unsafe" with "for" *)
carriage    = "carriage" IDENT { "." IDENT } ";" ;            (* first item of a .carriage file *)
board       = "board" IDENT { "." IDENT } ";" ;   (* engine.boiler -> engine/boiler.carriage *)
depart      = "depart" block ;
unsafe_fn   = [ "pub" ] "unsafe" "fn" IDENT [ generics ] "(" [ params ] ")" [ "->" type ] block ;
fn_decl     = [ "pub" ] "fn" IDENT [ generics ] "(" [ params ] ")" [ "->" type ] block ;
async_fn    = "async" "fn" IDENT "(" param ")" "->" type block ;
foreign_fn  = [ "pub" ] "unsafe" "extern" '"C"' "fn" IDENT "(" [ params [ "," "..." ] ] ")" [ "->" type ] ";" ;
export_fn   = "pub" "extern" '"C"' "fn" IDENT "(" [ params ] ")" [ "->" type ] block ;
signal_decl = "signal" IDENT ":" type ";" ;
generics    = "<" [ generic { "," generic } [ "," ] ] ">" ;
generic     = IDENT [ ":" path { "+" path } ] ;     (* bounds: functions, methods and inherent impl blocks only *)
path        = IDENT [ "." IDENT ] ;
params      = ( receiver [ "," param { "," param } ] | param { "," param } ) [ "," ] ;
receiver    = "self" | "&" "self" | "&" "mut" "self" ;
param       = [ "mut" ] IDENT ":" type ;
type        = IDENT [ "." IDENT ] [ type_args ]   (* builtin, Type, module.Type, Type<A, B> *)
            | "[" type ";" INT "]"            (* array *)
            | "fn" "(" [ type { "," type } [ "," ] ] ")" [ "->" type ] ;  (* function value *)
type_args   = "<" [ type { "," type } [ "," ] ] ">" ;  (* a closing ">=" splits into ">" "=" *)

block       = "{" { stmt } [ expr ] "}" ;
stmt        = let_stmt
            | expr ";"
            | block_like                     (* block-like expressions: ";" optional *)
            | track_stmt
            | "cancel" IDENT ";" ;              (* contextual; IDENT is a spawn handle *)
track_stmt  = "track" "{" task { task } "}" ;
task        = "let" IDENT "=" IDENT args ";" ;
let_stmt    = "let" [ "mut" ] IDENT [ ":" type ] "=" ( expr | "move" IDENT ) ";"
            | "let" IDENT "=" "&" [ "mut" ] IDENT ";"
            | "let" IDENT "=" closure ";"
            | "let" IDENT "=" "spawn" IDENT args ";" ;   (* contextual `spawn` *)
closure     = ( "||" | "|" closure_param { "," closure_param } "|" ) expr ;
closure_param = IDENT [ ":" type ] ;

expr        = assignment ;
assignment  = logic_or [ assign_op expr ] ;
assign_op   = "=" | "+=" | "-=" | "*=" | "/=" | "%=" ;
logic_or    = logic_and { "||" logic_and } ;
logic_and   = comparison { "&&" comparison } ;
comparison  = additive [ cmp_op additive ] ;  (* non-associative *)
cmp_op      = "==" | "!=" | "<" | "<=" | ">" | ">=" ;
additive    = multiplicative { ( "+" | "-" ) multiplicative } ;
multiplicative = cast { ( "*" | "/" | "%" ) cast } ;
cast        = unary { "as" type } ;          (* no type_args after "as" *)
unary       = ( "-" | "!" ) unary | postfix ;
postfix     = primary { "." IDENT [ args ] | "[" expr "]" | "?" | args } ;  (* fields, methods, paths, indexing, propagation; `args` only after an index or a call *)
primary     = INT | FLOAT | CHAR | STRING | "true" | "false"
            | IDENT [ args ]
            | struct_lit
            | "[" [ expr { "," expr } [ "," ] ] "]"
            | "[" expr ";" INT "]"
            | "(" expr ")"
            | block_like
            | "break" | "continue"
            | "return" [ expr ]
            | "await" IDENT args
            | "await" IDENT                    (* a spawn handle *)
            | "cancelled" "(" ")"              (* inside async fn only *)
            | closure                          (* a function value *)
            | "emit" IDENT "(" expr ")"
            | "listen" IDENT "(" ")" ;
args        = "(" [ expr { "," expr } [ "," ] ] ")" ;
struct_lit  = [ IDENT "." ] IDENT "{" [ IDENT ":" expr { "," IDENT ":" expr } [ "," ] ] "}" ;
match_expr  = "match" expr "{" { pattern "=>" expr [ "," ] } "}" ;  (* "," optional after a block-like arm *)
pattern     = "_" | "true" | "false" | [ "-" ] INT | CHAR
            | IDENT { "." IDENT } [ "(" [ pattern { "," pattern } [ "," ] ] ")" ] ;
block_like  = block
            | "unsafe" "(" STRING ")" block   (* nonempty reason without braces *)
            | "if" expr block [ "else" ( block | if_expr ) ]
            | "while" expr block
            | "loop" block
            | "for" IDENT "in" for_iter block      (* IDENT may be "_" *)
            | match_expr ;
for_iter    = expr [ ( ".." | "..=" ) expr ] ;     (* range, array, vector, slice or contextual iter(value) *)
```

Inside a `STRING`, each `{ ... }` hole contains a single `expr` (with no string
literals in this version).

**Struct literal restriction:** in the condition of `if`/`while`, the
iterator of `for` and the scrutinee of `match`, `Name {` is not parsed as a struct literal (the `{`
starts the body). Parenthesise to use one there: `if (P { a: 1 }).a == 1 { }`.
The restriction does not reach into parentheses, brackets or the braces of a
block: `if { let p = P { a: 1 }; p.a == 1 } { }`.
Elsewhere, `Name {` starts a struct literal only when followed by `}` or `field:`.

## Contextual alternative syntax

The spellings below lower to the same `fn`, `let`, and compound-assignment
AST nodes. They may be mixed in a Train source file. Existing `fn`, `let`,
and `let mut` remain the canonical styles. `function`, `def`, `func`, `var`,
and `const` are contextual, not reserved identifiers.

```ebnf
fn_intro     = "fn" | "function" | "def" | "func" ;
prefix_type  = "i8" | "i16" | "i32" | "i64" | "u8" | "u16" | "u32" | "u64"
             | "f32" | "f64" | "bool" | "char" | "str" ;
c_fn_decl    = [ "pub" ] prefix_type IDENT "(" [ params ] ")" block ;
c_param      = [ "mut" ] prefix_type IDENT ;
js_binding   = ( "var" | "const" ) IDENT [ ":" type ] "=" expr ";" ;
c_binding    = prefix_type IDENT "=" expr ";" ;
postfix_stmt = IDENT ( "+" "+" | "-" "-" ) ";" ;
```

Ordinary function/method introductions also accept `function`, `def`, and
`func`. C-style return type comes first; type-first parameters can appear in
normal signatures. `function f(x: i64): i64` accepts the colon return type,
and `func f(x i64) i64` accepts Go's parameter and result order. `func`
chooses name-first order for parameters without a colon. The existing arrow
return and colon parameter forms remain available. `var` and C-style locals
are mutable, `const` is a block-scoped immutable binding (not compile-time
constant evaluation). Postfix operations apply to a named local as a
statement only, with checked arithmetic. They have no old/new expression
value, and `x--y` still parses exactly as `x - -y`. Existing explicit moves,
loans, typed conversions, overflow and bounds checks are unchanged. All
syntax remains Train, with braces, Train types, and statement semicolons.

### Compact name-first forms (candidate)

See [the compact notation RFC](rfcs/0006-compact-syntax.md). `name :: proc`
is a function declaration; grouped parameters are bounded and each becomes
a normal parameter. `name := expr;` is an inferred mutable binding. The
contextual postfix `or_return` on a non-block-like operand is the original
checked Result propagation (`?`). None of these spellings reserves the new
words globally, changes the AST type system or permits untyped multi-returns.

## Collection syntax

`String`, `Vec<T>` and `Slice<T>` use the existing named type and generic
type productions. Constructors and methods use ordinary dotted calls.
Ranges for slicing are two arguments, as in `v.slice(0, 2)`. Vectors and
slices use the same indexing and `for` syntax as arrays.

## Raw storage primitives

`Raw.alloc(n)`, `Raw.free(a)`, `Raw.read8(a)`, `Raw.write8(a, v)`,
`Raw.read64(a)`, `Raw.write64(a, v)`, `Raw.copy(to, from, n)`,
`Raw.string_addr(s)`, `Raw.string_byte(s, i)`, `Raw.string_from(a, n)` and `Raw.panic("message")` add
no syntax: they are `postfix` method-call forms on the identifier `Raw`. `Raw`
is not a keyword; a local, type or boarded carriage of that name takes
precedence.
See [specification section 9.5](SPECIFICATION.md#95-raw-storage-primitives).

## The core library

`core/prelude.carriage` is an ordinary `carriage` file. It adds no syntax
either: `impl String { ... }` there is the `impl` item of this grammar with
the type name `String`; which items the core library may hold is a check
(T0093), not grammar. See
[specification section 9.7](SPECIFICATION.md#97-the-core-library).

## Advanced syntax restrictions

See [specification section 11](SPECIFICATION.md#11-advanced-language)
for closure body restrictions, contextual iterator and signal syntax,
worker signatures and the scalar-only C ABI.

## Limits

- Nesting depth of blocks and expressions: 128 (`T0007`).
- Source file size: 64 MiB (`T0006`).

## Experimental bootstrap subset

Only bootstrap/main.train uses these productions. Whitespace is ASCII space,
tab, CR or LF and can separate tokens. A separator after let is required.

```ebnf
program = "depart" "{" { statement } "}" EOF ;
statement = "let" SPACE name "=" sum ";" | "say" "(" sum ")" ";" ;
sum = product { ("+" | "-") product } ;
product = atom { ("*" | "/" | "%") atom } ;
atom = digits | name | "-" atom | "(" sum ")" ;
digits = digit { digit } ;
digit = "0" ... "9" ;
name = "a" ... "z" ;
SPACE = (" " | TAB | CR | LF) { " " | TAB | CR | LF } ;
```

## Self-hosting native subset

These productions describe bootstrap/self/compiler.train only. The scanner
skips spaces, tabs, CR, LF, line comments and nested block comments.
A name starts with ASCII letter or underscore, followed by letters,
underscores or digits. Train keywords, rt and say are reserved bindings.

```ebnf
entry = [ "board" name ";" ] { function } "depart" block EOF ;
module = "carriage" name ";" { "pub" function } EOF ;
function = "fn" name "(" [ param { "," param } ] ")" "-" ">" type block ;
param = name ":" type ;
type = scalar | "String" | "Vec" "<" scalar ">" ;
scalar = "bool" | "i8" | "i16" | "i32" | "i64" | "u8" | "u16" | "u32" | "u64" ;
block = "{" { statement } "}" ;
statement = "let" [ "mut" ] name [ ":" ( type | "[" scalar ";" decimal "]" ) ]
            "=" ( expr | array ) ";"
          | name [ "[" expr "]" ] "=" expr ";"
          | name "." ( "push" | "push_str" ) "(" expr ")" ";"
          | "if" expr block [ "else" block ] | "while" expr block
          | "return" expr ";" | "say" "(" expr ")" ";" | expr ";" ;
array = "[" expr ( ";" decimal | { "," expr } ) "]" ;
expr = and { "||" and } ;
and = compare { "&&" compare } ;
compare = sum { ( "==" | "!=" | "<" | ">" | "<=" | ">=" ) sum } ;
sum = product { ( "+" | "-" ) product } ;
product = prefix { ( "*" | "/" | "%" ) prefix } ;
prefix = ( "-" | "!" ) prefix | atom { "as" scalar } ;
atom = decimal | "true" | "false" | "(" expr ")" | name [ "[" expr "]" ]
     | "if" expr "{" expr "}" "else" "{" expr "}"
     | "String" "." ( "new" "(" ")" | "from" "(" expr ")" )
     | "Vec" "." ( "new" "(" ")" | "from" "(" ( array | name ) ")" )
     | name "." ( "len" "(" ")" | "pop" "(" ")" ) | name "[" expr "]"
     | name [ "." name ] "(" [ arg { "," arg } ] ")" ;
arg = expr | runtime_literal ;
```

Decimal tokens contain one or more digits. A literal is range checked
against the type its context expects, and i64 when none is expected. A
literal left operand of a binary operator takes i64. Runtime literals
contain printable ASCII between double quotes, excluding double quotes,
backslashes and question marks.
A string literal containing `{` or `}` is an interpolated String value when
a String is expected. Method calls other than the forms above are rejected.
The type and scope restrictions are in the specification.
