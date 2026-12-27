[
  (do_statement)
  (while_statement)
  (repeat_statement)
  (if_statement)
  (for_statement)
  (function_declaration)
  (function_definition)
] @match.scope @match.block.scope

[
  "function"
  "if"
  "elseif"
  "else"
  "for"
  "while"
  "end"
  "repeat"
  "until"
] @match

(do_statement
  "do" @match)

; Go to "end" from these words, but not from "for", "if" or "function" to them.
[
  "do"
  "return"
  "end"
] @match.block

(comment) @match.scope

(comment
  [
    "[["
    "]]"
  ] @match)
