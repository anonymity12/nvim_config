return {
	{
		"LazyVim/LazyVim",
		opts = {
			colorscheme = "catppuccin",
		},
	},
	{ "catppuccin/nvim", name = "catppuccin", priority = 1000 },
  {
    "saghen/blink.cmp",
    opts = {
      enabled = function()
        return vim.bo.filetype ~= "markdown" and vim.bo.filetype ~= "markdown.mdx"
      end,
    },
  },
	{
		"nvim-telescope/telescope.nvim",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"nvim-telescope/telescope-project.nvim",
		},
		keys = {
			{
				"<leader>fp",
				function()
					require("telescope").extensions.project.project()
				end,
				desc = "Projects",
			},
		},
		config = function(_, opts)
			local telescope = require("telescope")
			telescope.setup(opts)
			telescope.load_extension("project")
		end,
	},
	{
		"folke/snacks.nvim",
		keys = {
			{
				"<leader>e",
				function()
					local explorer = Snacks.picker.get({ source = "explorer" })[1]
					if explorer then
						explorer:focus("list")
					else
						Snacks.explorer({ cwd = LazyVim.root(), focus = "list", enter = true })
					end
				end,
				desc = "Open or focus file explorer",
			},
		},
		opts = {
			picker = {
				sources = {
					explorer = {
						win = {
							list = {
								keys = {
									["<CR>"] = "edit_vsplit",
								},
							},
						},
					},
				},
			},
			dashboard = {
				preset = {
					header = [[
鹦鹉所著而生其心
]],
					keys = {
						{ icon = " ", key = "f", desc = "Find file", action = ":lua Snacks.picker.files()" },
						{ icon = "󰱼 ", key = "g", desc = "Find text", action = ":lua Snacks.picker.grep()" },
						{
							icon = " ",
							key = "p",
							desc = "Projects",
							action = function()
								require("lazy").load({ plugins = { "telescope.nvim" } })
								require("telescope").extensions.project.project()
							end,
						},
						{ icon = "󰄉 ", key = "r", desc = "Recent files", action = ":lua Snacks.picker.recent()" },
						{
							icon = " ",
							key = "c",
							desc = "Config",
							action = ":lua Snacks.picker.files({ cwd = vim.fn.stdpath('config') })",
						},
						{ icon = "󰩈 ", key = "q", desc = "Quit", action = ":qa" },
					},
				},
			},
		},
	},
	{
		"nvim-treesitter/nvim-treesitter",
		opts = function(_, opts)
			vim.list_extend(
				opts.ensure_installed,
				{ "javascript", "typescript", "tsx", "json", "html", "css", "lua", "vim", "bash" }
			)
		end,
	},
}
