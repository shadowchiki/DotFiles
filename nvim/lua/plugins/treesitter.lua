return {
	{
		"nvim-treesitter/nvim-treesitter",
		lazy = false,
		build = ":TSUpdate",
		config = function()
			require("nvim-treesitter").install({
				"c",
				"cpp",
				"cmake",
				"java",
				"kotlin",
				"lua",
				"python",
				"qmljs",
				"bash",
				"json",
				"yaml",
				"toml",
				"markdown",
				"markdown_inline",
				"vim",
				"vimdoc",
				"query",
			})

			local group = vim.api.nvim_create_augroup("TreesitterConfig", { clear = true })

			vim.api.nvim_create_autocmd("FileType", {
				group = group,
				pattern = {
					"c",
					"cpp",
					"cmake",
					"java",
					"kotlin",
					"lua",
					"python",
					"qmljs",
					"bash",
					"json",
					"yaml",
					"toml",
					"markdown",
					"vim",
					"vimdoc",
					"sql",
					"idl",
				},
				callback = function()
					vim.treesitter.start()
				end,
			})
		end,
	},
}
