-- REPLs in a split: send the current line, a selection, a paragraph or the whole file
-- Python: the project's venv ($VIRTUAL_ENV, then .venv / venv), else Homebrew's python3.
-- Lua: LuaJIT, the same Lua as Neovim (brew install luajit). For Neovim's own Lua API use the
--      built-in `:=expr`, `:'<,'>lua` or `:source %` instead; this REPL can't see `vim`.
-- `# %%` lines split a Python file into cells for <leader>rb / <leader>rn.

local function python_cmd()
  local candidates = {}
  if vim.env.VIRTUAL_ENV then
    table.insert(candidates, vim.env.VIRTUAL_ENV .. '/bin/python')
  end
  local cwd = vim.uv.cwd()
  table.insert(candidates, cwd .. '/.venv/bin/python')
  table.insert(candidates, cwd .. '/venv/bin/python')
  for _, exe in ipairs(candidates) do
    if vim.fn.executable(exe) == 1 then
      return { exe }
    end
  end
  return { 'python3' }
end

-- A Lua REPL runs every line as its own chunk, so a top-level `local x = 1` is gone by the next
-- line. Send top-level (unindented) `local` declarations as REPL globals instead, so values carry
-- over between sends. Indented code (function bodies, blocks) is sent unchanged.
local function lua_format(lines)
  local out = {}
  for _, line in ipairs(lines) do
    line = line:gsub('^local%s+function%s+', 'function ')
    line = line:gsub('^local%s+', '')
    table.insert(out, line)
  end
  if #out > 0 then
    out[#out] = out[#out] .. '\r'
  end
  return out
end

return {
  'Vigemus/iron.nvim',
  cmd = { 'IronRepl', 'IronRestart', 'IronFocus', 'IronHide' },
  keys = {
    { '<leader>rr', desc = '[R]EPL: toggle' },
    { '<leader>rR', desc = '[R]EPL: [R]estart' },
    { '<leader>rl', desc = '[R]EPL: send [L]ine' },
    { '<leader>rs', mode = 'v', desc = '[R]EPL: [S]end selection' },
    { '<leader>rc', desc = '[R]EPL: send motion (e.g. rcip)' },
    { '<leader>rp', desc = '[R]EPL: send [P]aragraph' },
    { '<leader>rf', desc = '[R]EPL: send [F]ile' },
    { '<leader>ru', desc = '[R]EPL: send [U]p to cursor' },
    { '<leader>rb', desc = '[R]EPL: send code [B]lock (# %%)' },
    { '<leader>rn', desc = '[R]EPL: send block, move to [N]ext' },
    { '<leader>ri', desc = '[R]EPL: [I]nterrupt' },
    { '<leader>rx', desc = '[R]EPL: clear' },
    { '<leader>rq', desc = '[R]EPL: [Q]uit' },
  },
  config = function()
    local common = require 'iron.fts.common'
    require('iron.core').setup {
      config = {
        scratch_repl = true,
        repl_definition = {
          python = {
            command = python_cmd,
            format = common.bracketed_paste_python,
            block_dividers = { '# %%', '#%%' },
            env = { PYTHON_BASIC_REPL = '1' }, -- Python 3.13+'s new REPL mangles pasted blocks
          },
          lua = {
            command = { 'luajit' },
            format = lua_format,
          },
        },
        repl_open_cmd = require('iron.view').split.vertical.botright '40%',
      },
      -- Under <leader>r, so they don't collide with Telescope's <leader>s keys
      keymaps = {
        toggle_repl = '<leader>rr',
        restart_repl = '<leader>rR',
        send_line = '<leader>rl',
        visual_send = '<leader>rs',
        send_motion = '<leader>rc',
        send_paragraph = '<leader>rp',
        send_file = '<leader>rf',
        send_until_cursor = '<leader>ru',
        send_code_block = '<leader>rb',
        send_code_block_and_move = '<leader>rn',
        interrupt = '<leader>ri',
        clear = '<leader>rx',
        exit = '<leader>rq',
      },
      highlight = { italic = true },
      ignore_blank_lines = true,
    }
  end,
}
-- vim: ts=2 sts=2 sw=2 et
