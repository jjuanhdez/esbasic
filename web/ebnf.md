# Gramática Formal de es>BASIC v0.9.4 (EBNF)

Esta especificación describe la sintaxis completa del lenguaje **es>BASIC v0.9.2** en notación **EBNF** (*Extended Backus-Naur Form*). El lenguaje no distingue entre mayúsculas y minúsculas en palabras clave e identificadores (`case-insensitive`).

## Convenciones de Notación
* `"..."` : Símbolo terminal literal o palabra clave.
* `[ ... ]` : Elemento opcional (0 o 1 vez).
* `{ ... }` : Repetición (0 o más veces).
* `( ... | ... )` : Agrupación y alternancia.
* `(* ... *)` : Nota o regla léxica.

---

## 1. Estructura General del Programa

```ebnf
program         ::= { line } EOF ;

line            ::= [ line_number | label_def ] [ statement_list ] [ comment ] EOL ;

line_number     ::= digits ;
label_def       ::= identifier ":" ;
statement_list  ::= statement { ":" statement } ;
comment         ::= "'" { any_char_except_eol }
                  | "/'" { any_char } "'/" ;
```

---

## 2. Declaraciones de Tipos, Subprogramas y Datos Estáticos

```ebnf
type_decl       ::= "type" identifier EOL
                    { type_field EOL }
                    ( "end" "type" | "endtype" ) ;

type_field      ::= identifier [ "as" type_name ] ;

sub_decl        ::= "sub" identifier [ "(" [ param_list ] ")" ] EOL
                    { line }
                    ( "end" "sub" | "endsub" ) ;

function_decl   ::= "function" identifier [ "(" [ param_list ] ")" ] [ "as" type_name ] EOL
                    { line }
                    ( "end" "function" | "endfunction" ) ;

param_list      ::= param { "," param } ;
param           ::= [ "byval" | "byref" ] identifier [ "(" ")" ] [ "as" type_name ] ;

local_stmt      ::= "local" identifier [ "as" type_name ]
                    { "," identifier [ "as" type_name ] } ;

data_stmt       ::= "data" expression { "," expression } ;
read_stmt       ::= "read" lvalue { "," lvalue } ;
restore_stmt    ::= "restore" [ identifier | line_number ] ;
```

---

## 3. Sentencias Ejecutables (`statement`)

```ebnf
statement       ::= type_decl
                  | sub_decl
                  | function_decl
                  | local_stmt
                  | data_stmt
                  | read_stmt
                  | restore_stmt
                  | dim_stmt
                  | redim_stmt
                  | erase_stmt
                  | assignment_stmt
                  | substr_assign_stmt
                  | incdec_stmt
                  | sub_call_stmt
                  | if_stmt
                  | select_stmt
                  | for_stmt
                  | for_in_stmt
                  | while_stmt
                  | do_loop_stmt
                  | control_jump_stmt
                  | io_console_stmt
                  | io_file_stmt
                  | collection_stmt
                  | system_stmt ;
```

### 3.1 Declaración de Arrays y Estructuras
```ebnf
dim_stmt        ::= "dim" identifier "as" ( type_name | identifier )
                  | "dim" dim_item { "," dim_item } ;

dim_item        ::= identifier "(" [ dim_bounds ] ")"
                    [ "as" identifier | "=" array_init ] ;
dim_bounds      ::= dim_range [ "," dim_range ] ;
dim_range       ::= [ expression "to" ] expression ;
array_init      ::= "{" [ expression { "," expression } ] "}" ;

redim_stmt      ::= "redim" [ "preserve" ] identifier "(" dim_bounds ")" ;
erase_stmt      ::= "erase" identifier { "," identifier } ;
```

### 3.2 Asignaciones, Mutación de Cadenas y Llamadas a `SUB`
```ebnf
assignment_stmt ::= [ "let" ] lvalue assign_op expression ;
assign_op       ::= "=" | "+=" | "-=" | "*=" | "/=" | "\=" | "^=" | "&=" ;

lvalue          ::= identifier [ "." identifier ]
                  | identifier "(" expression [ "," expression ")" ] [ "." identifier ] ;

substr_assign_stmt ::= ( "left$" | "right$" ) "(" identifier "," expression ")" "=" expression
                     | "mid$" "(" identifier "," expression [ "," expression ] ")" "=" expression ;

incdec_stmt     ::= lvalue ( "++" | "--" )
                  | ( "inc" | "dec" ) lvalue [ "," expression ] ;

sub_call_stmt   ::= "call" identifier [ "(" [ arg_list ] ")" ]
                  | identifier "(" [ arg_list ] ")"
                  | identifier arg_list ;
```

