--  NOTE: Must happen before plugins are loaded (otherwise wrong leader will be used)
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

vim.keymap.set('n', '<leader>pv', vim.cmd.Ex)

vim.g.have_nerd_font = false

-- NOTE: You can change these options as you wish!
--  For more options, you can see `:help option-list`

-- Make line numbers default
vim.opt.number = true
-- You can also add relative line numbers, to help with jumping.
--  Experiment for yourself to see if you like it!
-- vim.opt.relativenumber = true

-- Enable mouse mode, can be useful for resizing splits for example!
-- vim.opt.mouse = 'a'

-- Don't show the mode, since it's already in the status line
vim.opt.showmode = false

-- Sync clipboard between OS and Neovim.
--  Schedule the setting after `UiEnter` because it can increase startup-time.
--  Remove this option if you want your OS clipboard to remain independent.
--  See `:help 'clipboard'`
vim.schedule(function()
  vim.opt.clipboard = 'unnamedplus'
end)

-- Enable break indent
vim.opt.breakindent = true

-- Save undo history
vim.opt.undofile = true

-- Case-insensitive searching UNLESS \C or one or more capital letters in the search term
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Keep signcolumn on by default
vim.opt.signcolumn = 'yes'

-- Decrease update time
vim.opt.updatetime = 250

-- Decrease mapped sequence wait time
vim.opt.timeoutlen = 300

-- Configure how new splits should be opened
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.diffopt:append 'vertical'

-- Sets how neovim will display certain whitespace characters in the editor.
--  See `:help 'list'`
--  and `:help 'listchars'`
-- vim.opt.list = true
-- vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }

-- Preview substitutions live, as you type!
vim.opt.inccommand = 'split'

-- Show which line your cursor is on
vim.opt.cursorline = true

-- Minimal number of screen lines to keep above and below the cursor.
vim.opt.scrolloff = 10

-- if performing an operation that would fail due to unsaved changes in the buffer (like `:q`),
-- instead raise a dialog asking if you wish to save the current file(s)
-- See `:help 'confirm'`
vim.opt.confirm = true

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

--  See `:help wincmd` for a list of all window commands

-- #############################################################################################################
-- #############################################################################################################
-- #############################################################################################################
-- #############################################################################################################
-- #############################################################################################################
-- #############################################################################################################
-- #############################################################################################################
-- My own borked shit
vim.keymap.set('n', '<leader>wh', '<C-W>h')
vim.keymap.set('n', '<leader>wj', '<C-W>j')
vim.keymap.set('n', '<leader>wk', '<C-W>k')
vim.keymap.set('n', '<leader>wl', '<C-W>l')

vim.keymap.set('n', '<leader>w<Up>', '<C-W><Up>')
vim.keymap.set('n', '<leader>w<Down>', '<C-W><Down>')
vim.keymap.set('n', '<leader>w<Left>', '<C-W><Left>')
vim.keymap.set('n', '<leader>w<Right>', '<C-W><Right>')

vim.keymap.set('n', '<leader>wc', '<C-W>c')
vim.keymap.set('n', '<leader>wv', '<C-W>v')
vim.keymap.set('n', '<leader>wn', '<C-W>n')
vim.keymap.set('n', '<leader>ws', '<C-W>s')

--
vim.keymap.set('n', 'gb', '<C-O>')

vim.keymap.set('n', '<leader>bt', '<cmd>BlamerToggle<CR>')

-- Xcodebuild
vim.keymap.set('n', '<leader>xl', '<cmd>XcodebuildToggleLogs<cr>', { desc = 'Toggle Xcodebuild Logs' })
vim.keymap.set('n', '<leader>xb', '<cmd>XcodebuildBuild<cr>', { desc = 'Build Project' })
vim.keymap.set('n', '<leader>xr', '<cmd>XcodebuildBuildRun<cr>', { desc = 'Build & Run Project' })
vim.keymap.set('n', '<leader>xt', '<cmd>XcodebuildTest<cr>', { desc = 'Run Tests' })
vim.keymap.set('n', '<leader>xT', '<cmd>XcodebuildTestClass<cr>', { desc = 'Run This Test Class' })
vim.keymap.set('n', '<leader>X', '<cmd>XcodebuildPicker<cr>', { desc = 'Show All Xcodebuild Actions' })
vim.keymap.set('n', '<leader>xd', '<cmd>XcodebuildSelectDevice<cr>', { desc = 'Select Device' })
vim.keymap.set('n', '<leader>xp', '<cmd>XcodebuildSelectTestPlan<cr>', { desc = 'Select Test Plan' })
vim.keymap.set('n', '<leader>xc', '<cmd>XcodebuildToggleCodeCoverage<cr>', { desc = 'Toggle Code Coverage' })
vim.keymap.set('n', '<leader>xC', '<cmd>XcodebuildShowCodeCoverageReport<cr>', { desc = 'Show Code Coverage Report' })
vim.keymap.set('n', '<leader>xq', '<cmd>Telescope quickfix<cr>', { desc = 'Show QuickFix List' })

