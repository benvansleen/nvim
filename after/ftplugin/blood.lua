-- [nfnl] after/ftplugin/blood.fnl
vim.bo.commentstring = "// %s"
local theme_42_auto = require("theme")
do
    vim.api.nvim_set_hl(
        0,
        "@punctuation.bracket.blood",
        theme_42_auto["update-hl"]("@punctuation.bracket", { link = "NonText" })
    )
    vim.api.nvim_set_hl(0, "@function.call.blood", theme_42_auto["update-hl"]("@function.call", { italic = true }))
end
vim.api.nvim_set_hl(
    0,
    "@punctuation.bracket.query",
    theme_42_auto["update-hl"]("@punctuation.bracket", { link = "NonText" })
)
return vim.api.nvim_set_hl(0, "@function.call.query", theme_42_auto["update-hl"]("@function.call", { italic = true }))