### 3.3 Control de Flujo Estructurado y Clásico
```ebnf
if_stmt         ::= "if" expression "then" ( identifier | line_number | inline_if )
                  | "if" expression "then" EOL
                    { line }
                    { "elseif" expression "then" EOL { line } }
                    [ "else" EOL { line } ]
                    ( "end" "if" | "endif" ) ;

inline_if       ::= statement_list [ "else" statement_list ] ;

select_stmt     ::= "select" "case" expression EOL
                    { case_clause }
                    ( "end" "select" | "endselect" | "endsel" ) ;

case_clause     ::= "case" ( "else" | case_item { "," case_item } ) EOL { line } ;
case_item       ::= "is" rel_op expression
                  | expression "to" expression
                  | expression ;

for_stmt        ::= "for" identifier "=" expression "to" expression
                    [ "step" expression ] EOL
                    { line }
                    "next" [ identifier ] ;

for_in_stmt     ::= "for" identifier "in" identifier [ "(" ")" ] EOL
                    { line }
                    "next" [ identifier ] ;

while_stmt      ::= "while" expression EOL
                    { line }
                    "wend" ;

do_loop_stmt    ::= "do" [ ( "while" | "until" ) expression ] EOL
                    { line }
                    "loop" [ ( "while" | "until" ) expression ] ;

control_jump_stmt ::= "goto" ( identifier | line_number )
                    | "gosub" ( identifier | line_number )
                    | "return" [ expression ]
                    | "exit" ( "sub" | "function" | "for" | "while" | "do" )
                    | "break" [ integer ]
                    | "continue" [ integer ]
                    | "cycle" [ integer ] ;
```

### 3.4 Consola, Ficheros, Colecciones y Sistema
```ebnf
io_console_stmt ::= "print" [ "#" expression "," ]
                    [ "using" expression ( ";" | "," ) ]
                    [ print_list ]
                  | "input" [ "#" expression "," ]
                    [ expression ( ";" | "," ) ] identifier { "," identifier }
                  | "line" "input" [ "#" expression "," ]
                    [ expression ";" ] identifier
                  | "cls" | "clear"
                  | ( "color" | "colour" ) expression [ "," expression ]
                  | ( "locate" | "at" ) expression "," expression
                  | "inverse" | "normal" ;

print_list      ::= print_item { ( ";" | "," ) [ print_item ] } ;
print_item      ::= ( "tab" | "spc" | "space" ) "(" expression ")"
                  | "color" "(" expression [ "," expression ] ")"
                  | expression ;

io_file_stmt    ::= "open" expression "for"
                    ( "input" | "output" | "append" | "binary" )
                    "as" [ "#" ] expression
                  | "close" [ [ "#" ] expression { "," [ "#" ] expression } ]
                  | "put" [ "#" ] expression "," [ expression ] ","
                    ( expression | identifier "(" ")" )
                  | "get" [ "#" ] expression "," [ expression ] ","
                    ( lvalue | identifier "(" ")" )
                  | "seek" [ "#" ] expression "," expression
                  | "kill" expression
                  | "name" expression "as" expression ;

collection_stmt ::= "swap" lvalue "," lvalue
                  | "push" identifier "(" ")" "," expression
                  | "append" identifier "(" ")" "," expression
                  | "pop" identifier "(" ")" [ "," lvalue ]
                  | "unshift" identifier "(" ")" "," expression
                  | "shift" identifier "(" ")" [ "," lvalue ]
                  | "insert" identifier "(" ")" "," expression "," expression
                  | "delete" identifier "(" ")" "," expression
                  | "sort" identifier "(" ")"
                    [ "," expression [ "," expression [ "," expression ] ] ]
                  | "reverse" identifier "(" ")"
                  | "unique" identifier "(" ")" "," identifier "(" ")"
                  | "split" identifier "(" ")" "," expression "," expression
                  | "map" identifier "(" ")" "," expression "," identifier "(" ")"
                  | "filter" identifier "(" ")" "," expression "," identifier "(" ")"
                  | "reduce" identifier "(" ")" "," expression "," expression "," lvalue
                  | "dict" identifier
                  | "dset" identifier "," expression "," expression
                  | ( "ddel" | "keyremove" ) identifier "," expression
                  | "dclear" identifier
                  | "dkeys" identifier "," identifier "(" ")"
                  | ( "dvals" | "dvals$" ) identifier "," identifier "(" ")"
                  | "dmerge" identifier "," identifier
                  | "mat" "print" identifier "(" ")"
                    [ ( "," | ";" ) expression ] ;

system_stmt     ::= "import" string_literal
                  | "beep" | "bell"
                  | "alert" [ expression ]
                  | "sound" expression "," expression
                  | "play" expression [ "," expression ]
                  | "playsound" expression [ "," expression ]
                  | "shell" expression
                  | "environ" expression
                  | ( "sleep" | "wait" | "pause" ) [ expression ]
                  | "nop"
                  | "end" | "stop" | "system" [ expression ] ;
```

