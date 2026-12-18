return {
	{
		"echasnovski/mini.files",
		dependencies = {
			{
				"echasnovski/mini.icons",
				opts = {},
			},
		},
		opts = {
			windows = {
				-- preview = true,
				width_focus = 35,
				width_nofocus = 22,
				width_preview = 65,
			},
		},
		keys = {
			{
				"<leader>O",
				function()
					local minifiles = require("mini.files")

					if minifiles.get_explorer_state() ~= nil then
						minifiles.close()
					else
						minifiles.open(vim.fn.getcwd())
					end
				end,
				desc = "Toggle File Explorer (cwd)",
			},
			{
				"<leader>o",
				function()
					local minifiles = require("mini.files")

					if minifiles.get_explorer_state() then
						minifiles.close()
					else
						local file = vim.api.nvim_buf_get_name(0)

						if file == "" then
							file = vim.fn.getcwd()
						end

						minifiles.open(file)
					end
				end,
				desc = "Toggle File Explorer (current file)",
			},
		},
		config = function(_, opts)
			require("mini.files").setup(opts)

			local mini_files_group = vim.api.nvim_create_augroup("MiniFilesAppearance", {
				clear = true,
			})

			-- Rounded borders
			vim.api.nvim_create_autocmd("User", {
				group = mini_files_group,
				pattern = "MiniFilesWindowOpen",
				callback = function(args)
					local win_id = args.data.win_id

					local config = vim.api.nvim_win_get_config(win_id)
					config.border = "rounded"

					vim.api.nvim_win_set_config(win_id, config)
				end,
			})

			-- Center explorer windows
			local function center_minifiles()
				local state = MiniFiles.get_explorer_state()

				if not state then
					return
				end

				local windows = {}
				local min_row, min_col = math.huge, math.huge
				local max_row, max_col = -math.huge, -math.huge

				for _, window in ipairs(state.windows) do
					local win_id = window.win_id

					if vim.api.nvim_win_is_valid(win_id) then
						local config = vim.api.nvim_win_get_config(win_id)

						if config.relative == "editor" then
							table.insert(windows, {
								id = win_id,
								config = config,
							})

							min_row = math.min(min_row, config.row - 1)
							min_col = math.min(min_col, config.col - 1)

							max_row = math.max(max_row, config.row + config.height + 1)
							max_col = math.max(max_col, config.col + config.width + 1)
						end
					end
				end

				if #windows == 0 then
					return
				end

				local height = max_row - min_row
				local width = max_col - min_col

				local target_row = math.max(0, math.floor((vim.o.lines - height) / 2))
				local target_col = math.max(0, math.floor((vim.o.columns - width) / 2))

				local row_offset = target_row - min_row
				local col_offset = target_col - min_col

				for _, window in ipairs(windows) do
					local config = window.config

					config.row = config.row + row_offset
					config.col = config.col + col_offset

					vim.api.nvim_win_set_config(window.id, config)
				end
			end

			vim.api.nvim_create_autocmd("User", {
				group = mini_files_group,
				pattern = "MiniFilesWindowUpdate",
				callback = center_minifiles,
			})
		end,
	},
}
