return {
  "nvim-telescope/telescope.nvim",
  dependencies = { "nvim-lua/plenary.nvim" },
  keys = {
    {
      "<C-p>",
      function()
        require("telescope.builtin").find_files()
      end,
      desc = "Find files",
    },
    {
      "<leader>fg",
      function()
        require("telescope.builtin").live_grep({
          additional_args = function()
            return { "--case-sensitive" }
          end,
        })
      end,
      desc = "Live grep (case-sensitive)",
    },
  },
}
