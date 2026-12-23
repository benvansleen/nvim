(fn in-chart [ft]
  #(when (-> :Chart.yaml
             (vim.fs.find {:path (vim.fs.dirname $1) :upward true})
             (. 1))
     ft))

(vim.filetype.add {:extension {:gotmpl :gotmpl}
                   :pattern {".*/templates/.*%.tpl" (in-chart :helm)
                             ".*/templates/.*%.ya?ml" (in-chart :helm)
                             ".*/values%.ya?ml" (in-chart :yaml.helm-values)
                             ".*/values%-.*%.ya?ml" (in-chart :yaml.helm-values)}})
