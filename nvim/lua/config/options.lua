vim.opt.relativenumber = true

vim.opt.splitright = true

vim.opt.expandtab = true
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.smartindent = true

vim.opt.ignorecase = true
vim.opt.smartcase = true

vim.opt.termguicolors = true
vim.opt.signcolumn = "yes"
vim.opt.cursorline = true

vim.opt.clipboard = "unnamedplus"
vim.opt.undofile = true

vim.opt.foldmethod = "expr"
vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.opt.foldenable = true
vim.opt.foldlevel = 99

vim.opt.fillchars = {
	fold = " ",
	foldopen = "",
	foldclose = "",
	foldsep = " ",
	eob = " ",
}

vim.opt.list = false
vim.opt.listchars = {
	space = "·",
	tab = "→ ",
	trail = "·",
	nbsp = "␣",
}

vim.opt.cmdheight = 0
vim.opt.showmode = false

vim.opt.foldtext = "v:lua.CustomFoldText()"

function _G.CustomFoldText()
	local line = vim.fn.getline(vim.v.foldstart)
	local lines = vim.v.foldend - vim.v.foldstart + 1
	return "  " .. line:gsub("^%s*", "") .. " -> " .. lines .. " lines"
end
