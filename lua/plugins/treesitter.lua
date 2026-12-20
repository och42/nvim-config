return {
  "nvim-treesitter/nvim-treesitter",
  build = ":TSUpdate",
  branch = "main",
  lazy = false,
  config = function()
    vim.api.nvim_create_autocmd("FileType", {
      callback = function(event)
        local language = vim.treesitter.language.get_lang(event.match)
        if not language or not vim.treesitter.language.add(language) then
          return
        end

        vim.treesitter.start(event.buf, language)

        if language ~= "ruby" and vim.treesitter.query.get(language, "indents") then
          vim.bo[event.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        elseif vim.bo[event.buf].indentexpr ~= "" then
          -- Indent scripts shipped with Neovim may read regex syntax groups
          vim.bo[event.buf].syntax = "ON"
        end
      end,
    })
  end,
}
