return {
	"stevearc/oil.nvim",
	dependencies = {
		"nvim-tree/nvim-web-devicons",
	},
	opts = {
		keymaps = {
			["g?"] = "actions.show_help",
			["<CR>"] = "actions.select",
			["<C-y>"] = "actions.select",

			-- Window management
			["<C-w>v"] = {
				"actions.select",
				opts = { vertical = true },
				desc = "Open in vertical split",
			},
			["<C-w>s"] = {
				"actions.select",
				opts = { horizontal = true },
				desc = "Open in horizontal split",
			},
			["<C-w>t"] = {
				"actions.select",
				opts = { tab = true },
				desc = "Open in new tab",
			},
			["<C-w>q"] = "actions.close",
			["<C-w>p"] = "actions.preview",

			-- Navigation
			["-"] = "actions.parent",
			["<C-o>"] = "actions.parent",
			["_"] = "actions.open_cwd",
			["`"] = "actions.cd",
			["~"] = {
				"actions.cd",
				opts = { scope = "tab" },
				desc = ":tcd to the current oil directory",
			},

			-- File management
			["<C-l>"] = "actions.refresh",
			["gs"] = "actions.change_sort",
			["gx"] = "actions.open_external",
			["g."] = "actions.toggle_hidden",
			["g\\"] = "actions.toggle_trash",
		},
		use_default_keymaps = false,
		default_file_explorer = false,
	},
	keys = {
		{
			"<leader>o",
			"<CMD>Oil<CR>",
			desc = "oil",
		},
	},
}
