return {

  { -- Linting
    'mfussenegger/nvim-lint',
    event = { 'BufReadPre', 'BufNewFile' },
    config = function()
      local lint = require 'lint'

      -- selene finds selene.toml and neovim.yml from the folder it runs in. Run it from the nvim config
      -- folder so those settings apply no matter where nvim was started or how the file was opened.
      lint.linters.selene.cwd = vim.fn.stdpath 'config'
      -- zsh: ShellCheck does not support zsh, so use zsh's own syntax check (`zsh -n`, same as `zlint`)
      lint.linters.zsh_n = {
        name = 'zsh_n',
        cmd = 'zsh',
        stdin = false,
        append_fname = true,
        args = { '-n' },
        stream = 'stderr',
        ignore_exitcode = true, -- zsh -n exits non-zero when it finds errors
        parser = require('lint.parser').from_pattern('^[^:]+:(%d+): (.+)$', { 'lnum', 'message' }, nil, {
          source = 'zsh -n',
          severity = vim.diagnostic.severity.ERROR,
        }),
      }

      -- yamllint: a project's .yamllint file wins; otherwise use the lenient defaults in
      -- yamllint.yaml at the root of this config (unless YAMLLINT_CONFIG_FILE is already set).
      if not vim.env.YAMLLINT_CONFIG_FILE then
        vim.env.YAMLLINT_CONFIG_FILE = vim.fn.stdpath 'config' .. '/yamllint.yaml'
      end

      lint.linters_by_ft = {
        -- markdown = { 'markdownlint' }, -- Disabled: the markdownlint tool is not installed
        lua = { 'selene' }, -- config: selene.toml + neovim.yml in the config root
        sh = { 'shellcheck' },
        yaml = { 'yamllint' },
        json = { 'jq' }, -- syntax errors in strict JSON
        bash = { 'shellcheck' },
        zsh = { 'zsh_n' },
      }

      -- To allow other plugins to add linters to require('lint').linters_by_ft,
      -- instead set linters_by_ft like this:
      -- lint.linters_by_ft = lint.linters_by_ft or {}
      -- lint.linters_by_ft['markdown'] = { 'markdownlint' }
      --
      -- However, note that this will enable a set of default linters,
      -- which will cause errors unless these tools are available:
      -- {
      --   clojure = { "clj-kondo" },
      --   dockerfile = { "hadolint" },
      --   inko = { "inko" },
      --   janet = { "janet" },
      --   json = { "jsonlint" },
      --   markdown = { "vale" },
      --   rst = { "vale" },
      --   ruby = { "ruby" },
      --   terraform = { "tflint" },
      --   text = { "vale" }
      -- }
      --
      -- You can disable the default linters by setting their filetypes to nil:
      -- lint.linters_by_ft['clojure'] = nil
      -- lint.linters_by_ft['dockerfile'] = nil
      -- lint.linters_by_ft['inko'] = nil
      -- lint.linters_by_ft['janet'] = nil
      -- lint.linters_by_ft['json'] = nil
      -- lint.linters_by_ft['markdown'] = nil
      -- lint.linters_by_ft['rst'] = nil
      -- lint.linters_by_ft['ruby'] = nil
      -- lint.linters_by_ft['terraform'] = nil
      -- lint.linters_by_ft['text'] = nil

      -- Create autocommand which carries out the actual linting
      -- on the specified events.
      local lint_augroup = vim.api.nvim_create_augroup('lint', { clear = true })
      vim.api.nvim_create_autocmd({ 'BufEnter', 'BufWritePost', 'InsertLeave' }, {
        group = lint_augroup,
        callback = function()
          -- Only run the linter in buffers that you can modify in order to
          -- avoid superfluous noise, notably within the handy LSP pop-ups that
          -- describe the hovered symbol using Markdown.
          if not vim.opt_local.modifiable:get() then
            return
          end
          -- Only run linters whose program is installed. Right after a fresh setup, Mason may still
          -- be installing them, and nvim-lint would otherwise show "Error running <linter>".
          local names = {}
          for _, ft in ipairs(vim.split(vim.bo.filetype, '.', { plain = true })) do
            for _, name in ipairs(lint.linters_by_ft[ft] or {}) do
              local linter = lint.linters[name]
              if type(linter) == 'function' then
                linter = linter()
              end
              local cmd = linter and linter.cmd
              if type(cmd) == 'function' then
                cmd = cmd()
              end
              if cmd and vim.fn.executable(cmd) == 1 then
                table.insert(names, name)
              end
            end
          end
          if #names > 0 then
            lint.try_lint(names)
          end
        end,
      })
    end,
  },
}