-- Map <Leader>tg to run the 'tuist generate' command in a terminal buffer
vim.keymap.set('n', '<leader>xg', "<cmd>call jobstart('tuist generate --no-open')<cr>", { desc = 'Generate Project' })
vim.keymap.set('n', '<leader>xte', "<cmd>call jobstart('tuist edit')<cr>", { desc = 'Generate Project' })

-- Regenerate tuist and build
vim.keymap.set('n', '<leader>xrr', function()
  vim.cmd "call jobstart('tuist generate --no-open')"
  vim.cmd 'XcodebuildBuild'
end, { noremap = true })

vim.opt.relativenumber = true

-- #############################################################################################################
-- #############################################################################################################
-- #############################################################################################################
-- #############################################################################################################
-- #############################################################################################################
-- #############################################################################################################
-- #############################################################################################################

vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  group = vim.api.nvim_create_augroup('kickstart-highlight-yank', { clear = true }),
  callback = function()
    vim.highlight.on_yank()
  end,
})

local lazypath = vim.fn.stdpath 'data' .. '/lazy/lazy.nvim'
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = 'https://github.com/folke/lazy.nvim.git'
  local out = vim.fn.system { 'git', 'clone', '--filter=blob:none', '--branch=stable', lazyrepo, lazypath }
  if vim.v.shell_error ~= 0 then
    error('Error cloning lazy.nvim:\n' .. out)
  end
end ---@diagnostic disable-next-line: undefined-field
vim.opt.rtp:prepend(lazypath)

