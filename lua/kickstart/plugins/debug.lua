-- debug.lua
--
-- Shows how to use the DAP plugin to debug your code.
--
-- Set up for Python (debugpy via nvim-dap-python). Mason installs debugpy;
-- see the tool list in lspconfig.lua. Add other languages' adapters here.

return {
  -- NOTE: Yes, you can install new plugins here!
  'mfussenegger/nvim-dap',
  -- NOTE: And you can specify dependencies as well
  dependencies = {
    -- Creates a beautiful debugger UI
    'rcarriga/nvim-dap-ui',

    -- Required dependency for nvim-dap-ui
    'nvim-neotest/nvim-nio',

    -- Debug adapters are installed by mason-tool-installer (see lspconfig.lua)
    'williamboman/mason.nvim',

    -- Add your own debuggers here
    'mfussenegger/nvim-dap-python',

    -- Shows variable values at the end of each line while stopped in the debugger
    'theHamsta/nvim-dap-virtual-text',
  },
  keys = {
    -- Basic debugging keymaps, feel free to change to your liking!
    {
      '<F5>',
      function()
        require('dap').continue()
      end,
      desc = 'Debug: Start/Continue',
    },
    {
      '<F1>',
      function()
        require('dap').step_into()
      end,
      desc = 'Debug: Step Into',
    },
    {
      '<F2>',
      function()
        require('dap').step_over()
      end,
      desc = 'Debug: Step Over',
    },
    {
      '<F3>',
      function()
        require('dap').step_out()
      end,
      desc = 'Debug: Step Out',
    },
    {
      '<leader>b',
      function()
        require('dap').toggle_breakpoint()
      end,
      desc = 'Debug: Toggle Breakpoint',
    },
    {
      '<leader>B',
      function()
        require('dap').set_breakpoint(vim.fn.input 'Breakpoint condition: ')
      end,
      desc = 'Debug: Set Breakpoint',
    },
    -- Toggle to see last session result. Without this, you can't see session output in case of unhandled exception.
    {
      '<F7>',
      function()
        require('dapui').toggle()
      end,
      desc = 'Debug: See last session result.',
    },
    -- Python: debug the test method or class under the cursor (pytest, unittest or django)
    {
      '<leader>dm',
      function()
        require('dap-python').test_method()
      end,
      ft = 'python',
      desc = '[D]ebug test [M]ethod',
    },
    {
      '<leader>dc',
      function()
        require('dap-python').test_class()
      end,
      ft = 'python',
      desc = '[D]ebug test [C]lass',
    },
  },
  config = function()
    local dap = require 'dap'
    local dapui = require 'dapui'

    -- Show values at the end of the line (`total = add(2, 2)  total = 4`), not inline after the name
    require('nvim-dap-virtual-text').setup { virt_text_pos = 'eol' }

    -- Dap UI setup
    -- For more information, see |:help nvim-dap-ui|
    dapui.setup {
      -- Set icons to characters that are more likely to work in every terminal.
      --    Feel free to remove or use ones that you like more! :)
      --    Don't feel like these are good choices.
      icons = { expanded = '▾', collapsed = '▸', current_frame = '*' },
      controls = {
        icons = {
          pause = '⏸',
          play = '▶',
          step_into = '⏎',
          step_over = '⏭',
          step_out = '⏮',
          step_back = 'b',
          run_last = '▶▶',
          terminate = '⏹',
          disconnect = '⏏',
        },
      },
    }

    -- Breakpoint icons in the sign column (Nerd Font icons when have_nerd_font is set)
    vim.api.nvim_set_hl(0, 'DapBreak', { fg = '#e51400' })
    vim.api.nvim_set_hl(0, 'DapStop', { fg = '#ffcc00' })
    local breakpoint_icons = vim.g.have_nerd_font
        and { Breakpoint = '', BreakpointCondition = '', BreakpointRejected = '', LogPoint = '', Stopped = '' }
      or { Breakpoint = '●', BreakpointCondition = '⊜', BreakpointRejected = '⊘', LogPoint = '◆', Stopped = '⭔' }
    for type, icon in pairs(breakpoint_icons) do
      local tp = 'Dap' .. type
      local hl = (type == 'Stopped') and 'DapStop' or 'DapBreak'
      vim.fn.sign_define(tp, { text = icon, texthl = hl, numhl = hl })
    end

    dap.listeners.after.event_initialized['dapui_config'] = dapui.open
    dap.listeners.before.event_terminated['dapui_config'] = dapui.close
    dap.listeners.before.event_exited['dapui_config'] = dapui.close

    -- Python: use Mason's debugpy. `debugpy-adapter` is on PATH once Mason has installed it;
    -- the venv path is a fallback. The program being debugged runs with your project's
    -- interpreter: dap-python picks up $VIRTUAL_ENV or a .venv / venv folder automatically.
    local debugpy = 'debugpy-adapter'
    if vim.fn.executable(debugpy) == 0 then
      debugpy = vim.fn.stdpath 'data' .. '/mason/packages/debugpy/venv/bin/python'
    end
    require('dap-python').setup(debugpy)
  end,
}
