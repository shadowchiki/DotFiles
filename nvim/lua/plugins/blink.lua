return {
	{
		"saghen/blink.cmp",
		version = "1.*",
        dependencies = {
            "L3MON4D/LuaSnip"
        },
		opts = {
			keymap = {
				preset = "enter",
                ["Esc"] = { "cancel", "fallback" },
				["<C-y>"] = { "select_and_accept" },
			},
			completion = {
				accept = {
					auto_brackets = { enabled = true },
				},
				ghost_text = {
					enabled = vim.g.ai_cmp,
				},
				menu = {
					auto_show = true,
					border = "rounded",
					max_height = 12,
					scrollbar = true,
					draw = {
						columns = {
							{ "kind_icon" },
							{ "label" },
							{ "kind" },
						},
						treesitter = {
							"lsp",
						},
					},
				},
				documentation = {
					auto_show = true,
					auto_show_delay_ms = 400,
					window = {
						border = "rounded",
						max_width = 60,
						max_height = 20,
					},
				},
			},
			sources = {
				default = { "lsp", "snippets", "path", "buffer" },
			},
			snippets = {
				preset = "luasnip",
			},
			appearance = {
				nerd_font_variant = "mono",
			},
		},
	},
}
