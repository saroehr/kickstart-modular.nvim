-- Highlight merge conflicts and resolve them with shortcuts
return {
  'akinsho/git-conflict.nvim',
  version = '*',
  event = 'BufReadPre',
  opts = {},
}
-- vim: ts=2 sts=2 sw=2 et
