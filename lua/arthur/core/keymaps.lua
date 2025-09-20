vim.g.mapleader = " "

local keymap = vim.keymap

keymap.set("i", "jk", "<Esc>", { desc = "Exit insert mode with jk" })

keymap.set("n", "<leader>nh", ":nohl<CR>", { desc = "Clear search highlights" })

keymap.set("n", "<leader>fa", function()
  local dir = vim.fn.expand("%:p:h")
  vim.cmd("Explore " .. dir)
end, { desc = "Open netrw in current file's directory" })
