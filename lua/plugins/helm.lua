-- [nfnl] fnl/plugins/helm.fnl
local theme_42_auto = require("theme")
do
    vim.api.nvim_set_hl(
        0,
        "@punctuation.bracket.helm",
        theme_42_auto["update-hl"]("@punctuation.bracket", { link = "NonText" })
    )
    vim.api.nvim_set_hl(0, "@function.helm", theme_42_auto["update-hl"]("@function", { italic = true }))
    vim.api.nvim_set_hl(0, "@function.builtin.helm", theme_42_auto["update-hl"]("@function.builtin", { bold = true }))
end
vim.api.nvim_set_hl(
    0,
    "@punctuation.bracket.query",
    theme_42_auto["update-hl"]("@punctuation.bracket", { link = "NonText" })
)
vim.api.nvim_set_hl(0, "@function.query", theme_42_auto["update-hl"]("@function", { italic = true }))
return vim.api.nvim_set_hl(
    0,
    "@function.builtin.query",
    theme_42_auto["update-hl"]("@function.builtin", { bold = true })
)
