; Scopes: the whole file, and each function declaration (for its parameters).
(source_file) @local.scope
(function_decl) @local.scope

; Definitions. The parameter list is an anonymous rule, so bare identifiers of
; a function declaration are parameters; the name is captured later so that it
; wins on the same span.
(variable_decl name: (identifier) @local.definition.variable)
(function_decl (identifier) @local.definition.variable.parameter)
(function_decl name: (identifier) @local.definition.function)

; References. Identifiers that resolve to nothing (units, dimensions, module
; paths, ...) keep their highlights.scm capture.
(identifier) @local.reference
