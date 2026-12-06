; From irevoire/tree-sitter-numbat at 4d9ce55767f7cc2a0ef97dd070de7e4519920607,
; adapted to Mitos's highlight vocabulary. Where two patterns cover the same
; bytes the later one wins, and inner nodes win over their parents, so broad
; rules come first.

; --------
; Comments
; --------

(line_comment) @comment
(shebang) @comment

; --------
; Literals
; --------

(string) @string
(escape_sequence) @constant.character.escape

(boolean) @constant.builtin.boolean

(number) @constant.numeric

; -----------
; Identifiers
; -----------

(identifier) @variable

(module_import (identifier) @namespace)

; Dimensions name types; dimension expressions also appear in type
; annotations, unit declarations and generic bounds.
(dimension_decl name: (identifier) @type.definition)
(dimension_expr (identifier) @type)
(type_annotation) @type

; ------------
; Declarations
; ------------

(variable_decl
  "let" @keyword.storage
  name: (identifier) @variable.definition)

(dimension_decl "dimension" @keyword.storage.type)

; The unit name currently lands in an ERROR node (the grammar has no name
; slot for unit declarations yet), so capture it there.
(unit_decl "unit" @keyword.storage.type)
(unit_decl (ERROR (identifier) @variable.definition))

(module_import "use" @keyword.control.import)

; The parameter list is an anonymous rule, so bare identifiers of a function
; declaration are parameters. The name and generic parameters are captured
; later so that they win on the same span.
(function_decl (identifier) @variable.parameter)
(function_decl type_parameter: (identifier) @type.parameter)
(function_decl
  "fn" @keyword.function
  name: (identifier) @function.definition)

; --------
; Functions
; --------

(call name: (identifier) @function.call)

(procedure_call
  [
    "print"
    "assert_eq"
    "type"
  ] @function.builtin)

; -----------
; Decorators
; -----------

(decorator
  [
    "@"
    "metric_prefixes"
    "binary_prefixes"
    "aliases"
    (identifier)
  ] @attribute)

; -------
; Keywords
; -------

[
  "if"
  "then"
  "else"
] @keyword.control.conditional

[
  "to"
  "per"
] @keyword.operator

; ---------
; Operators
; ---------

[
  (plus)
  (minus)
  "-"
  (multiply)
  (divide)
  (pow_symbol)
  (unicode_exponent)
  "=="
  "!="
  "≠"
  "<"
  "<="
  "≤"
  ">"
  ">="
  "≥"
  "!"
  "//"
  "->"
  "→"
  "¹"
  "²"
  "³"
  "⁴"
  "⁵"
  "⁶"
  "⁷"
  "⁸"
  "⁹"
  "⁻"
] @operator

; -------------
; Punctuation
; -------------

[
  "("
  ")"
] @punctuation.bracket

[
  ","
  "::"
] @punctuation.delimiter

(function_decl
  type_parameter: [
    "<"
    ">"
  ] @punctuation.bracket)
