-- return {
--     {
--         "AlexvZyl/nordic.nvim",
--         lazy = false,
--         priority = 1000,
--
--         opts = {
--             -- Nordic configuration
--         },
--
--         config = function(_, opts)
--             require("nordic").setup(opts)
--             vim.cmd.colorscheme("nordic")
--             require("config.highlights").setup()
--
--             vim.api.nvim_set_hl(0, "StatusLine", {
--                 fg = "#D8DEE9",
--                 bg = "#3B4252"
--             })
--
--             vim.api.nvim_set_hl(0, "StatusLineNC", {
--                 fg = "#616E88",
--                 bg = "#2E3440"
--             })
--
--             vim.api.nvim_set_hl(0, "MiniFilesBorder", {
--                 fg = "#5E81AC",
--                 bg = "NONE",
--             })
--
--         end,
--     },
-- }

return {
	"rmehri01/onenord.nvim",
	lazy = false,
	priority = 1000,
	config = function()
		require("onenord").setup({
			custom_highlights = {
				["@lsp.type.namespace.cpp"] = { fg = "#C58E60" },
				["@lsp.type.namespace.java"] = { fg = "#C58E60" },
				-- ["@lsp.type.class"] = { fg = "#7fbcd2" },
				-- ["@type"] = { fg = "#7fbcd2" },
				--
				-- ["@type"] = { fg = "#98C9DB" },

				["@type"] = { fg = "#B3D7E5" },
				-- ["@lsp.mod.defaultLibrary.cpp"] = { fg = "#B3D7E5" },
				["@lsp.mod.defaultLibrary.cpp"] = { fg = "#EBCB8B" },
				["@lsp.typemod.function.defaultLibrary.cpp"] = { fg = "#EBCB8B" },

				-- ["@lsp.type.class"] = { fg = "#89C7FA" },
				["@lsp.typemod.method.abstract"] = { fg = "#80F6A7" },
				["@lsp.type.modifier.java"] = { link = "@keyword" },
				["@lsp.mod.importDeclaration.java"] = { link = "@string" },
			},
			custom_colors = {},
		})
		vim.cmd("colorscheme onenord")
	end,
}

