(fn_item) @function.around

(fn_item
  body: (_) @function.inside)

(closure
  body: (_) @function.inside) @function.around

(test_item
  body: (block) @test.inside) @test.around

[
  (struct_item)
  (enum_item)
  (trait_item)
  (impl_item)
  (service_item)
  (layer_item)
] @class.around

(parameters
  ((parameter) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(type_parameters
  ((type_parameter) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(call_expr
  ((argument) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(generic_call_expr
  ((argument) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

[
  (field)
  (variant)
  (field_initializer)
  (map_entry)
] @entry.around

[
  (line_comment)
  (doc_comment)
] @comment.inside

(line_comment)+ @comment.around

(doc_comment)+ @comment.around
