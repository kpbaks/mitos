; Rainbow brackets for the parentheses used in calls, argument lists,
; parameter lists, decorators and parenthesized dimension expressions.
; Angle brackets are left out: they are comparison operators as often as
; generic brackets in this grammar.
[
  (arguments)
  (call)
  (decorator)
  (dimension_expr)
  (function_decl)
] @rainbow.scope

[
  "("
  ")"
] @rainbow.bracket
