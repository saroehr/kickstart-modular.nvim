-- Dims the code outside the block you are working in. Toggle with Space t w (or :Twilight).
return {
  'folke/twilight.nvim',
  cmd = { 'Twilight', 'TwilightEnable', 'TwilightDisable' },
  keys = {
    { '<leader>tw', '<cmd>Twilight<cr>', desc = '[T]oggle T[w]ilight' },
  },
  opts = {},
}
-- vim: ts=2 sts=2 sw=2 et
