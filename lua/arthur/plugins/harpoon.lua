return {
  "ThePrimeagen/harpoon",
  dependencies = { "nvim-lua/plenary.nvim" },
  config = function()
    local mark = require("harpoon.mark")
    local ui = require("harpoon.ui")

    -- Add current file to Harpoon list
    vim.keymap.set("n", "<leader>a", mark.add_file, { desc = "Add file to harpoon" })

    -- Toggle quick menu
    vim.keymap.set("n", "<C-e>", ui.toggle_quick_menu, { desc = "Show harpoon files" })

    -- Quick file navigation (slots 1–4)
    vim.keymap.set("n", "<C-h>", function() ui.nav_file(1) end)
    vim.keymap.set("n", "<C-j>", function() ui.nav_file(2) end)
    vim.keymap.set("n", "<C-k>", function() ui.nav_file(3) end)
    vim.keymap.set("n", "<C-l>", function() ui.nav_file(4) end)
  end,
}