-- NOTE: Here is where you install your plugins.
require('lazy').setup({
  -- NOTE: Plugins can be added with a link (or for a github repo: 'owner/repo' link).
  -- 'tpope/vim-sleuth', -- Detect tabstop and shiftwidth automatically
  -- ^^ damn thing was wreaking havoc in .java files
  { -- Adds git related signs to the gutter, as well as utilities for managing changes
    'lewis6991/gitsigns.nvim',
    opts = {
      signs = {
        add = { text = '+' },
        change = { text = '~' },
        delete = { text = '_' },
        topdelete = { text = '‾' },
        changedelete = { text = '~' },
      },
    },
  },
  { -- Useful plugin to show you pending keybinds.
    'folke/which-key.nvim',
    event = 'VimEnter', -- Sets the loading event to 'VimEnter'
    opts = {
      -- delay between pressing a key and opening which-key (milliseconds)
      -- this setting is independent of vim.opt.timeoutlen
      delay = 0,
      icons = {
        -- set icon mappings to true if you have a Nerd Font
        mappings = vim.g.have_nerd_font,
        -- If you are using a Nerd Font: set icons.keys to an empty table which will use the
        -- default which-key.nvim defined Nerd Font icons, otherwise define a string table
        keys = vim.g.have_nerd_font and {} or {
          Up = '<Up> ',
          Down = '<Down> ',
          Left = '<Left> ',
          Right = '<Right> ',
          C = '<C-…> ',
          M = '<M-…> ',
          D = '<D-…> ',
          S = '<S-…> ',
          CR = '<CR> ',
          Esc = '<Esc> ',
          ScrollWheelDown = '<ScrollWheelDown> ',
          ScrollWheelUp = '<ScrollWheelUp> ',
          NL = '<NL> ',
          BS = '<BS> ',
          Space = '<Space> ',
          Tab = '<Tab> ',
          F1 = '<F1>',
          F2 = '<F2>',
          F3 = '<F3>',
          F4 = '<F4>',
          F5 = '<F5>',
          F6 = '<F6>',
          F7 = '<F7>',
          F8 = '<F8>',
          F9 = '<F9>',
          F10 = '<F10>',
          F11 = '<F11>',
          F12 = '<F12>',
        },
      },

      -- Document existing key chains
      spec = {
        { '<leader>c', group = '[C]ode', mode = { 'n', 'x' } },
        { '<leader>d', group = '[D]ocument' },
        { '<leader>r', group = '[R]ename' },
        { '<leader>s', group = '[S]earch' },
        { '<leader>w', group = '[W]orkspace' },
        { '<leader>t', group = '[T]oggle' },
        { '<leader>h', group = 'Git [H]unk', mode = { 'n', 'v' } },
      },
    },
  },
  { -- Fuzzy Finder (files, lsp, etc)
    'nvim-telescope/telescope.nvim',
    event = 'VimEnter',
    dependencies = {
      'nvim-lua/plenary.nvim',
      { -- If encountering errors, see telescope-fzf-native README for installation instructions
        'nvim-telescope/telescope-fzf-native.nvim',

        build = 'make',

        cond = function()
          return vim.fn.executable 'make' == 1
        end,
      },
      { 'nvim-telescope/telescope-ui-select.nvim' },

      -- Useful for getting pretty icons, but requires a Nerd Font.
      { 'nvim-tree/nvim-web-devicons', enabled = vim.g.have_nerd_font },
    },
    config = function()
      require('telescope').setup {
        extensions = {
          ['ui-select'] = {
            require('telescope.themes').get_dropdown(),
          },
        },
      }

      -- Enable Telescope extensions if they are installed
      pcall(require('telescope').load_extension, 'fzf')
      pcall(require('telescope').load_extension, 'ui-select')

      local builtin = require 'telescope.builtin'

      -- My Shit
      vim.keymap.set('n', '<leader>pf', builtin.find_files, {})
      vim.keymap.set('n', '<C-p>', builtin.git_files, {})
      vim.keymap.set('n', '<leader>ps', function()
        builtin.grep_string { search = vim.fn.input 'Grep > ' }
      end)
      -- End My Shit

      -- See `:help telescope.builtin`
      vim.keymap.set('n', '<leader>sh', builtin.help_tags, { desc = '[S]earch [H]elp' })
      vim.keymap.set('n', '<leader>sk', builtin.keymaps, { desc = '[S]earch [K]eymaps' })
      vim.keymap.set('n', '<leader>sf', builtin.find_files, { desc = '[S]earch [F]iles' })
      vim.keymap.set('n', '<leader>ss', builtin.builtin, { desc = '[S]earch [S]elect Telescope' })
      vim.keymap.set('n', '<leader>sw', builtin.grep_string, { desc = '[S]earch current [W]ord' })
      vim.keymap.set('n', '<leader>sg', builtin.live_grep, { desc = '[S]earch by [G]rep' })
      vim.keymap.set('n', '<leader>sd', builtin.diagnostics, { desc = '[S]earch [D]iagnostics' })
      vim.keymap.set('n', '<leader>sr', builtin.resume, { desc = '[S]earch [R]esume' })
      vim.keymap.set('n', '<leader>s.', builtin.oldfiles, { desc = '[S]earch Recent Files ("." for repeat)' })
      vim.keymap.set('n', '<leader><leader>', builtin.buffers, { desc = '[ ] Find existing buffers' })

      vim.keymap.set('n', '<leader>/', function()
        builtin.current_buffer_fuzzy_find(require('telescope.themes').get_dropdown {
          winblend = 10,
          previewer = false,
        })
      end, { desc = '[/] Fuzzily search in current buffer' })

      vim.keymap.set('n', '<leader>s/', function()
        builtin.live_grep {
          grep_open_files = true,
          prompt_title = 'Live Grep in Open Files',
        }
      end, { desc = '[S]earch [/] in Open Files' })

      -- Shortcut for searching your Neovim configuration files
      vim.keymap.set('n', '<leader>sn', function()
        builtin.find_files { cwd = vim.fn.stdpath 'config' }
      end, { desc = '[S]earch [N]eovim files' })
    end,
  },
  { -- Autocompletion
    'hrsh7th/nvim-cmp',
    event = 'InsertEnter',
    dependencies = {
      -- Snippet Engine & its associated nvim-cmp source
      {
        'L3MON4D3/LuaSnip',
        build = (function()
          -- Build Step is needed for regex support in snippets.
          -- This step is not supported in many windows environments.
          -- Remove the below condition to re-enable on windows.
          if vim.fn.has 'win32' == 1 or vim.fn.executable 'make' == 0 then
            return
          end
          return 'make install_jsregexp'
        end)(),
        dependencies = {
          -- `friendly-snippets` contains a variety of premade snippets.
          --    See the README about individual language/framework/plugin snippets:
          --    https://github.com/rafamadriz/friendly-snippets
          -- {
          --   'rafamadriz/friendly-snippets',
          --   config = function()
          --     require('luasnip.loaders.from_vscode').lazy_load()
          --   end,
          -- },
        },
      },
      'saadparwaiz1/cmp_luasnip',

      -- Adds other completion capabilities.
      --  nvim-cmp does not ship with all sources by default. They are split
      --  into multiple repos for maintenance purposes.
      'hrsh7th/cmp-nvim-lsp',
      'hrsh7th/cmp-path',
      'hrsh7th/cmp-nvim-lsp-signature-help',
    },
    config = function()
      -- See `:help cmp`
      local cmp = require 'cmp'
      local luasnip = require 'luasnip'
      luasnip.config.setup {}

      cmp.setup {
        snippet = {
          expand = function(args)
            luasnip.lsp_expand(args.body)
          end,
        },
        completion = { completeopt = 'menu,menuone,noinsert' },

        -- For an understanding of why these mappings were
        -- chosen, you will need to read `:help ins-completion`
        --
        -- No, but seriously. Please read `:help ins-completion`, it is really good!
        mapping = cmp.mapping.preset.insert {
          -- Select the [n]ext item
          ['<C-n>'] = cmp.mapping.select_next_item(),
          -- Select the [p]revious item
          ['<C-p>'] = cmp.mapping.select_prev_item(),

          -- Scroll the documentation window [b]ack / [f]orward
          ['<C-b>'] = cmp.mapping.scroll_docs(-4),
          ['<C-f>'] = cmp.mapping.scroll_docs(4),

          -- Accept ([y]es) the completion.
          --  This will auto-import if your LSP supports it.
          --  This will expand snippets if the LSP sent a snippet.
          ['<C-y>'] = cmp.mapping.confirm { select = true },

          -- If you prefer more traditional completion keymaps,
          -- you can uncomment the following lines
          ['<CR>'] = cmp.mapping.confirm { select = true },
          -- ['<Tab>'] = cmp.mapping.select_next_item(),
          --['<S-Tab>'] = cmp.mapping.select_prev_item(),

          -- Manually trigger a completion from nvim-cmp.
          --  Generally you don't need this, because nvim-cmp will display
          --  completions whenever it has completion options available.
          ['<C-Space>'] = cmp.mapping.complete {},

          -- Think of <c-l> as moving to the right of your snippet expansion.
          --  So if you have a snippet that's like:
          --  function $name($args)
          --    $body
          --  end
          --
          -- <c-l> will move you to the right of each of the expansion locations.
          -- <c-h> is similar, except moving you backwards.
          ['<C-l>'] = cmp.mapping(function()
            if luasnip.expand_or_locally_jumpable() then
              luasnip.expand_or_jump()
            end
          end, { 'i', 's' }),
          ['<C-h>'] = cmp.mapping(function()
            if luasnip.locally_jumpable(-1) then
              luasnip.jump(-1)
            end
          end, { 'i', 's' }),

          -- For more advanced Luasnip keymaps (e.g. selecting choice nodes, expansion) see:
          --    https://github.com/L3MON4D3/LuaSnip?tab=readme-ov-file#keymaps
        },
        sources = {
          {
            name = 'lazydev',
            -- set group index to 0 to skip loading LuaLS completions as lazydev recommends it
            group_index = 0,
          },
          { name = 'nvim_lsp' },
          { name = 'luasnip' },
          { name = 'path' },
          { name = 'nvim_lsp_signature_help' },
          { name = 'vim-dadbod-completion' },
        },
      }
    end,
  },

  {
    'bjarneo/ethereal.nvim',
    priority = 1000,
    config = function()
      require('ethereal').setup {
        transparent = true,
      }

      vim.cmd.colorscheme 'ethereal'
    end,
  },
  --

  -- {
  --   'savq/melange-nvim',
  --   lazy = false,
  --   priority = 1000,
  --   config = function()
  --     vim.opt.termguicolors = true

  --     vim.api.nvim_create_autocmd('ColorScheme', {
  --       pattern = 'melange',
  --       callback = function()
  --         local groups = {
  --           'Normal',
  --           'NormalNC',
  --           'NormalFloat',
  --           'FloatBorder',
  --           'SignColumn',
  --           'EndOfBuffer',
  --           'LineNr',
  --           'CursorLineNr',
  --           'FoldColumn',
  --           'MsgArea',
  --         }
  --         for _, group in ipairs(groups) do
  --           vim.api.nvim_set_hl(0, group, { bg = 'NONE', ctermbg = 'NONE' })
  --         end
  --       end,
  --     })

  --     vim.cmd.colorscheme 'melange'
  --   end,
  -- },

  -- Highlight todo, notes, etc in comments
  { 'folke/todo-comments.nvim', event = 'VimEnter', dependencies = { 'nvim-lua/plenary.nvim' }, opts = { signs = false } },

  { -- Collection of various small independent plugins/modules
    'echasnovski/mini.nvim',
    config = function()
      -- Better Around/Inside textobjects
      --
      -- Examples:
      --  - va)  - [V]isually select [A]round [)]paren
      --  - yinq - [Y]ank [I]nside [N]ext [Q]uote
      --  - ci'  - [C]hange [I]nside [']quote
      require('mini.ai').setup { n_lines = 500 }

      -- Add/delete/replace surroundings (brackets, quotes, etc.)
      --
      -- - saiw) - [S]urround [A]dd [I]nner [W]ord [)]Paren
      -- - sd'   - [S]urround [D]elete [']quotes
      -- - sr)'  - [S]urround [R]eplace [)] [']
      require('mini.surround').setup()

      -- Simple and easy statusline.
      --  You could remove this setup call if you don't like it,
      --  and try some other statusline plugin
      local statusline = require 'mini.statusline'
      -- set use_icons to true if you have a Nerd Font
      statusline.setup { use_icons = vim.g.have_nerd_font }

      -- You can configure sections in the statusline by overriding their
      -- default behavior. For example, here we set the section for
      -- cursor location to LINE:COLUMN
      ---@diagnostic disable-next-line: duplicate-set-field
      statusline.section_location = function()
        return '%2l:%-2v'
      end

      -- ... and there is more!
      --  Check out: https://github.com/echasnovski/mini.nvim
    end,
  },
  { -- Parser management (highlighting is native on nvim 0.12)
    'nvim-treesitter/nvim-treesitter',
    build = ':TSUpdate',
    config = function()
      local ok, install = pcall(require, 'nvim-treesitter.install')
      if ok then
        pcall(install.install, {
          'bash',
          'c',
          'diff',
          'html',
          'http',
          'lua',
          'luadoc',
          'markdown',
          'markdown_inline',
          'query',
          'vim',
          'vimdoc',
        }, {})
      end
    end,
  },

  -- The following comments only work if you have downloaded the kickstart repo, not just copy pasted the
  -- init.lua. If you want these files, they are in the repository, so you can just download them and
  -- place them in the correct locations.

  -- NOTE: Next step on your Neovim journey: Add/Configure additional plugins for Kickstart
  --
  --  Here are some example plugins that I've included in the Kickstart repository.
  --  Uncomment any of the lines below to enable them (you will need to restart nvim).
  --
  require 'kickstart.plugins.debug',
  require 'kickstart.plugins.indent_line',
  require 'kickstart.plugins.lint',
  require 'kickstart.plugins.autopairs',
  -- require 'kickstart.plugins.neo-tree',
  -- require 'kickstart.plugins.gitsigns', -- adds gitsigns recommend keymaps

  -- NOTE: The import below can automatically add your own plugins, configuration, etc from `lua/custom/plugins/*.lua`
  --    This is the easiest way to modularize your config.
  --
  --  Uncomment the following line and add your plugins to `lua/custom/plugins/*.lua` to get going.
  { import = 'custom.plugins' },
  --
  -- For additional information with loading, sourcing and examples see `:help lazy.nvim-🔌-plugin-spec`
  -- Or use telescope!
  -- In normal mode type `<space>sh` then write `lazy.nvim-plugin`
  -- you can continue same window with `<space>sr` which resumes last telescope search

  -- NOTE: The import below can automatically add your own plugins, configuration, etc from `lua/custom/plugins/*.lua`
  --    This is the easiest way to modularize your config.
  --
  --  Uncomment the following line and add your plugins to `lua/custom/plugins/*.lua` to get going.
  { import = 'custom.plugins' },
  --
  -- For additional information with loading, sourcing and examples see `:help lazy.nvim-🔌-plugin-spec`
  -- Or use telescope!
  -- In normal mode type `<space>sh` then write `lazy.nvim-plugin`
  -- you can continue same window with `<space>sr` which resumes last telescope search
}, {
  ui = {
    -- If you are using a Nerd Font: set icons to an empty table which will use the
    -- default lazy.nvim defined Nerd Font icons, otherwise define a unicode icons table
    icons = vim.g.have_nerd_font and {} or {
      cmd = '⌘',
      config = '🛠',
      event = '📅',
      ft = '📂',
      init = '⚙',
      keys = '🗝',
      plugin = '🔌',
      runtime = '💻',
      require = '🌙',
      source = '📄',
      start = '🚀',
      task = '📌',
      lazy = '💤 ',
    },
  },
})

