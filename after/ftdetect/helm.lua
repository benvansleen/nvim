-- [nfnl] after/ftdetect/helm.fnl
local function in_chart(ft)
    local function _1_(_241)
        if vim.fs.find("Chart.yaml", { path = vim.fs.dirname(_241), upward = true })[1] then
            return ft
        else
            return nil
        end
    end
    return _1_
end
return vim.filetype.add({
    extension = { gotmpl = "gotmpl" },
    pattern = {
        [".*/templates/.*%.tpl"] = in_chart("helm"),
        [".*/templates/.*%.ya?ml"] = in_chart("helm"),
        [".*/values%.ya?ml"] = in_chart("yaml.helm-values"),
        [".*/values%-.*%.ya?ml"] = in_chart("yaml.helm-values"),
    },
})
