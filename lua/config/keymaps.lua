-- Keep the window movement keys and quick vertical navigation from the old config.
vim.keymap.set("n", "<A-h>", "<C-w>h", { desc = "Window left" })
vim.keymap.set("n", "<A-j>", "<C-w>j", { desc = "Window below" })
vim.keymap.set("n", "<A-k>", "<C-w>k", { desc = "Window above" })
vim.keymap.set("n", "<A-l>", "<C-w>l", { desc = "Window right" })
vim.keymap.set({ "i", "t" }, "<A-h>", "<C-\\><C-n><C-w>h", { desc = "Window left" })
vim.keymap.set({ "i", "t" }, "<A-j>", "<C-\\><C-n><C-w>j", { desc = "Window below" })
vim.keymap.set({ "i", "t" }, "<A-k>", "<C-\\><C-n><C-w>k", { desc = "Window above" })
vim.keymap.set({ "i", "t" }, "<A-l>", "<C-\\><C-n><C-w>l", { desc = "Window right" })
vim.keymap.set("t", "<Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })
vim.keymap.set("n", "<leader>l", "$", { desc = "Jump to line end" })
vim.keymap.set("n", "<leader>j", "10j", { desc = "Jump 10 lines down" })
vim.keymap.set("n", "<leader>k", "10k", { desc = "Jump 10 lines up" })

-- Preserve the existing quick file and case-sensitive project-wide search keys.
vim.keymap.set("n", "<C-p>", function() Snacks.picker.files() end, { desc = "Find files" })
vim.keymap.set("n", "<leader>fg", function() Snacks.picker.grep({ args = { "--case-sensitive" } }) end, { desc = "Live grep (case-sensitive)" })