-- Cyberpunk-Icy colorscheme (matches Ghostty)
-- do
--   local colors = {
--     bg = '#0a0a0f',
--     fg = '#d4b3f7',
--     black = '#1a1a2e',
--     red = '#ff0055',
--     green = '#00ff9f',
--     yellow = '#fffc00',
--     blue = '#7b2fff',
--     magenta = '#ff00ff',
--     cyan = '#00ffff',
--     white = '#d4b3f7',
--     bright = {
--       black = '#444468',
--       red = '#ff3377',
--       green = '#33ffb2',
--       yellow = '#fffe33',
--       blue = '#9955ff',
--       magenta = '#ff55ff',
--       cyan = '#55ffff',
--       white = '#ffffff',
--     },
--     selection = '#004d4d',
--   }

--   vim.cmd.colorscheme 'default' -- clear previous

--   -- Core (transparent)
--   vim.api.nvim_set_hl(0, 'Normal', { fg = colors.fg, bg = 'NONE' })
--   vim.api.nvim_set_hl(0, 'NormalFloat', { fg = colors.fg, bg = 'NONE' })
--   vim.api.nvim_set_hl(0, 'NormalNC', { fg = colors.fg, bg = 'NONE' })
--   vim.api.nvim_set_hl(0, 'CursorLine', { bg = colors.black })
--   vim.api.nvim_set_hl(0, 'Visual', { bg = colors.selection })
--   vim.api.nvim_set_hl(0, 'LineNr', { fg = colors.bright.black, bg = 'NONE' })
--   vim.api.nvim_set_hl(0, 'CursorLineNr', { fg = colors.cyan, bold = true, bg = 'NONE' })
--   vim.api.nvim_set_hl(0, 'SignColumn', { bg = 'NONE' })
--   vim.api.nvim_set_hl(0, 'EndOfBuffer', { bg = 'NONE' })
--   vim.api.nvim_set_hl(0, 'StatusLine', { fg = colors.fg, bg = colors.black })
--   vim.api.nvim_set_hl(0, 'StatusLineNC', { fg = colors.bright.black, bg = colors.black })
--   vim.api.nvim_set_hl(0, 'VertSplit', { fg = colors.bright.black, bg = 'NONE' })
--   vim.api.nvim_set_hl(0, 'WinSeparator', { fg = colors.bright.black, bg = 'NONE' })

