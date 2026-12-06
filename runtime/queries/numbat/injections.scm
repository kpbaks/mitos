; Highlight links, TODOs, and similar markers inside comments by reusing the
; dedicated comment grammar (this also makes comment prose spell-checked).
((line_comment) @injection.content
 (#set! injection.language "comment"))
