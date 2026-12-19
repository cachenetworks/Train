# Train Grammar (v0.1.12)

EBNF for the syntax accepted by the v0.1 parser
([crates/train-parser](../crates/train-parser/src/lib.rs)). Terminals are
quoted. `IDENT`, `INT`, `FLOAT`, `CHAR` and `STRING` are defined in
[SPECIFICATION.md §2](SPECIFICATION.md#2-lexical-structure).

```ebnf
program     = { item } EOF ;
item        = fn_decl | unsafe_fn | struct_decl | enum_decl | impl_block | trait_decl | depart | carriage | board | async_fn | foreign_fn | signal_decl ;
trait_decl  = [ "pub" ] "trait" IDENT "{" { "fn" IDENT "(" [ params ] ")" [ "->" type ] ";" } "}" ;
struct_decl = [ "pub" ] "struct" IDENT [ generics ] "{" [ field { "," field } [ "," ] ] "}" ;
field       = [ "pub" ] IDENT ":" type ;
enum_decl   = [ "pub" ] "enum" IDENT [ generics ] "{" [ variant { "," variant } [ "," ] ] "}" ;
variant     = IDENT [ "(" [ type { "," type } [ "," ] ] ")" ] ;
impl_block  = "impl" [ generics ] [ type "for" ] type "{" { [ "pub" ] fn_decl } "}" ;
carriage    = "carriage" IDENT { "." IDENT } ";" ;            (* first item of a .carriage file *)
board       = "board" IDENT { "." IDENT } ";" ;   (* engine.boiler -> engine/boiler.carriage *)
depart      = "depart" block ;
unsafe_fn   = [ "pub" ] "unsafe" "fn" IDENT [ generics ] "(" [ params ] ")" [ "->" type ] block ;
fn_decl     = [ "pub" ] "fn" IDENT [ generics ] "(" [ params ] ")" [ "->" type ] block ;
async_fn    = "async" "fn" IDENT "(" param ")" "->" type block ;
foreign_fn  = "unsafe" "extern" '"C"' "fn" IDENT "(" [ params ] ")" [ "->" type ] ";" ;
signal_decl = "signal" IDENT ":" type ";" ;
generics    = "<" [ generic { "," generic } [ "," ] ] ">" ;
generic     = IDENT [ ":" path { "+" path } ] ;     (* bounds: functions and methods only *)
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
postfix     = primary { "." IDENT [ args ] | "[" expr "]" | "?" } ;  (* fields, methods, paths, indexing, propagation *)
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
Elsewhere, `Name {` starts a struct literal only when followed by `}` or `field:`.

## Collection syntax

`String`, `Vec<T>` and `Slice<T>` use the existing named type and generic
type productions. Constructors and methods use ordinary dotted calls.
Ranges for slicing are two arguments, as in `v.slice(0, 2)`. Vectors and
slices use the same indexing and `for` syntax as arrays.

## Advanced syntax restrictions

See [specification section 11](SPECIFICATION.md#11-advanced-language-unreleased)
for closure body restrictions, contextual iterator and signal syntax,
worker signatures and the scalar-only C ABI.

## Limits

- Nesting depth of blocks and expressions: 128 (`T0007`).
- Source file size: 64 MiB (`T0006`).