--   -- Syntax
--   vim.api.nvim_set_hl(0, 'Comment', { fg = colors.bright.black, italic = true })
--   vim.api.nvim_set_hl(0, 'Constant', { fg = colors.magenta })
--   vim.api.nvim_set_hl(0, 'String', { fg = colors.green })
--   vim.api.nvim_set_hl(0, 'Character', { fg = colors.green })
--   vim.api.nvim_set_hl(0, 'Number', { fg = colors.yellow })
--   vim.api.nvim_set_hl(0, 'Boolean', { fg = colors.magenta })
--   vim.api.nvim_set_hl(0, 'Identifier', { fg = colors.cyan })
--   vim.api.nvim_set_hl(0, 'Function', { fg = colors.blue })
--   vim.api.nvim_set_hl(0, 'Statement', { fg = colors.red })
--   vim.api.nvim_set_hl(0, 'Keyword', { fg = colors.red })
--   vim.api.nvim_set_hl(0, 'Operator', { fg = colors.cyan })
--   vim.api.nvim_set_hl(0, 'PreProc', { fg = colors.yellow })
--   vim.api.nvim_set_hl(0, 'Type', { fg = colors.blue })
--   vim.api.nvim_set_hl(0, 'Special', { fg = colors.magenta })
--   vim.api.nvim_set_hl(0, 'Underlined', { fg = colors.cyan, underline = true })
--   vim.api.nvim_set_hl(0, 'Todo', { fg = colors.yellow, bold = true })

