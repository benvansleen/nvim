; Replace Blood's bundled @indent/@outdent query for nvim-treesitter.
(_ ["{" "(" "["]) @indent.begin

; An incomplete block can be part of a single parser error.
((ERROR ["{" "(" "["] @indent.begin)
  (#set! indent.immediate))

["}" ")" "]"] @indent.branch @indent.end
