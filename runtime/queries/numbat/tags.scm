; Symbols for the document and workspace symbol pickers.

(dimension_decl name: (identifier) @name) @definition.type
(function_decl name: (identifier) @name) @definition.function
(variable_decl name: (identifier) @name) @definition.constant

; The unit name currently lands in an ERROR node (the grammar has no name
; slot for unit declarations yet), so take it from there.
(unit_decl (ERROR (identifier) @name)) @definition.constant
