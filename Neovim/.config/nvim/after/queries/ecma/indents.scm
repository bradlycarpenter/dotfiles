; extends

; Upstream dedents a consequence without braces, which is only right if the if_statement also indents. A one-line
; if_statement never does, so the next line would lose a level. This indent cancels that dedent.
((if_statement
  consequence: (_) @indent.begin) @_if
  (#not-kind-eq? @indent.begin statement_block)
  (#not-lua-match? @_if "\n")
  (#set! indent.immediate))
