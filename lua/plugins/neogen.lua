-- Generate docstring templates from a function's signature
-- Python uses Google style, which matches the pydocstyle convention ruff checks (see lspconfig.lua).
-- Tab / Shift-Tab jump between the placeholders (LuaSnip).
return {
  'danymat/neogen',
  dependencies = { 'L3MON4D3/LuaSnip' },
  cmd = 'Neogen',
  keys = {
    {
      '<leader>nd',
      function()
        require('neogen').generate()
      end,
      desc = '[N]ew [D]ocstring (function, class, or file)',
    },
    {
      '<leader>nc',
      function()
        require('neogen').generate { type = 'class' }
      end,
      desc = '[N]ew [C]lass docstring',
    },
  },
  opts = {
    snippet_engine = 'luasnip',
    languages = {
      python = {
        template = {
          annotation_convention = 'google_docstrings',
        },
      },
    },
  },
}
-- vim: ts=2 sts=2 sw=2 et
