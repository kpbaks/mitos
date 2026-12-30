[
  (block)
  (parameters)
  (type_parameters)
  (type_arguments)
  (list_expr)
  (call_expr)
  (generic_call_expr)
  (match_expr)
  (struct_item)
  (enum_item)
  (service_item)
  (layer_item)
  (trait_item)
  (impl_item)
  (construct_expr)
  (manifest_item)
  (brace_list)
] @indent

[
  "}"
  "]"
  ")"
] @outdent

(type_parameters
  ">" @outdent)

(type_arguments
  ">" @outdent)

[
  (string)
  (raw_string)
  (block_string)
] @opaque
