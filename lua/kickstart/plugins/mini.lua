return {
  { -- Collection of various small independent plugins/modules
    'echasnovski/mini.nvim',
    -- Provides the Treesitter queries behind the af / if / ac / ic text objects below
    dependencies = { 'nvim-treesitter/nvim-treesitter-textobjects' },
    config = function()
      -- Better Around/Inside textobjects
      --
      -- Examples:
      --  - va)  - [V]isually select [A]round [)]paren
      --  - yinq - [Y]ank [I]nside [N]ext [Q]uote
      --  - ci'  - [C]hange [I]nside [']quote
      --  - daf  - [D]elete [A]round [F]unction (the whole definition, from Treesitter)
      --  - vic  - [V]isually select [I]nside [C]lass
      --  - vanf - select the [N]ext function; `l` instead of `n` for the [L]ast (previous) one
      --  - cia  - [C]hange [I]nside [A]rgument (built into mini.ai)
      --  - daF  - [D]elete [A]round a [F]unction call, e.g. `print(x)` (mini.ai's own `f`)
      local ai = require 'mini.ai'
      -- Functions and classes select whole lines (like `dd`), so `daf` leaves no blank, indented line behind
      local function linewise(spec)
        return function(ai_type, id, opts)
          local regions = spec(ai_type, id, opts)
          for _, region in ipairs(type(regions) == 'table' and regions or {}) do
            region.vis_mode = 'V'
          end
          return regions
        end
      end
      ai.setup {
        n_lines = 500,
        custom_textobjects = {
          f = linewise(ai.gen_spec.treesitter { a = '@function.outer', i = '@function.inner' }),
          c = linewise(ai.gen_spec.treesitter { a = '@class.outer', i = '@class.inner' }),
          F = ai.gen_spec.function_call(),
        },
      }

      -- Add/delete/replace surroundings (brackets, quotes, etc.)
      --
      -- - saiw) - [S]urround [A]dd [I]nner [W]ord [)]Paren
      -- - sd'   - [S]urround [D]elete [']quotes
      -- - sr)'  - [S]urround [R]eplace [)] [']
      require('mini.surround').setup()

      -- Notifications and LSP progress popups, bottom right (replaces fidget.nvim)
      local notify = require 'mini.notify'
      notify.setup {
        lsp_progress = { enable = true },
        window = {
          config = function()
            local pad = vim.o.cmdheight + (vim.o.laststatus > 0 and 1 or 0)
            return { anchor = 'SE', col = vim.o.columns, row = vim.o.lines - pad }
          end,
        },
      }
      vim.notify = notify.make_notify()

      -- Tab-style line along the top showing open files (buffers)
      require('mini.tabline').setup { show_icons = vim.g.have_nerd_font }

      -- Buffer shortcuts (same keys as before)
      vim.keymap.set('n', ']b', '<cmd>bnext<cr>', { desc = 'Next buffer' })
      vim.keymap.set('n', '[b', '<cmd>bprevious<cr>', { desc = 'Previous buffer' })
      vim.keymap.set('n', '<leader>bc', '<cmd>bdelete<cr>', { desc = '[B]uffer [C]lose' })

      -- Simple and easy statusline.
      --  You could remove this setup call if you don't like it,
      --  and try some other statusline plugin
      local statusline = require 'mini.statusline'
      -- set use_icons to true if you have a Nerd Font
      statusline.setup { use_icons = vim.g.have_nerd_font }

      -- You can configure sections in the statusline by overriding their
      -- default behavior. For example, here we set the section for
      -- cursor location to LINE:COLUMN
      ---@diagnostic disable-next-line: duplicate-set-field
      statusline.section_location = function()
        return '%2l:%-2v'
      end

      -- ... and there is more!
      --  Check out: https://github.com/echasnovski/mini.nvim
    end,
  },
}
-- vim: ts=2 sts=2 sw=2 et
