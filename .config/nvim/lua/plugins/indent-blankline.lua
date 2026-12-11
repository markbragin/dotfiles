return {
  'lukas-reineke/indent-blankline.nvim',
  main = "ibl",
  opts = {
    scope = {
      show_start = false,
      show_end = false,
      highlight = "IblScopeDim",
    },
    -- char_highlight_list = {
    --   "IndentBlanklineIndent1",
    --   "IndentBlanklineIndent2",
    --   "IndentBlanklineIndent3",
    --   "IndentBlanklineIndent4",
    --   "IndentBlanklineIndent5",
    --   "IndentBlanklineIndent6",
    -- }
  },
  config = function(_, opts)
    local hooks = require("ibl.hooks")
    -- re-applied on every :colorscheme change
    hooks.register(hooks.type.HIGHLIGHT_SETUP, function()
      vim.api.nvim_set_hl(0, "IblScopeDim", { fg = "#585b70" }) -- catppuccin-mocha surface2
    end)
    require("ibl").setup(opts)
  end,
}
