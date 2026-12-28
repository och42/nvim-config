return {
  {
    "folke/which-key.nvim",
    opts = {
      preset = "helix",
      filter = function(mapping)
        return mapping.rhs ~= "" and mapping.rhs ~= "<Nop>"
      end,
      spec = {
        { "<Space>", group = " Search…" },
        { "<Space>a", group = " AI assistance…" },
        { "<Space>c", group = " Code…" },
        { "<Space>d", group = " Diagnostics…" },
      },
    },
  },
}
