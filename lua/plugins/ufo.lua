-- Better code folding (collapse functions and classes)
return {
  'kevinhwang91/nvim-ufo',
  dependencies = { 'kevinhwang91/promise-async' },
  event = 'VeryLazy',
  init = function()
    vim.o.foldcolumn = '1'
    vim.o.foldlevel = 99 -- Start with everything unfolded
    vim.o.foldlevelstart = 99
    vim.o.foldenable = true
  end,
  config = function()
    require('ufo').setup {
      provider_selector = function()
        return { 'treesitter', 'indent' }
      end,
    }
    vim.keymap.set('n', 'zR', require('ufo').openAllFolds, { desc = 'Open all folds' })
    vim.keymap.set('n', 'zM', require('ufo').closeAllFolds, { desc = 'Close all folds' })
  end,
}
-- vim: ts=2 sts=2 sw=2 et
