-- Colorschemes. The active one is loaded by the `vim.cmd.colorscheme` call in its `config`.
-- To switch: move the `vim.cmd.colorscheme` line to the theme you want (only one should load it),
-- or try any installed theme on the fly with `:Telescope colorscheme`.
--
-- Both themes need true color, so `vim.opt.termguicolors` must be true (see lua/options.lua).
return {
  { -- Nord (active)
    'gbprod/nord.nvim',
    lazy = false,
    priority = 1000, -- Load before other plugins
    config = function()
      require('nord').setup {}
      vim.cmd.colorscheme 'nord'
    end,
  },

  { -- Tokyo Night (installed but not active)
    -- Styles: 'tokyonight-night', 'tokyonight-storm', 'tokyonight-moon', 'tokyonight-day'
    'folke/tokyonight.nvim',
    priority = 1000,
    config = function()
      ---@diagnostic disable-next-line: missing-fields
      require('tokyonight').setup {
        styles = {
          comments = { italic = false }, -- Disable italics in comments
        },
      }

      -- Disabled: Nord is the active theme. To use this one instead, uncomment the line below
      -- and remove the `vim.cmd.colorscheme 'nord'` line above.
      -- vim.cmd.colorscheme 'tokyonight-night'
    end,
  },
}
-- vim: ts=2 sts=2 sw=2 et
