return {
  {
    'rest-nvim/rest.nvim',
    dependencies = {
      'nvim-treesitter/nvim-treesitter',
    },
    config = function()
      vim.keymap.set('n', '<leader>rr', ':Rest run<CR>', { noremap = true, silent = true, desc = 'Run Rest Request' })
    end,
  },
}
