(identifier) @variable

(raw_identifier) @variable

(doc_comment) @comment.block.documentation

(line_comment) @comment.line

(shebang) @comment.line

[
  (string)
  (raw_string)
  (block_string)
  (bytes_string)
  (c_string)
] @string

(char) @constant.character

(escape_sequence) @constant.character.escape

(string_dollar) @constant.character.escape

(interpolation_name) @variable

(number) @constant.numeric

(boolean) @constant.builtin.boolean

(visibility) @keyword.storage.modifier

[
  "namespace"
  "struct"
  "enum"
  "const"
  "test"
  "prop"
  "trait"
  "impl"
  "type"
  "service"
  "shareable"
  "extern"
  "default"
  "layer"
  "bundle"
  "linear"
  "dyn"
  "requires"
  "ensures"
  "needs"
  "fails"
  "where"
  "let"
  "mut"
  "move"
  "view"
  "is"
  "as"
  "in"
  "from"
  "catch"
  "provide"
  "defer"
  "errdefer"
  "fn"
] @keyword

[
  "if"
  "else"
  "match"
  "loop"
  "while"
  "for"
  "continue"
  "return"
  "break"
  "try"
  "assert"
  "fail"
  "scope"
  "fork"
  "all"
  "race"
  "race_ok"
  "with_timeout"
] @keyword.control

(self) @variable.builtin

(self_type) @type.builtin

(type_path) @type

(type_parameter
  name: [
    (identifier)
    (raw_identifier)
  ] @type.parameter)

(scalar_type) @type.builtin

((type_segment
  (identifier) @type.builtin)
  (#any-of? @type.builtin "simd" "buf"))

(struct_item
  name: [
    (identifier)
    (raw_identifier)
  ] @type)

(enum_item
  name: [
    (identifier)
    (raw_identifier)
  ] @type.enum)

(trait_item
  name: [
    (identifier)
    (raw_identifier)
  ] @type)

(type_item
  name: [
    (identifier)
    (raw_identifier)
  ] @type)

(fn_item
  name: [
    (identifier)
    (raw_identifier)
  ] @function)

(member_expr
  property: [
    (identifier)
    (raw_identifier)
  ] @variable.other.member)

(path
  (path_segment)
  "."
  (path_segment
    name: [
      (identifier)
      (raw_identifier)
    ] @variable.other.member))

(field
  name: [
    (identifier)
    (raw_identifier)
  ] @variable.other.member)

(field_initializer
  name: [
    (identifier)
    (raw_identifier)
  ] @variable.other.member)

(parameter
  name: [
    (identifier)
    (raw_identifier)
  ] @variable.parameter)

(closure_parameter
  name: [
    (identifier)
    (raw_identifier)
  ] @variable.parameter)

(block_params
  name: [
    (identifier)
    (raw_identifier)
  ] @variable.parameter)

(call_expr
  function: (primary
    (path
      (path_segment
        [
          (identifier)
          (raw_identifier)
        ] @function.call) .)))

(generic_call_expr
  function: (primary
    (path
      (path_segment
        [
          (identifier)
          (raw_identifier)
        ] @function.call) .)))

(call_expr
  function: (member_expr
    property: [
      (identifier)
      (raw_identifier)
    ] @function.method.call))

(generic_call_expr
  function: (member_expr
    property: [
      (identifier)
      (raw_identifier)
    ] @function.method.call))

(construct_expr
  (path
    (path_segment
      [
        (identifier)
        (raw_identifier)
      ] @constructor) .))

(construct_expr
  (member_expr
    property: [
      (identifier)
      (raw_identifier)
    ] @constructor))

(implicit_variant) @constructor

(manifest_item
  [
    "Package"
    "Workspace"
  ] @constructor)

(variant
  name: [
    (identifier)
    (raw_identifier)
  ] @type.enum.variant)

(attribute) @attribute

(pin) @attribute

(dollar_hole) @string.special.symbol

(quote_open) @keyword

[
  "+"
  "-"
  "*"
  "/"
  "%"
  "&"
  "|"
  "^"
  "!"
  "~"
  ".."
  "..="
  "..."
  "->"
  "=>"
  "=="
  "!="
  "<="
  ">="
  "<<"
  ">>"
  "&&"
  "||"
  "??"
  "+="
  "-="
  "*="
  "/="
  "%="
  "&="
  "|="
  "^="
  "<<="
  ">>="
  "="
  "<"
  ">"
  "?"
] @operator

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

[
  ","
  ";"
  ":"
  "::"
  "."
] @punctuation.delimiter