---

## 4. Expresiones y Precedencia de Operadores

Ordenadas de **menor a mayor precedencia**:

```ebnf
expression      ::= or_expr ;

or_expr         ::= xor_expr { "or" xor_expr } ;
xor_expr        ::= and_expr { "xor" and_expr } ;
and_expr        ::= not_expr { "and" not_expr } ;
not_expr        ::= [ "not" ] bit_or_expr ;

bit_or_expr     ::= bit_xor_expr { "bor" bit_xor_expr } ;
bit_xor_expr    ::= bit_and_expr { "bxor" bit_and_expr } ;
bit_and_expr    ::= rel_expr { "band" rel_expr } ;

rel_expr        ::= sum_expr [ rel_op sum_expr ] ;
rel_op          ::= "=" | "<>" | "<" | ">" | "<=" | ">=" ;

sum_expr        ::= term { ( "+" | "-" | "shl" | "shr" | "&" ) term } ;
term            ::= intdiv_expr { ( "*" | "/" ) intdiv_expr } ;
intdiv_expr     ::= unary_expr { ( "\" | "div" | "mod" | "%" ) unary_expr } ;

unary_expr      ::= [ "+" | "-" | "bnot" ] pow_expr ;
pow_expr        ::= primary [ ( "^" | "**" ) unary_expr ] ;

primary         ::= literal
                  | lambda_expr
                  | func_ref
                  | func_or_array
                  | lvalue
                  | "(" expression ")" ;

func_ref        ::= "@" identifier ;
lambda_expr     ::= "lambda" "(" [ identifier { "," identifier } ] ")"
                    "->" expression ;
func_or_array   ::= identifier "(" [ arg_list ] ")" [ "." identifier ] ;
arg_list        ::= arg_item { "," arg_item } ;
arg_item        ::= [ "#" ] expression
                  | identifier "(" ")" ;
```

---

## 5. Unidades Léxicas (`Tokens`)

```ebnf
literal         ::= number_literal
                  | rational_literal
                  | complex_literal
                  | string_literal
                  | boolean_literal
                  | constant_literal ;

number_literal  ::= digits [ "." digits ] [ ( "e" | "E" ) [ "+" | "-" ] digits ]
                  | "." digits [ ( "e" | "E" ) [ "+" | "-" ] digits ] ;

rational_literal ::= digits "/" digits ( "r" | "R" ) ;
complex_literal ::= number_literal ( "i" | "I" | "j" | "J" ) ;
string_literal  ::= '"' { char_or_escape } '"' ;
boolean_literal ::= "true" | "false" ;

constant_literal ::= "pi" | "tau" | "euler" | "epsilon" | "null"
                   | "inf" | "nan" | "phi" | "sqrt2" | "ln2" | "ln10"
                   | "c_light" | "g_earth" ;

identifier      ::= letter { letter | digit | "_" } [ "$" ] ;
type_name       ::= "integer" | "double" | "single" | "string"
                  | "boolean" | "rational" | "complex" | identifier ;

letter          ::= "A".."Z" | "a".."z" ;
digit           ::= "0".."9" ;
digits          ::= digit { digit } ;
EOL             ::= "\n" | "\r\n" ;
EOF             ::= (* fin de archivo *) ;
```
