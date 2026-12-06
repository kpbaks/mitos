; Function declarations; the body expression (when present) is the inside.
(function_decl) @function.around
(function_decl body: (_) @function.inside)

; Comments: a single comment is the inside, a run of them is the around.
(line_comment) @comment.inside
(line_comment)+ @comment.around
