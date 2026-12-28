vim.filetype.add({
  extension = {
    gotmpl = "gotmpl",
  },
  pattern = {
    ["values.*%.ya?ml"] = "yaml.helm-values",
  },
})
