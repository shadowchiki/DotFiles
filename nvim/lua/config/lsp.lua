vim.lsp.config("lua_ls", {
	settings = {
		Lua = {
			runtime = {
				version = "LuaJIT",
			},
			diagnostic = {},
			workspace = {
				checkThirdparty = false,
				library = {
					vim.env.VIMRUNTIME,
				},
			},
			telemetry = {
				enable = false,
			},
		},
	},
})

vim.lsp.config("qmlls", {
	cmd = { "qmlls6" },
})

vim.lsp.config("clangd", {
	cmd = {
		"clangd",
	},
})

vim.lsp.enable({
	"lua_ls",
	"clangd",
	"neocmake",
	"jdtls",
	"kotlin_language_server",
	"basedpyright",
	"jsonls",
	"yamlls",
	"bashls",
	"sqls",
	"qmlls",
	"lemminx",
	"marksman",
})

local group = vim.api.nvim_create_augroup("LspKeymaps", { clear = true })

vim.api.nvim_create_autocmd("LspAttach", {
	group = group,
	callback = function(event)
		local opts = { buffer = event.buf, silent = true }

		vim.keymap.set(
			"n",
			"gd",
			vim.lsp.buf.definition,
			vim.tbl_extend("force", opts, {
				desc = "Go to Definition",
			})
		)

		vim.keymap.set(
			"n",
			"gD",
			vim.lsp.buf.declaration,
			vim.tbl_extend("force", opts, {
				desc = "Go to Declaration",
			})
		)

		vim.keymap.set(
			"n",
			"gi",
			vim.lsp.buf.implementation,
			vim.tbl_extend("force", opts, {
				desc = "Go to Implementation",
			})
		)

		vim.keymap.set(
			"n",
			"gr",
			vim.lsp.buf.references,
			vim.tbl_extend("force", opts, {
				desc = "Find References",
			})
		)

		vim.keymap.set(
			"n",
			"K",
			vim.lsp.buf.hover,
			vim.tbl_extend("force", opts, {
				desc = "Show Hover Documentation",
			})
		)

		vim.keymap.set(
			"n",
			"<leader>cr",
			vim.lsp.buf.rename,
			vim.tbl_extend("force", opts, {
				desc = "Rename Symbol",
			})
		)

		vim.keymap.set(
			"n",
			"<leader>ca",
			vim.lsp.buf.code_action,
			vim.tbl_extend("force", opts, {
				desc = "Code Action",
			})
		)

		vim.keymap.set(
			"n",
			"<leader>cl",
			function()
				Snacks.picker.lsp_config()
			end,
			vim.tbl_extend("force", opts, {
				desc = "LSP Configurations",
			})
		)

		vim.keymap.set(
			"i",
			"<C-k>",
			function()
				vim.lsp.buf.signature_help()
			end,
			vim.tbl_extend("force", opts, {
				desc = "Signature Help",
			})
		)
	end,
})

vim.diagnostic.config({
	virtual_text = {
		spacing = 4,
		prefix = "●",
	},
	signs = {
		text = {
			[vim.diagnostic.severity.ERROR] = "",
			[vim.diagnostic.severity.WARN] = "",
			[vim.diagnostic.severity.INFO] = "",
			[vim.diagnostic.severity.HINT] = "",
		},
	},
	underline = true,
	update_in_insert = false,
	severity_sort = true,
	float = {
		border = "rounded",
		source = true,
	},
	inlay_hints = {
		enabled = true,
	},
})
