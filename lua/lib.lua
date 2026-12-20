local function insert_fenced_code_block()
  local start_line = vim.api.nvim_win_get_cursor(0)[1]
  vim.api.nvim_buf_set_lines(0, start_line, start_line, false, { "```", "```" })
  vim.api.nvim_win_set_cursor(0, { start_line + 1, 3 })

  local end_line = start_line + 2
  local next_line = vim.api.nvim_buf_get_lines(0, end_line, end_line + 1, false)[1]
  if next_line and next_line ~= "" then
    vim.api.nvim_buf_set_lines(0, end_line, end_line, false, { "" })
  end

  vim.cmd("startinsert")
end

local function insert_line_above()
  local row, _ = unpack(vim.api.nvim_win_get_cursor(0))
  -- Insert a newline above the current line
  vim.api.nvim_buf_set_lines(0, row - 1, row - 1, false, { "" })
  -- Set cursor to the beginning of the inserted line
  vim.api.nvim_win_set_cursor(0, { row, 0 })
end

local function trim_whitespace_and_save()
  local view = vim.fn.winsaveview()
  vim.cmd("keepjumps keeppatterns %s/\\s\\+$//e")
  vim.fn.winrestview(view)
  vim.cmd.write()
end

return {
  insert_fenced_code_block = insert_fenced_code_block,
  insert_line_above = insert_line_above,
  trim_whitespace_and_save = trim_whitespace_and_save,
}
