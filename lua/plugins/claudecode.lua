-- Claude Code inside Neovim, using the same IDE protocol as the official VS Code extension
-- Needs the Claude Code CLI (Brewfile: cask "claude-code"); run `claude` once in Terminal to sign in.
-- Claude sees the open file and your selection; proposed edits open as diffs to accept or deny.
-- Keys are under <leader>c because <leader>a / <leader>A swap parameters (treesitter-textobjects.lua).
return {
  'coder/claudecode.nvim',
  cmd = {
    'ClaudeCode',
    'ClaudeCodeFocus',
    'ClaudeCodeSelectModel',
    'ClaudeCodeAdd',
    'ClaudeCodeSend',
    'ClaudeCodeTreeAdd',
    'ClaudeCodeStatus',
    'ClaudeCodeStart',
    'ClaudeCodeStop',
    'ClaudeCodeOpen',
    'ClaudeCodeClose',
    'ClaudeCodeDiffAccept',
    'ClaudeCodeDiffDeny',
    'ClaudeCodeCloseAllDiffs',
  },
  keys = {
    { '<leader>cc', '<cmd>ClaudeCode<cr>', desc = '[C]laude: toggle' },
    { '<leader>cf', '<cmd>ClaudeCodeFocus<cr>', desc = '[C]laude: [F]ocus' },
    { '<leader>cr', '<cmd>ClaudeCode --resume<cr>', desc = '[C]laude: [R]esume a past session' },
    { '<leader>cC', '<cmd>ClaudeCode --continue<cr>', desc = '[C]laude: [C]ontinue last session' },
    { '<leader>cm', '<cmd>ClaudeCodeSelectModel<cr>', desc = '[C]laude: select [M]odel' },
    { '<leader>cb', '<cmd>ClaudeCodeAdd %<cr>', desc = '[C]laude: add current [B]uffer' },
    { '<leader>cs', '<cmd>ClaudeCodeSend<cr>', mode = 'v', desc = '[C]laude: [S]end selection' },
    { '<leader>cs', '<cmd>ClaudeCodeTreeAdd<cr>', ft = 'neo-tree', desc = '[C]laude: add file from explorer' },
    { '<leader>ca', '<cmd>ClaudeCodeDiffAccept<cr>', desc = '[C]laude: [A]ccept diff' },
    { '<leader>cd', '<cmd>ClaudeCodeDiffDeny<cr>', desc = '[C]laude: [D]eny diff' },
  },
  opts = {
    terminal = {
      provider = 'native', -- Neovim's built-in terminal, so snacks.nvim isn't needed
      split_side = 'right',
      split_width_percentage = 0.40, -- same width as the iron.nvim REPL
    },
  },
}
-- vim: ts=2 sts=2 sw=2 et
