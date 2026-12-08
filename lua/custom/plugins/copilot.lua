return {
  {
    'zbirenbaum/copilot.lua',
    cmd = 'Copilot',
    build = ':Copilot auth',
    opts = {
      suggestion = {
        enabled = true,
        auto_trigger = true,
        keymap = {
          accept = '<S-Tab>',
        },
      },
    },
  },
  {
    'olimorris/codecompanion.nvim',
    dir = '/home/rjs/dev/codecompanion.nvim',
    dependencies = {
      'nvim-lua/plenary.nvim',
      'nvim-treesitter/nvim-treesitter',
    },
    config = function()
      require('codecompanion').setup {
        auto_mode = {
          enabled = true,
          primary_adapter = 'llama_cpp',
          fast_adapter = 'llama_cpp',
          fast_model = 'unsloth/Qwen3.8-27B-GGUF:UD-Q3_K_XL',
          -- rules = {
          -- max_tokens_for_fast = 16000, -- tune to your fast model's context
          -- },
        },

        rules = {
          default = {
            description = 'Collection of common files for all projects',
            files = {
              '.clinerules',
              '.cursorrules',
              '.goosehints',
              '.rules',
              '.windsurfrules',
              '.github/copilot-instructions.md',
              'AGENT.md',
              'AGENTS.md',
              { path = 'CLAUDE.md', parser = 'claude' },
              { path = 'CLAUDE.local.md', parser = 'claude' },
              { path = '~/.claude/CLAUDE.md', parser = 'claude' },
              { path = '/home/rjs/dev/THIRDPARTY/rtk/hooks/codecompanion/rules.md', parser = 'codecompanion' },
            },
            is_preset = true,
          },
          opts = {
            chat = {
              autoload = 'default', -- The rule groups to load
              enabled = true,
            },
          },
        },
        adapters = {
          http = {
            llama_cpp = function()
              return require('codecompanion.adapters').extend('openai_compatible', {
                env = {
                  api_key = 'not-needed',
                  url = 'http://10.0.0.39:8082',
                },
                schema = {
                  model = {
                    default = 'unsloth/Qwen3.8-27B-GGUF:UD-Q3_K_XL',
                    choices = {
                      'unsloth/Qwen3.8-27B-GGUF:UD-Q3_K_XL',
                    },
                  },
                },
              })
            end,
          },
        },
        strategies = {
          chat = {
            adapter = 'llama_cpp',
          },
          inline = {
            adapter = 'llama_cpp',
          },
        },
        display = {
          action_palette = {
            provider = 'telescope', -- or "mini_pick" or "vim.ui.select"
          },
        },
      }
    end,
  },
  -- {
  --   dir = '~/dev/ai-scalpel.nvim',
  --   dependencies = { 'nvim-lua/plenary.nvim' },
  --   config = function()
  --     require('ai-scalpel').setup {
  --       api = {
  --         base_url = 'http://10.0.0.39:8082/v1',
  --         model = 'unsloth/Qwen3.6-27B-MTP-GGUF:Q3_K_M',
  --       },
  --       context = {
  --         auto_discover = true,
  --         max_discovered = 5,
  --       },
  --     }
  --   end,
  -- },
}