--   -- Diagnostics
--   vim.api.nvim_set_hl(0, 'DiagnosticError', { fg = colors.red })
--   vim.api.nvim_set_hl(0, 'DiagnosticWarn', { fg = colors.yellow })
--   vim.api.nvim_set_hl(0, 'DiagnosticInfo', { fg = colors.cyan })
--   vim.api.nvim_set_hl(0, 'DiagnosticHint', { fg = colors.green })

--   -- Terminal colors
--   vim.g.terminal_color_0 = colors.black
--   vim.g.terminal_color_1 = colors.red
--   vim.g.terminal_color_2 = colors.green
--   vim.g.terminal_color_3 = colors.yellow
--   vim.g.terminal_color_4 = colors.blue
--   vim.g.terminal_color_5 = colors.magenta
--   vim.g.terminal_color_6 = colors.cyan
--   vim.g.terminal_color_7 = colors.white
--   vim.g.terminal_color_8 = colors.bright.black
--   vim.g.terminal_color_9 = colors.bright.red
--   vim.g.terminal_color_10 = colors.bright.green
--   vim.g.terminal_color_11 = colors.bright.yellow
--   vim.g.terminal_color_12 = colors.bright.blue
--   vim.g.terminal_color_13 = colors.bright.magenta
--   vim.g.terminal_color_14 = colors.bright.cyan
--   vim.g.terminal_color_15 = colors.bright.white
-- end

