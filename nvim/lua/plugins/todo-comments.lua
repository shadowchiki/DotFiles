return {
	{
		"folke/todo-comments.nvim",
		dependencias = {
			"nvim-lua/plenary.nvim",
		},
        lazy = false,
		opts = {},
		keys = {
			{
				"]t",
				function()
					require("todo-comments").jump_next()
				end,
				desc = "Next TODO Comment",
			},
			{
				"[t",
				function()
					require("todo-comments").jump_prev()
				end,
				desc = "Previous TODO Comment",
			},
		},
	},
}
