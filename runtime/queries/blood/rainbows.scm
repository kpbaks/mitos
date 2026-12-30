[
  (parameters)
  (type_parameters)
  (type_arguments)
  (struct_item)
  (enum_item)
  (service_item)
  (trait_item)
  (manifest_item)
  (brace_list)
  (closure_type)
  (fn_type)
  (tuple_type)
  (slice_type)
  (array_type)
  (call_expr)
  (generic_call_expr)
  (index_expr)
  (unit)
  (tuple_expr)
  (list_expr)
  (repeat_expr)
  (construct_expr)
  (block)
  (match_expr)
  (loop_expr)
  (try_expr)
  (catch_expr)
  (provide_expr)
  (scope_expr)
  (all_expr)
  (race_expr)
  (with_timeout_expr)
  (continue_expr)
  (dollar_hole)
  (attribute)
] @rainbow.scope

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @rainbow.bracket

(layer_item
  "{") @rainbow.scope

(impl_item
  "{") @rainbow.scope

(variant
  [
    "("
    "{"
  ]) @rainbow.scope

(type_parameters
  [
    "<"
    ">"
  ] @rainbow.bracket)

(type_arguments
  [
    "<"
    ">"
  ] @rainbow.bracket)