-- The line beneath this is called `modeline`. See `:help modeline`
-- vim: ts=2 sts=2 sw=2 et

vim.opt.tabstop = 2
vim.opt.softtabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true

vim.keymap.set('n', '<leader>asg', ':ScalpelGenerate<CR>', { desc = 'Scalpel: Generate code' })

-- Cyberpunk-Icy (cooler / less pink)
-- do
--   local colors = {
--     bg = '#07070c',
--     fg = '#c0e0ff',
--     black = '#0a0a12',
--     red = '#ff3366',
--     green = '#00ffcc',
--     yellow = '#e0ff66',
--     blue = '#55aaff',
--     magenta = '#bb77ff',
--     cyan = '#00ffff',
--     white = '#c0e0ff',
--     bright = {
--       black = '#2a2a44',
--       red = '#ff6699',
--       green = '#33ffdd',
--       yellow = '#f0ff99',
--       blue = '#77bbff',
--       magenta = '#cc99ff',
--       cyan = '#66ffff',
--       white = '#ffffff',
--     },
--     selection = '#003344',
--   }

--   vim.cmd.colorscheme 'default'

--   -- Core (transparent)
--   vim.api.nvim_set_hl(0, 'Normal', { fg = colors.fg, bg = 'NONE' })
--   vim.api.nvim_set_hl(0, 'NormalFloat', { fg = colors.fg, bg = 'NONE' })
--   vim.api.nvim_set_hl(0, 'NormalNC', { fg = colors.fg, bg = 'NONE' })
--   vim.api.nvim_set_hl(0, 'FloatBorder', { fg = colors.cyan, bg = 'NONE' })
--   vim.api.nvim_set_hl(0, 'FloatTitle', { fg = colors.cyan, bg = 'NONE' })

--   vim.api.nvim_set_hl(0, 'CursorLine', { bg = colors.black })
--   vim.api.nvim_set_hl(0, 'Visual', { bg = colors.selection })
--   vim.api.nvim_set_hl(0, 'LineNr', { fg = colors.bright.black, bg = 'NONE' })
--   vim.api.nvim_set_hl(0, 'CursorLineNr', { fg = colors.cyan, bold = true, bg = 'NONE' })
--   vim.api.nvim_set_hl(0, 'SignColumn', { bg = 'NONE' })
--   vim.api.nvim_set_hl(0, 'EndOfBuffer', { bg = 'NONE' })
--   vim.api.nvim_set_hl(0, 'Folded', { fg = colors.bright.black, bg = 'NONE' })
--   vim.api.nvim_set_hl(0, 'FoldColumn', { bg = 'NONE' })

--   vim.api.nvim_set_hl(0, 'StatusLine', { fg = colors.fg, bg = colors.black })
--   vim.api.nvim_set_hl(0, 'StatusLineNC', { fg = colors.bright.black, bg = colors.black })
--   vim.api.nvim_set_hl(0, 'WinSeparator', { fg = colors.bright.black, bg = 'NONE' })
--   vim.api.nvim_set_hl(0, 'VertSplit', { fg = colors.bright.black, bg = 'NONE' })
--   vim.api.nvim_set_hl(0, 'ModeMsg', { fg = colors.bg, bg = colors.cyan, bold = true })
--   vim.api.nvim_set_hl(0, 'MsgArea', { fg = colors.fg, bg = 'NONE' })

--   -- mini.statusline
--   vim.api.nvim_set_hl(0, 'MiniStatuslineModeNormal', { fg = colors.bg, bg = colors.cyan, bold = true })
--   vim.api.nvim_set_hl(0, 'MiniStatuslineModeInsert', { fg = colors.bg, bg = colors.green, bold = true })
--   vim.api.nvim_set_hl(0, 'MiniStatuslineModeVisual', { fg = colors.bg, bg = colors.magenta, bold = true })
--   vim.api.nvim_set_hl(0, 'MiniStatuslineModeReplace', { fg = colors.bg, bg = colors.red, bold = true })
--   vim.api.nvim_set_hl(0, 'MiniStatuslineModeCommand', { fg = colors.bg, bg = colors.yellow, bold = true })
--   vim.api.nvim_set_hl(0, 'MiniStatuslineDevinfo', { fg = colors.fg, bg = colors.black })
--   vim.api.nvim_set_hl(0, 'MiniStatuslineFileinfo', { fg = colors.fg, bg = colors.black })
--   vim.api.nvim_set_hl(0, 'MiniStatuslineFilename', { fg = colors.fg, bg = colors.black })
--   vim.api.nvim_set_hl(0, 'MiniStatuslineInactive', { fg = colors.bright.black, bg = colors.black })

