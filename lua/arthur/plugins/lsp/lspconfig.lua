return {
	"neovim/nvim-lspconfig",
	dependencies = {
		"hrsh7th/cmp-nvim-lsp",
		{ "antosha417/nvim-lsp-file-operations", config = true },
		{
			"folke/neodev.nvim",
			config = function()
				require("neodev").setup()
			end,
		},
		"williamboman/mason.nvim",
		"williamboman/mason-lspconfig.nvim",
		"simrat39/rust-tools.nvim",
	},
	config = function()
		local lspconfig = require("lspconfig")
		local mason = require("mason")
		local mason_lspconfig = require("mason-lspconfig")
		local cmp_nvim_lsp = require("cmp_nvim_lsp")

		mason.setup()
		mason_lspconfig.setup({
			ensure_installed = { "pyright", "clangd", "lua_ls", "rust_analyzer" },
		})

		local capabilities = cmp_nvim_lsp.default_capabilities()

		local servers = { "pyright", "clangd", "lua_ls", "rust_analyzer" }
		for _, server in ipairs(servers) do
			lspconfig[server].setup({ capabilities = capabilities })
		end

		local rt = require("rust-tools")
		rt.setup({
			serer = {
				capabilities = capabilities,
				on_attach = function(_, bufnr)
					local opts = { buffer = bufnr, noremap = true, silent = true }
					vim.keymap.set("n", "K", rt.hover_actions_group.code_action_group, opts)
					vim.keymap.set("n", "<leader>ca", rt.code_action_group.code_action_group, opts)
				end,
			},
		})

		local opts = { noremap = true, silent = true }
		vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
		vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
	end,
}
