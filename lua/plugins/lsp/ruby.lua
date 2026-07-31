vim.lsp.config("ruby_lsp", {
  cmd = { "ruby-lsp" },
  filetypes = { "ruby", "eruby" },
  root_markers = { "Gemfile", ".ruby-lsp", ".git" },
  init_options = {
    formatter = "auto",
  },
})

vim.lsp.enable("ruby_lsp")
