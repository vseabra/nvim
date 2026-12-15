return {
	{ "williamboman/mason.nvim", config = true },
	{ "williamboman/mason-lspconfig.nvim", dependencies = { "neovim/nvim-lspconfig", "williamboman/mason.nvim" } },
	{ "neovim/nvim-lspconfig" },
}
