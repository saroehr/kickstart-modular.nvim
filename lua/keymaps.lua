-- [[ Basic Keymaps ]]
--  See `:help vim.keymap.set()`

-- Clear highlights on search when pressing <Esc> in normal mode
--  See `:help hlsearch`
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')

-- Diagnostic keymaps
vim.keymap.set('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Open diagnostic [Q]uickfix list' })

-- Exit terminal mode in the builtin terminal with a shortcut that is a bit easier
-- for people to discover. Otherwise, you normally need to press <C-\><C-n>, which
-- is not what someone will guess without a bit more experience.
--
-- NOTE: This won't work in all terminal emulators/tmux/etc. Try your own mapping
-- or just use <C-\><C-n> to exit terminal mode
vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

-- TIP: Disable arrow keys in normal mode
-- vim.keymap.set('n', '<left>', '<cmd>echo "Use h to move!!"<CR>')
-- vim.keymap.set('n', '<right>', '<cmd>echo "Use l to move!!"<CR>')
-- vim.keymap.set('n', '<up>', '<cmd>echo "Use k to move!!"<CR>')
-- vim.keymap.set('n', '<down>', '<cmd>echo "Use j to move!!"<CR>')

-- Keybinds to make split navigation easier.
--  Use CTRL+<hjkl> to switch between windows
--
--  See `:help wincmd` for a list of all window commands
vim.keymap.set('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
vim.keymap.set('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
vim.keymap.set('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
vim.keymap.set('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })

-- Undo tree: Neovim 0.12+ ships one as an opt-in built-in plugin (`:help undotree`).
--  Space u opens it (and closes it again); moving the cursor in it moves through your undo history.
--  Works across restarts because `undofile` is on in options.lua.
if vim.fn.has 'nvim-0.12' == 1 then
  vim.keymap.set('n', '<leader>u', function()
    vim.cmd.packadd 'nvim.undotree'
    require('undotree').open()
  end, { desc = '[U]ndo tree' })
end

-- NOTE: Some terminals have colliding keymaps or are not able to send distinct keycodes
-- vim.keymap.set("n", "<C-S-h>", "<C-w>H", { desc = "Move window to the left" })
-- vim.keymap.set("n", "<C-S-l>", "<C-w>L", { desc = "Move window to the right" })
-- vim.keymap.set("n", "<C-S-j>", "<C-w>J", { desc = "Move window to the lower" })
-- vim.keymap.set("n", "<C-S-k>", "<C-w>K", { desc = "Move window to the upper" })

-- [[ Basic Autocommands ]]
--  See `:help lua-guide-autocommands`

-- Highlight when yanking (copying) text
--  Try it with `yap` in normal mode
--  See `:help vim.highlight.on_yank()`
vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  group = vim.api.nvim_create_augroup('kickstart-highlight-yank', { clear = true }),
  callback = function()
    vim.highlight.on_yank()
  end,
})

-- Open help windows in a vertical split on the right, 30% wide
vim.api.nvim_create_autocmd('FileType', {
  desc = 'Open help in a vertical split on the right',
  group = vim.api.nvim_create_augroup('kickstart-help-vertical', { clear = true }),
  pattern = 'help',
  callback = function()
    vim.cmd 'wincmd L'
    vim.cmd('vertical resize ' .. math.floor(vim.o.columns * 0.30)) -- 30% of the terminal width
  end,
})

-- Space h h: start a help lookup (type the topic, press Enter); it opens in the right sidebar
vim.keymap.set('n', '<leader>hh', ':help ', { desc = '[H]elp (right sidebar)' })

-- Quit the current window (:q refuses if there are unsaved changes)
vim.keymap.set('n', '<leader>bq', '<cmd>q<cr>', { desc = '[B]uffer [Q]uit window' })

-- Quit all of Neovim (:qa refuses if any file has unsaved changes)
vim.keymap.set('n', '<leader>bQ', '<cmd>qa<cr>', { desc = '[B]uffer [Q]uit Neovim' })

-- vim: ts=2 sts=2 sw=2 et
