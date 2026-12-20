vim.api.nvim_create_autocmd("TextYankPost", {
	desc = "Highlight copied text",
	callback = function()
		vim.hl.on_yank()
	end,
})

vim.api.nvim_create_autocmd("FileType", {
	pattern = { "markdown", "markdown.mdx", "text" },
	desc = "Keep Markdown writing free of completion and diagnostics",
	callback = function(event)
		vim.diagnostic.enable(false, { bufnr = event.buf })
		vim.wo.spell = false
	end,
})
