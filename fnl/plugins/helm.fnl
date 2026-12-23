(import-macros {: update-hl-for-fts} :macros)

(update-hl-for-fts [:helm :query]
                   {"@punctuation.bracket" {:link :NonText}
                    "@function" {:italic true}
                    "@function.builtin" {:bold true}})
