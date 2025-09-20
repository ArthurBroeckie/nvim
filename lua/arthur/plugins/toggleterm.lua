return {
	"akinsho/toggleterm.nvim",
	version = "*", -- or tag = 'v2.*'
	config = function()
		require("toggleterm").setup({
			-- you can customize these
			size = 20,
			open_mapping = [[<C-\>]], -- mapping to toggle terminal
			hide_numbers = true,
			shade_filetypes = {},
			shade_terminals = true,
			shading_factor = 2,
			start_in_insert = true,
			insert_mappings = true,
			terminal_mappings = true,
			persist_size = true,
			direction = "float", -- 'vertical' | 'horizontal' | 'tab' | 'float'
			close_on_exit = true,
			shell = vim.o.shell,
			float_opts = {
				border = "curved",
				winblend = 0,
			},
		})
	end,
}
