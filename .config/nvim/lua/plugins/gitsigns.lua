return {
  'lewis6991/gitsigns.nvim',
  event = { 'BufReadPre', 'BufNewFile' },
  opts = {
    -- line number highlight / whole-line highlight are off by default;
    -- toggle them with <leader>hl
    on_attach = function(bufnr)
      local gs = require('gitsigns')
      local map = function(lhs, rhs, desc)
        vim.keymap.set('n', lhs, rhs, { buffer = bufnr, desc = desc })
      end
      map(']h', function() gs.nav_hunk('next') end, 'Next git hunk')
      map('[h', function() gs.nav_hunk('prev') end, 'Prev git hunk')
      map('<leader>hp', gs.preview_hunk, 'Preview hunk diff')
      map('<leader>hr', gs.reset_hunk, 'Reset hunk')
      map('<leader>hb', gs.blame_line, 'Blame line')
      map('<leader>hl', function()
        gs.toggle_linehl()
        gs.toggle_numhl()
      end, 'Toggle line highlight')
    end,
  },
}
