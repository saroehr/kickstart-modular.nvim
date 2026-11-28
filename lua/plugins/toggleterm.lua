-- A terminal you toggle with Space t t (no global Ctrl-\ mapping, which clashed with floating windows)
return {
  'akinsho/toggleterm.nvim',
  version = '*',
  cmd = { 'ToggleTerm', 'TermExec' },
  keys = {
    { '<leader>tt', '<cmd>ToggleTerm<cr>', desc = '[T]oggle [T]erminal' },
  },
  opts = {
    direction = 'horizontal',
    size = 15,
  },
}
-- vim: ts=2 sts=2 sw=2 et
