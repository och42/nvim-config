vim.keymap.set('v', '<Space><Space>', function()
  -- Get the selected text
  local start_pos = vim.fn.getpos("'<")
  local end_pos = vim.fn.getpos("'>")
  print(vim.inspect(start_pos))
  print(vim.inspect(end_pos))
  local lines = vim.api.nvim_buf_get_text(
    0,
    start_pos[2] - 1,
    start_pos[3] - 1,
    end_pos[2] - 1,
    end_pos[3],
    {}
  )

  -- -- Join lines and sanitize
  local text = table.concat(lines, ' ')
  -- text = text:gsub('\\%s*\n%s*', ' ')   -- Remove trailing backslashes and following newlines
  -- text = text:gsub('%s+', ' ')          -- Replace multiple spaces with single space
  -- text = text:gsub('^%s+', '')          -- Trim leading spaces
  -- text = text:gsub('%s+$', '')          -- Trim trailing spaces

  -- Copy to unnamed register
  -- vim.fn.setreg('+', text)
  vim.cmd.normal('<ESC>')  -- Optional: Show a message to confirm
  vim.notify('Selection sanitized and copied to clipboard')
end, { desc = 'Sanitize shell command and copy to clipboard' })

vim.notify([[
hello \
  world \
  asdfghjkl!
]])
