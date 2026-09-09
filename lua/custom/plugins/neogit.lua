-- You can add your own plugins here or in other files in this directory!
--  I promise not to create any merge conflicts in this directory :)
--
-- See the kickstart.nvim README for more information
return {
  'NeogitOrg/neogit',
  dependencies = {
    'nvim-lua/plenary.nvim', -- required
    'sindrets/diffview.nvim', -- optional - Diff integration
    'lewis6991/gitsigns.nvim', -- for blame usage

    -- Only one of these is needed.
    'nvim-telescope/telescope.nvim', -- optional
    'ibhagwan/fzf-lua', -- optional
    'echasnovski/mini.pick', -- optional
    'folke/snacks.nvim', -- optional
  },
  config = function()
    local neogit = require 'neogit'
    local gitsigns = require 'gitsigns'
    local diffview = require 'diffview'

    vim.keymap.set('n', '<leader>ng', function()
      neogit.open { kind = 'floating' }
    end, { desc = 'Neo Git' })

    vim.keymap.set('n', '<leader>gb', function()
      gitsigns.blame()
    end, { desc = 'Git Blame' })

    vim.keymap.set('n', '<leader>dvo', function()
      diffview.open { args = {} }
    end, { desc = 'Diffview Open' })

    vim.keymap.set('n', '<leader>dvc', function()
      diffview.close()
    end, { desc = 'Diffview Close' })
  end,
}
