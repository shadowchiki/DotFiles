return {
	{
		"nvim-treesitter/nvim-treesitter-textobjects",
		dependencies = {
			"nvim-treesitter/nvim-treesitter",
		},
		opts = {
			select = {
				enable = true,
				lookahead = true,
				keymaps = {
					["af"] = "@function.outer",
					["if"] = "@function.inner",

					["ac"] = "@class.outer",
					["ic"] = "@class.inner",

					["aa"] = "@parameter.outer",
					["ia"] = "@parameter.inner",

					["ab"] = "@block.outer",
					["ib"] = "@block.inner",

					["ai"] = "@conditional.outer",
					["ii"] = "@conditional.inner",

					["al"] = "@loop.outer",
					["il"] = "@loop.inner",
				},
			},
		},
	},
}
