return {
	{ "williamboman/mason.nvim", config = true },
	{ "williamboman/mason-lspconfig.nvim", dependencies = { "neovim/nvim-lspconfig", "williamboman/mason.nvim" } },
	{ "neovim/nvim-lspconfig" },
	{
		-- installs any missing tool below on startup (in the background)
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		dependencies = { "williamboman/mason.nvim" },
		opts = {
			ensure_installed = {
				-- lsp servers (after/plugin/lspconfig.lua)
				"lua-language-server",
				"gopls",
				"typescript-language-server",
				"svelte-language-server",
				"json-lsp",
				"rust-analyzer",
				"clangd",
				"typos-lsp",
				"copilot-language-server",
				-- linters (plugins/misc/lint.lua); eslint comes from the system
				"selene",
				"golangci-lint",
				-- formatters (plugins/misc/conform.lua); gofmt and rustfmt ship with their toolchains
				"stylua",
				"prettier",
				"goimports",
				"goimports-reviser",
				-- needs python3-venv: "black", "isort", "gdtoolkit",
				-- debuggers (plugins/misc/dap.lua)
				"delve",
				"js-debug-adapter",
			},
		},
	},
}
