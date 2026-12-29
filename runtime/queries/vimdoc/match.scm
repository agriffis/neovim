(block) @match.scope

; Only code blocks which are closed with "<".
(block
  [
    (line
      (codeblock
        ">" @match) .)
    (line_li
      (codeblock
        ">" @match) .)
    (line_li
      (line
        (codeblock
          ">" @match) .) .)
  ]
  .
  "<" @match @_end
  (#eq? @_end "<"))
