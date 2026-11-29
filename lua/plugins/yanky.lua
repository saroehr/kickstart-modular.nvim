-- Yank history: paste with p, then Ctrl-p / Ctrl-n to cycle older yanks; Space s y to search history
-- Works with the macOS clipboard (clipboard = 'unnamedplus'); no extra install needed
return {
  'gbprod/yanky.nvim',
  dependencies = { 'nvim-telescope/telescope.nvim' },
  opts = {
    ring = {
      history_length = 100,
      storage = 'shada', -- Persist history between sessions using Neovim's built-in ShaDa file
    },
    system_clipboard = {
      sync_with_ring = true, -- Add text copied in other apps (Cmd-C) to the history
    },
    highlight = {
      on_put = true,
      on_yank = false, -- keymaps.lua already highlights yanked text
      timer = 300,
    },
    preserve_cursor_position = {
      enabled = true, -- Keep the cursor in place after yanking (e.g. yip)
    },
  },
  keys = {
    -- Yank and paste through yanky so it can track history
    { 'y', '<Plug>(YankyYank)', mode = { 'n', 'x' }, desc = 'Yank text' },
    { 'p', '<Plug>(YankyPutAfter)', mode = { 'n', 'x' }, desc = 'Put after cursor' },
    { 'P', '<Plug>(YankyPutBefore)', mode = { 'n', 'x' }, desc = 'Put before cursor' },
    { 'gp', '<Plug>(YankyGPutAfter)', mode = { 'n', 'x' }, desc = 'Put after cursor, move past it' },
    { 'gP', '<Plug>(YankyGPutBefore)', mode = { 'n', 'x' }, desc = 'Put before cursor, move past it' },

    -- Right after a paste, swap it for an older or newer entry in the history
    { '<C-p>', '<Plug>(YankyPreviousEntry)', desc = 'Yank history: previous entry' },
    { '<C-n>', '<Plug>(YankyNextEntry)', desc = 'Yank history: next entry' },

    -- Paste on a new line, matching or shifting indentation
    { ']p', '<Plug>(YankyPutIndentAfterLinewise)', desc = 'Put on line below (indented)' },
    { '[p', '<Plug>(YankyPutIndentBeforeLinewise)', desc = 'Put on line above (indented)' },
    { '>p', '<Plug>(YankyPutIndentAfterShiftRight)', desc = 'Put below and indent right' },
    { '<p', '<Plug>(YankyPutIndentAfterShiftLeft)', desc = 'Put below and indent left' },
    { '=p', '<Plug>(YankyPutAfterFilter)', desc = 'Put below and re-indent' },

    -- Searchable yank history in Telescope (Enter = put after, Ctrl-k = put before, Ctrl-x = delete entry)
    {
      '<leader>sy',
      function()
        require('telescope').load_extension 'yank_history'
        require('telescope').extensions.yank_history.yank_history {}
      end,
      desc = '[S]earch [Y]ank history',
    },
  },
}
-- vim: ts=2 sts=2 sw=2 et
