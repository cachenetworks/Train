# Train Grammar (v0.1.2)

EBNF for the syntax accepted by the v0.1 parser
([crates/train-parser](../crates/train-parser/src/lib.rs)). Terminals are
quoted. `IDENT`, `INT` and `STRING` are defined in
[SPECIFICATION.md §2](SPECIFICATION.md#2-lexical-structure).

```ebnf
program     = { item } EOF ;
item        = fn_decl | struct_decl | enum_decl | impl_block | depart | carriage | board ;
struct_decl = [ "pub" ] "struct" IDENT "{" [ field { "," field } [ "," ] ] "}" ;
field       = IDENT ":" type ;
enum_decl   = [ "pub" ] "enum" IDENT "{" [ variant { "," variant } [ "," ] ] "}" ;
variant     = IDENT [ "(" [ type { "," type } [ "," ] ] ")" ] ;
impl_block  = "impl" type "{" { [ "pub" ] fn_decl } "}" ;
carriage    = "carriage" IDENT ";" ;            (* first item of a .carriage file *)
board       = "board" IDENT ";" ;
depart      = "depart" block ;
fn_decl     = [ "pub" ] "fn" IDENT "(" [ params ] ")" [ "->" type ] block ;
params      = ( receiver [ "," param { "," param } ] | param { "," param } ) [ "," ] ;
receiver    = "self" | "&" "self" | "&" "mut" "self" ;
param       = [ "mut" ] IDENT ":" type ;
type        = IDENT [ "." IDENT ] ;           (* builtin, Type, or module.Type *)

block       = "{" { stmt } [ expr ] "}" ;
stmt        = let_stmt
            | expr ";"
            | block_like ;                    (* if / while / loop / block: ";" optional *)
let_stmt    = "let" [ "mut" ] IDENT [ ":" type ] "=" expr ";" ;

expr        = assignment ;
assignment  = logic_or [ assign_op expr ] ;
assign_op   = "=" | "+=" | "-=" | "*=" | "/=" | "%=" ;
logic_or    = logic_and { "||" logic_and } ;
logic_and   = comparison { "&&" comparison } ;
comparison  = additive [ cmp_op additive ] ;  (* non-associative *)
cmp_op      = "==" | "!=" | "<" | "<=" | ">" | ">=" ;
additive    = multiplicative { ( "+" | "-" ) multiplicative } ;
multiplicative = unary { ( "*" | "/" | "%" ) unary } ;
unary       = ( "-" | "!" ) unary | postfix ;
postfix     = primary { "." IDENT [ args ] } ;    (* fields, methods, module and type paths *)
primary     = INT | STRING | "true" | "false"
            | IDENT [ args ]
            | struct_lit
            | "(" expr ")"
            | block_like
            | "break" | "continue"
            | "return" [ expr ] ;
args        = "(" [ expr { "," expr } [ "," ] ] ")" ;
struct_lit  = [ IDENT "." ] IDENT "{" [ IDENT ":" expr { "," IDENT ":" expr } [ "," ] ] "}" ;
match_expr  = "match" expr "{" { pattern "=>" expr [ "," ] } "}" ;  (* "," optional after a block-like arm *)
pattern     = "_" | "true" | "false" | [ "-" ] INT
            | IDENT { "." IDENT } [ "(" [ pattern { "," pattern } [ "," ] ] ")" ] ;
block_like  = block
            | "if" expr block [ "else" ( block | if_expr ) ]
            | "while" expr block
            | "loop" block
            | match_expr ;
```

Inside a `STRING`, each `{ ... }` hole contains a single `expr` (with no string
literals in this version).

**Struct literal restriction:** in the condition of `if`/`while` and the
scrutinee of `match`, `Name {` is not parsed as a struct literal (the `{`
starts the body). Parenthesise to use one there: `if (P { a: 1 }).a == 1 { }`.
Elsewhere, `Name {` starts a struct literal only when followed by `}` or `field:`.

## Limits

- Nesting depth of blocks and expressions: 128 (`T0007`).
- Source file size: 64 MiB (`T0006`).
