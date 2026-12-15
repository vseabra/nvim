-- Remap space as leader key
vim.keymap.set("", "<Space>", "<Nop>", { silent = true })
vim.g.mapleader = " "
vim.g.maplocalleader = " "

require("seabra.options")

if vim.g.vscode then
	vim.opt.runtimepath:remove(vim.fn.stdpath("config") .. "/after")
else
	require("seabra.lazy")
	require("lazy").setup({ spec = { { import = "seabra.plugins.core" }, { import = "seabra.plugins.misc" } } })

	require("seabra.colorscheme")
	require("seabra.highlights")
	require("seabra.whichkey")
end
