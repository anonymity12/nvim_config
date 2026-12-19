-- Keymaps are automatically loaded on the VeryLazy event.
local map = vim.keymap.set

map("t", "<Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

for _, direction in ipairs({ "h", "j", "k", "l" }) do
  map({ "t", "i" }, "<A-" .. direction .. ">", "<C-\\><C-n><C-w>" .. direction, { desc = "Go to window" })
  map("n", "<A-" .. direction .. ">", "<C-w>" .. direction, { desc = "Go to window" })
end

map("n", "<leader>l", "$", { silent = true, desc = "Jump to line end" })
map("n", "<leader>j", "10j", { silent = true, desc = "Jump 10 lines down" })
map("n", "<leader>k", "10k", { silent = true, desc = "Jump 10 lines up" })

vim.api.nvim_create_user_command("GitBlameLine", function()
  local line_number = vim.fn.line(".")
  local filename = vim.api.nvim_buf_get_name(0)
  print(vim.fn.system({ "git", "blame", "-L", line_number .. ",+1", filename }))
end, { desc = "Print the git blame for the current line" })
