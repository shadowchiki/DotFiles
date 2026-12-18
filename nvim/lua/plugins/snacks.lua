return {
	{
		"folke/snacks.nvim",
		cmd = "Snacks",
		lazy = false,
		opts = {
			scratch = {},
			picker = {
				enabled = true,
			},
			explorer = {
				enabled = true,
			},
			notifier = {
				enabled = true,
				timeout = 3000,
				margin = {
					top = 6,
					right = 30,
				},
			},
			input = {
				enabled = true,
			},
			words = {
				enabled = false,
			},
			indent = {
				enabled = true,
				char = "│",
				only_scope = true,
			},
			scope = {
				enabled = true,
				char = "│",
				hl = "SnacksIndentScope",
			},
			dashboard = {
				enabled = true,
				preset = {
					keys = {
						{
							icon = " ",
							key = "f",
							desc = "Find Files",
							action = ":lua Snacks.dashboard.pick('files')",
						},
						{
							icon = "󰱼 ",
							key = "g",
							desc = "Find Text",
							action = ":lua Snacks.dashboard.pick('live_grep')",
						},
						{
							icon = " ",
							key = "r",
							desc = "Recent Files",
							action = ":lua Snacks.dashboard.pick('oldfiles')",
						},
						{
							icon = "󰒲 ",
							key = "s",
							desc = "Restore Session",
							section = "session",
						},
						{
							icon = " ",
							key = "c",
							desc = "Neovim Config",
							action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})",
						},
						{
							icon = " ",
							key = "q",
							desc = "Quit",
							action = ":qa",
						},
					},
				},
				-- sections = {
				-- 	{ section = "header" },
				-- 	{ section = "keys", gap = 1, padding = 1 },
				-- 	{
				-- 		icon = " ",
				-- 		title = "Recent Files",
				-- 		section = "recent_files",
				-- 		indent = 2,
				-- 		padding = 1,
				-- 		limit = 5,
				-- 	},
				-- 	{
				-- 		icon = " ",
				-- 		title = "Projects",
				-- 		section = "projects",
				-- 		indent = 2,
				-- 		padding = 1,
				-- 		limit = 5,
				-- 	},
				-- 	{ section = "startup" },
				-- },
			},
		},
		keys = {
			{
				"<leader>st",
				function()
					Snacks.picker.todo_comments({
						dirs = { vim.api.nvim_buf_get_name(0) },
					})
				end,
				desc = "Todo buffer",
			},
			{
				"<leader>sT",
				function()
					Snacks.picker.todo_comments()
				end,
				desc = "Todo (cwd)",
			},
			{
				"<leader>fk",
				function()
					Snacks.picker.keymaps()
				end,
			},
			desc = "Find Files (cwd)",
			{
				"<leader>ff",
				function()
					Snacks.picker.files({
						cwd = vim.fn.getcwd(),
					})
				end,
				desc = "Find Files (cwd)",
			},
			{
				"<leader>fF",
				function()
					local file = vim.api.nvim_buf_get_name(0)
					local cwd = file ~= "" and vim.fn.fnamemodify(file, ":h") or vim.fn.getcwd()

					Snacks.picker.files({
						cwd = cwd,
					})
				end,
				desc = "Find Files (current file directory)",
			},
			{
				"<leader>fh",
				function()
					Snacks.picker.files({
						cwd = vim.fn.expand("~/"),
					})
				end,
				desc = "Find Files (home)",
			},
			{
				"<leader>fH",
				function()
					Snacks.picker.files({
						cwd = vim.fn.expand("~/workspace"),
					})
				end,
				desc = "Find Files (workspace)",
			},
			{
				"<leader>fH",
				function()
					Snacks.picker.files({
						cwd = vim.fn.expand("~/workspace"),
					})
				end,
				desc = "Find Files (workspace)",
			},
			{
				"<leader>fdH",
				function()
					local cwd = vim.fn.input("Insert path to find: ", "", "dir")

					if cwd ~= "" then
						Snacks.picker.files({
							cwd = vim.fn.expand(cwd),
						})
					end
				end,
				desc = "Find files from specific path",
			},
			{
				"<leader>fdh",
				function()
					local cwd = vim.fn.input("Insert path to find: ", vim.fn.expand("$HOME") .. "/", "dir")

					if cwd ~= "" then
						Snacks.picker.files({
							cwd = vim.fn.expand(cwd),
						})
					end
				end,
				desc = "Find files from $HOME",
			},
			{
				"<leader>fG",
				function()
					Snacks.picker.grep({
						cwd = vim.fn.getcwd(),
					})
				end,
				desc = "Live Grep (cwd)",
			},
			{
				"<leader>fg",
				function()
					local file = vim.api.nvim_buf_get_name(0)
					local cwd = file ~= "" and vim.fn.fnamemodify(file, ":h") or vim.fn.getcwd()

					Snacks.picker.grep({
						cwd = cwd,
					})
				end,
				desc = "Live Grep (current file directory)",
			},
			{
				"<leader>fb",
				function()
					Snacks.picker.buffers()
				end,
				desc = "Find Buffers",
			},
			{
				"<leader>f?",
				function()
					Snacks.picker.help()
				end,
				desc = "Help Tags",
			},
			{
				"<leader>fdd",
				function()
					local cwd = vim.fn.getcwd()

					Snacks.picker({
						title = "Find Directories",
						finder = "proc",
						cmd = "fd",
						args = {
							"--type",
							"d",
							"--hidden",
							"--exclude",
							".git",
							"--color",
							"never",
						},
						cwd = cwd,
						format = "file",
						transform = function(item)
							item.file = vim.fs.joinpath(cwd, item.text)
							item.dir = true
							return item
						end,
						confirm = function(picker, item)
							picker:close()

							if item then
								vim.schedule(function()
									require("config.file_explorer").open(item.file)
								end)
							end
						end,
					})
				end,
				desc = "Find Directories",
			},
			{
				"<leader>bd",
				function()
					Snacks.bufdelete()
				end,
				desc = "Delete Buffer",
			},
			{
				"<leader>bo",
				function()
					Snacks.bufdelete.other()
				end,
				desc = "Delete Other Buffers",
			},
			{
				"<leader>bi",
				function()
					Snacks.bufdelete.invisible()
				end,
				desc = "Delete Invisible Buffers",
			},
			{
				"<leader>bD",
				"<cmd>:bd<cr>",
				desc = "Delete Buffer and Window",
			},
			{
				"<leader>..",
				function()
					Snacks.scratch()
				end,
				desc = "Toggle Scratch",
			},
			{
				"<leader>.t",
				function()
					Snacks.scratch({ ft = "text" })
				end,
				desc = "Toggle Scratch",
			},
			{
				"<leader>.m",
				function()
					Snacks.scratch({ ft = "markdown" })
				end,
				desc = "Toggle Scratch",
			},
			{
				"<leader>.S",
				function()
					Snacks.scratch.select()
				end,
				desc = "Select Scratch",
			},
			{
				"<leader>un",
				function()
					Snacks.picker.notifications()
				end,
				desc = "Nofitication History",
			},
			{
				"<leader>e",
				function()
					Snacks.explorer({
						cwd = vim.fn.expand("%:p:h"),
					})
				end,
				desc = "File Explorer",
			},
			{
				"<leader>E",
				function()
					Snacks.explorer({
						cwd = vim.fn.getcwd(),
					})
				end,
				desc = "File Explorer (cwd)",
			},
		},
	},
}
