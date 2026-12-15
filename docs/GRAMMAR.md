# Train Grammar (v0.1.1)

EBNF for the syntax accepted by the v0.1 parser
([crates/train-parser](../crates/train-parser/src/lib.rs)). Terminals are
quoted. `IDENT`, `INT` and `STRING` are defined in
[SPECIFICATION.md §2](SPECIFICATION.md#2-lexical-structure).

```ebnf
program     = { item } EOF ;
item        = fn_decl | depart | carriage | board ;
carriage    = "carriage" IDENT ";" ;            (* first item of a .carriage file *)
board       = "board" IDENT ";" ;
depart      = "depart" block ;
fn_decl     = [ "pub" ] "fn" IDENT "(" [ param { "," param } [ "," ] ] ")" [ "->" type ] block ;
param       = [ "mut" ] IDENT ":" type ;
type        = IDENT ;                         (* i8..i64, u8..u64, bool, str *)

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
unary       = ( "-" | "!" ) unary | primary ;
primary     = INT | STRING | "true" | "false"
            | IDENT [ args ]
            | IDENT "." IDENT args                (* module-qualified call *)
            | "(" expr ")"
            | block_like
            | "break" | "continue"
            | "return" [ expr ] ;
args        = "(" [ expr { "," expr } [ "," ] ] ")" ;
block_like  = block
            | "if" expr block [ "else" ( block | if_expr ) ]
            | "while" expr block
            | "loop" block ;
```

Inside a `STRING`, each `{ ... }` hole contains a single `expr` (with no string
literals in this version).

## Limits

- Nesting depth of blocks and expressions: 128 (`T0007`).
- Source file size: 64 MiB (`T0006`).
