return {
  'nvim-telescope/telescope.nvim', branch = 'master',
  dependencies = { 'nvim-lua/plenary.nvim' },
  config = function()
    local builtin = require("telescope.builtin")
    vim.keymap.set('n', '<C-p>', builtin.find_files, {})
   -- vim.keymap.set('n', '<leader>fg', builtin.live_grep, {})
    vim.keymap.set('n', '<leader>fg', function()
      builtin.live_grep({
        additional_args = function(opts)
          return { "--case-sensitive" }
        end
      })
    end, { desc = "Live grep (case-sensitive)" })
  end
}
