require("config.options")
require("config.keymaps")
require("config.autocmds")
require("config.lsp")

local lazypath = vim.fn.stdpath("data") .. "lazy/lazy.vim"

if not (vim.uv or vim.loop).fs_stat(lazypath) then
	local lazyrepo = "https://github.com/folke/lazy.nvim.git"
	local result = vim.fn.system({
		"git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath
	})

	if vim.v.shell_error ~= 0 then
		error("Error installing lazy.nvim: \n" .. result)
	end
end

vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
	spec = {
		{
			import = "plugins"
		},
	},
    change_detection = {
        enabled = true,
        notify = false,
    }
})

