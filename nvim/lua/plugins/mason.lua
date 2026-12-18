return {
	{
		"mason-org/mason.nvim",
		opts = {},
		config = function(_, opts)
			require("mason").setup(opts)

			local group = vim.api.nvim_create_augroup("MasonInstall", {
				clear = true,
			})

			vim.api.nvim_create_autocmd("User", {
				group = group,
				pattern = "VeryLazy",
				once = true,
				callback = function()
					require("config.mason-installer").install_missing({
						"clang-format",
						"stylua",
						"ktlint",
						"prettier",
						"shfmt",
                        "xmlformatter"
					})
				end,
			})
		end,
	},
	{
		"mason-org/mason-lspconfig.nvim",
		opts = {
			ensure_installed = {
				"clangd",
				"neocmake",
				-- "cmakelang",
				"lua_ls",
				-- "jdtls",
				"kotlin_language_server",
				"ruff",
				"jsonls",
				"yamlls",
				"bashls",
				-- "sqls",
				"qmlls",
				"lemminx",
				"marksman",
			},
			automatic_enable = false,
		},
		dependencies = {
			"mason-org/mason.nvim",
			"neovim/nvim-lspconfig",
		},
	},
}
