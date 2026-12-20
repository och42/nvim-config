vim.lsp.config("ruby_lsp", {
  root_markers = { "Gemfile", ".ruby-lsp", ".git" },
})

vim.lsp.enable("ruby_lsp")
