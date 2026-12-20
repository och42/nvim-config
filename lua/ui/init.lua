require("ui.tabline")

vim.api.nvim_create_autocmd("TextYankPost", {
  callback = function()
    local highlight = vim.hl.hl_op or vim.hl.on_yank
    highlight()
  end,
  group = vim.api.nvim_create_augroup("YankHighlight", { clear = true }),
})
