local lib = require("lib")

-- Ctrl-G copies filename
vim.keymap.set("n", "<C-g>", ":let @+=@%<CR>:file<CR>", { silent = true })
-- Ctrl-S trims trailing whitespace and saves current buffer
vim.keymap.set("n", "<C-s>", lib.trim_whitespace_and_save)
-- Disable spacebar moves cursor
vim.keymap.set({ "n", "x" }, "<Space>", "<Nop>", { silent = true })
-- Disable jump on search
vim.keymap.set("n", "*", ":keepjumps normal! mi*`i<CR>")
vim.keymap.set("n", "g*", ":keepjumps normal! mig*`i<CR>")
-- Ctrl-B inserts fenced code block [INSERT]
vim.keymap.set("i", "<C-b>", lib.insert_fenced_code_block, { noremap = true, silent = true })
-- Shift+Enter inserts new line below cursor [INSERT]
vim.keymap.set("i", "<S-CR>", lib.insert_line_below, { noremap = true, silent = true })
-- Copy selected text to system clipboard [VISUAL]
vim.keymap.set("x", "y", function()
  return vim.v.register == '"' and '"+y' or "y"
end, { expr = true, desc = "Yank to system clipboard" })

-- Highlight yanked text
vim.api.nvim_create_autocmd("TextYankPost", {
  callback = function()
    vim.highlight.on_yank()
  end,
  group = vim.api.nvim_create_augroup("YankHighlight", { clear = true }),
})

