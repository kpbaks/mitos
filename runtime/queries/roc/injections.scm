; Inject a language into a string passed to a call named after it, e.g.
; `json "{ ... }"` or `toml "..."`.
(function_call_pnc_expr
  caller: (variable_expr (identifier) @injection.language)
  (const [(multiline_string) (string)] @injection.content)
  (#any-of? @injection.language
    "json"
    "toml"
    "yaml"
    "xml"
    "sql"
    "lua"
    "js"
    "html"
    "css"
    "jq"
    "latex"
    "md"
    "nix"
    "regex"))

; Same for piped calls: `"..." -> json`
(bin_op_expr
  part: (const [(multiline_string) (string)] @injection.content)
  part: (operator "->")
  part: (variable_expr (identifier) @injection.language)
  (#any-of? @injection.language
    "json"
    "toml"
    "yaml"
    "xml"
    "sql"
    "lua"
    "js"
    "html"
    "css"
    "jq"
    "latex"
    "md"
    "nix"
    "regex"))

; Comments get the shared comment grammar (spellcheck, TODO highlighting)
[
  (line_comment)
  (doc_comment)
] @injection.content
(#set! injection.language "comment")
