return {
	{
		"nvim-lualine/lualine.nvim",
		dependencies = {
			"nvim-tree/nvim-web-devicons",
		},
		opts = {
			options = {
				theme = "auto",
				globalstatus = true,
				component_separators = {
					left = "",
					right = "",
				},
				section_separators = {
					left = "",
					right = "",
				},
			},

			sections = {
				lualine_a = {
					"mode",
				},

				lualine_b = {
					"branch",
				},

				lualine_c = {
					{
						"filename",
						file_status = true,
						path = 1,
						symbols = {
							modified = " [✎]",
							readonly = " ",
							unnamed = "[No Name]",
						},
					},
				},

				lualine_x = {
					{
						"diagnostics",
						sources = { "nvim_diagnostic" },
					},
					{
						function()
							local recording = vim.fn.reg_recording()

							if recording == "" then
								return ""
							end

							return "@ Recording @" .. recording
						end,
						color = { fg = "#EBCB8B", gui = "bold" },
					},
					"filetype",
					"encoding",
				},

				lualine_y = {
					"progress",
				},

				lualine_z = {
					"location",
				},
			},
		},
        config = function (_, opts)
            require("lualine").setup(opts)

            local group = vim.api.nvim_create_augroup("LualineMacroRecording", {
                clear = true
            })

            vim.api.nvim_create_autocmd({ "RecordingEnter", "RecordingLeave", }, {
                group = group,
                callback = function ()
                    require("lualine").refresh()
                end
            })
        end
	},
}
