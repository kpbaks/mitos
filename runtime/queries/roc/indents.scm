; Roc is a layout-sensitive language: the parser already groups indented
; regions into nodes, so indenting the block-like nodes gives correct levels.
[
  (value_declaration)
  (anon_fun_expr)
  (if_expr)
  (match_expr)
  (match_branch)
  (for_expr)
  (while_expr)
  (expect)
  (record_expr)
  (list_expr)
  (tuple_expr)
  (parenthesized_expr)
  (nominal_record_expr)
  (nominal_methods)
  (packages)
] @indent

; An `else if` nests an if_expr inside the else node on the same line; the
; combined capture cancels its own level so the branch body indents once.
(else (if_expr) @indent @outdent)

[
  "}"
  ")"
  "]"
  "else"
] @outdent