--   -- Telescope
--   vim.api.nvim_set_hl(0, 'TelescopeNormal', { fg = colors.fg, bg = 'NONE' })
--   vim.api.nvim_set_hl(0, 'TelescopeBorder', { fg = colors.cyan, bg = 'NONE' })
--   vim.api.nvim_set_hl(0, 'TelescopePromptNormal', { fg = colors.fg, bg = 'NONE' })
--   vim.api.nvim_set_hl(0, 'TelescopePromptBorder', { fg = colors.cyan, bg = 'NONE' })
--   vim.api.nvim_set_hl(0, 'TelescopeResultsNormal', { fg = colors.fg, bg = 'NONE' })
--   vim.api.nvim_set_hl(0, 'TelescopeResultsBorder', { fg = colors.cyan, bg = 'NONE' })
--   vim.api.nvim_set_hl(0, 'TelescopePreviewNormal', { fg = colors.fg, bg = 'NONE' })
--   vim.api.nvim_set_hl(0, 'TelescopePreviewBorder', { fg = colors.cyan, bg = 'NONE' })
--   vim.api.nvim_set_hl(0, 'TelescopeSelection', { bg = colors.selection })
--   vim.api.nvim_set_hl(0, 'TelescopeMatching', { fg = colors.cyan, bold = true })

--   -- Syntax
--   vim.api.nvim_set_hl(0, 'Comment', { fg = colors.bright.black, italic = true })
--   vim.api.nvim_set_hl(0, 'Constant', { fg = colors.magenta })
--   vim.api.nvim_set_hl(0, 'String', { fg = colors.green })
--   vim.api.nvim_set_hl(0, 'Character', { fg = colors.green })
--   vim.api.nvim_set_hl(0, 'Number', { fg = colors.yellow })
--   vim.api.nvim_set_hl(0, 'Boolean', { fg = colors.magenta })
--   vim.api.nvim_set_hl(0, 'Identifier', { fg = colors.cyan })
--   vim.api.nvim_set_hl(0, 'Function', { fg = colors.blue })
--   vim.api.nvim_set_hl(0, 'Statement', { fg = colors.red })
--   vim.api.nvim_set_hl(0, 'Keyword', { fg = colors.red })
--   vim.api.nvim_set_hl(0, 'Operator', { fg = colors.cyan })
--   vim.api.nvim_set_hl(0, 'PreProc', { fg = colors.yellow })
--   vim.api.nvim_set_hl(0, 'Type', { fg = colors.blue })
--   vim.api.nvim_set_hl(0, 'Special', { fg = colors.magenta })
--   vim.api.nvim_set_hl(0, 'Underlined', { fg = colors.cyan, underline = true })
--   vim.api.nvim_set_hl(0, 'Todo', { fg = colors.yellow, bold = true })

--   -- Diagnostics
--   vim.api.nvim_set_hl(0, 'DiagnosticError', { fg = colors.red })
--   vim.api.nvim_set_hl(0, 'DiagnosticWarn', { fg = colors.yellow })
--   vim.api.nvim_set_hl(0, 'DiagnosticInfo', { fg = colors.cyan })
--   vim.api.nvim_set_hl(0, 'DiagnosticHint', { fg = colors.green })

--   -- Terminal colors
--   vim.g.terminal_color_0 = colors.black
--   vim.g.terminal_color_1 = colors.red
--   vim.g.terminal_color_2 = colors.green
--   vim.g.terminal_color_3 = colors.yellow
--   vim.g.terminal_color_4 = colors.blue
--   vim.g.terminal_color_5 = colors.magenta
--   vim.g.terminal_color_6 = colors.cyan
--   vim.g.terminal_color_7 = colors.white
--   vim.g.terminal_color_8 = colors.bright.black
--   vim.g.terminal_color_9 = colors.bright.red
--   vim.g.terminal_color_10 = colors.bright.green
--   vim.g.terminal_color_11 = colors.bright.yellow
--   vim.g.terminal_color_12 = colors.bright.blue
--   vim.g.terminal_color_13 = colors.bright.magenta
--   vim.g.terminal_color_14 = colors.bright.cyan
--   vim.g.terminal_color_15 = colors.bright.white
-- end
