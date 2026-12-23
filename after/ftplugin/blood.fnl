(import-macros {: update-hl-for-fts} :macros)

(set vim.bo.commentstring "// %s")

(update-hl-for-fts [:blood :query]
                   {"@punctuation.bracket" {:link :NonText}
                    "@function.call" {:italic true}})
