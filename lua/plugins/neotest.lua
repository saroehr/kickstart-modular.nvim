-- Run tests from inside Neovim, with pass/fail marks next to each test (Python: pytest or unittest)
-- Uses the project's venv ($VIRTUAL_ENV, or a .venv / venv folder), else Homebrew's python3.
-- pytest has to be installed in that environment (pip install pytest).
return {
  'nvim-neotest/neotest',
  dependencies = {
    'nvim-neotest/nvim-nio',
    'nvim-lua/plenary.nvim',
    'nvim-treesitter/nvim-treesitter',
    'nvim-neotest/neotest-python',
  },
  keys = {
    {
      '<leader>Tt',
      function()
        require('neotest').run.run()
      end,
      desc = '[T]est: run nearest',
    },
    {
      '<leader>Tf',
      function()
        require('neotest').run.run(vim.fn.expand '%')
      end,
      desc = '[T]est: run [F]ile',
    },
    {
      '<leader>Ta',
      function()
        require('neotest').run.run(vim.uv.cwd())
      end,
      desc = '[T]est: run [A]ll in project',
    },
    {
      '<leader>Tl',
      function()
        require('neotest').run.run_last()
      end,
      desc = '[T]est: run [L]ast again',
    },
    {
      '<leader>Td',
      function()
        require('neotest').run.run { strategy = 'dap' }
      end,
      desc = '[T]est: [D]ebug nearest',
    },
    {
      '<leader>Tx',
      function()
        require('neotest').run.stop()
      end,
      desc = '[T]est: stop',
    },
    {
      '<leader>Ts',
      function()
        require('neotest').summary.toggle()
      end,
      desc = '[T]est: [S]ummary panel',
    },
    {
      '<leader>To',
      function()
        require('neotest').output.open { enter = true, auto_close = true }
      end,
      desc = '[T]est: [O]utput of nearest',
    },
    {
      '<leader>TO',
      function()
        require('neotest').output_panel.toggle()
      end,
      desc = '[T]est: [O]utput panel',
    },
    {
      '[T',
      function()
        require('neotest').jump.prev { status = 'failed' }
      end,
      desc = 'Previous failed test',
    },
    {
      ']T',
      function()
        require('neotest').jump.next { status = 'failed' }
      end,
      desc = 'Next failed test',
    },
  },
  config = function()
    require('neotest').setup {
      adapters = {
        require 'neotest-python' {
          dap = { justMyCode = false }, -- <leader>Td can step into library code too
        },
      },
    }
  end,
}
-- vim: ts=2 sts=2 sw=2 et
