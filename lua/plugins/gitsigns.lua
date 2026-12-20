return {
  "lewis6991/gitsigns.nvim",

  opts = {
    on_attach = function(bufnr)
      local gitsigns = require("gitsigns")
      vim.keymap.set("n", "[c", function()
        if vim.wo.diff then
          vim.cmd.normal({ vim.v.count1 .. "[c", bang = true })
        else
          gitsigns.nav_hunk("prev")
        end
      end, { buffer = bufnr })
      vim.keymap.set("n", "]c", function()
        if vim.wo.diff then
          vim.cmd.normal({ vim.v.count1 .. "]c", bang = true })
        else
          gitsigns.nav_hunk("next")
        end
      end, { buffer = bufnr })
      vim.keymap.set("n", "<Space>cb", function()
        gitsigns.blame_line({ full = true })
      end, { buffer = bufnr, desc = " Blame" })
      vim.keymap.set("n", "<Space>cB", function()
        gitsigns.blame_line({ full = true, ignore_whitespace = true })
      end, { buffer = bufnr, desc = " Blame (ignore whitespace)" })
    end,
  },
}
