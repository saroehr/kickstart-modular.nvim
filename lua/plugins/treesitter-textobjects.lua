-- Syntax-aware text objects and motions (functions, classes, parameters), from Treesitter
-- The af / if / ac / ic text objects are wired into mini.ai (see kickstart/plugins/mini.lua);
-- this file adds the queries they use, plus motions and parameter swapping:
--   ]f / [f   next / previous function start     ]F / [F   next / previous function end
--   ]] / [[   next / previous class start
--   <leader>a / <leader>A   swap parameter with the next / previous one
return {
  'nvim-treesitter/nvim-treesitter-textobjects',
  branch = 'main', -- must match nvim-treesitter's main branch
  config = function()
    require('nvim-treesitter-textobjects').setup {
      move = { set_jumps = true }, -- jumps go in the jumplist, so Ctrl-o returns
    }

    local move = require 'nvim-treesitter-textobjects.move'
    local function map_move(lhs, fn, query, desc)
      vim.keymap.set({ 'n', 'x', 'o' }, lhs, function()
        fn(query, 'textobjects')
      end, { desc = desc })
    end
    map_move(']f', move.goto_next_start, '@function.outer', 'Next function start')
    map_move('[f', move.goto_previous_start, '@function.outer', 'Previous function start')
    map_move(']F', move.goto_next_end, '@function.outer', 'Next function end')
    map_move('[F', move.goto_previous_end, '@function.outer', 'Previous function end')
    map_move(']]', move.goto_next_start, '@class.outer', 'Next class start')
    map_move('[[', move.goto_previous_start, '@class.outer', 'Previous class start')

    local swap = require 'nvim-treesitter-textobjects.swap'
    vim.keymap.set('n', '<leader>a', function()
      swap.swap_next '@parameter.inner'
    end, { desc = 'Swap parameter with next' })
    vim.keymap.set('n', '<leader>A', function()
      swap.swap_previous '@parameter.inner'
    end, { desc = 'Swap parameter with previous' })
  end,
}
-- vim: ts=2 sts=2 sw=2 et
