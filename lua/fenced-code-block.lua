local function buf_is_last_line(line)
  local next_line = vim.api.nvim_buf_get_lines(0, line, line + 1, false)[1]
  return next_line and next_line ~= ""
end

local function insert_fenced_block()
  local start_line = vim.api.nvim_win_get_cursor(0)[1]
  vim.api.nvim_buf_set_lines(0, start_line, start_line, false, { "```", "```" })
  vim.api.nvim_win_set_cursor(0, { start_line + 1, 3 })

  local end_line = start_line + 2
  if not buf_is_last_line(end_line) then
    vim.api.nvim_buf_set_lines(0, end_line, end_line, false, { "" })
  end

  vim.cmd("startinsert")
end

vim.keymap.set("i", "<C-b>", insert_fenced_block, { noremap = true, silent = true })
