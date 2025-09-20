return {
  "nvim-telescope/telescope.nvim",
  tag = "0.1.5", -- latest stable release
  dependencies = { "nvim-lua/plenary.nvim" },
  config = function()
    local builtin = require("telescope.builtin")

    -- Keymaps
    vim.keymap.set("n", "fd", builtin.find_files, { desc = "[F]uzzy [F]ind files" })
    vim.keymap.set("n", "fr", builtin.oldfiles,   { desc = "[F]uzzy [R]ecent files" })
    vim.keymap.set("n", "fs", builtin.live_grep,  { desc = "[F]ind by [D]ocument grep" })
  end,
}

