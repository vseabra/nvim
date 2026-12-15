-- completion capabilities are added to every server by blink.cmp

vim.diagnostic.config({
	virtual_text = true,
	signs = {
		text = {
			[vim.diagnostic.severity.ERROR] = "",
			[vim.diagnostic.severity.WARN] = "",
			[vim.diagnostic.severity.HINT] = "",
			[vim.diagnostic.severity.INFO] = "",
		},
	},
	update_in_insert = true,
	underline = false,
	severity_sort = true,
	float = {
		focusable = true,
		style = "minimal",
		border = "none",
		source = true,
		header = "",
		prefix = function(diagnostic)
			local severity_hl_map = {
				-- TODO: custom hl groups here
				[vim.diagnostic.severity.ERROR] = "Exception",
				[vim.diagnostic.severity.WARN] = "Type",
				[vim.diagnostic.severity.INFO] = "Include",
				[vim.diagnostic.severity.HINT] = "Character",
			}
			return " ", severity_hl_map[diagnostic.severity]
		end,
	},
})

local lspconfig = vim.lsp.config

vim.lsp.enable("copilot")

--  _
-- | |_   _  __ _
-- | | | | |/ _` |
-- | | |_| | (_| |
-- |_|\__,_|\__,_|

lspconfig("lua_ls", {
	settings = {
		Lua = {
			runtime = {
				version = "LuaJIT",
			},
			diagnostics = {
				globals = {
					"vim",
					"require",
				},
			},
			workspace = {
				library = vim.api.nvim_get_runtime_file("", true),
			},
			telemetry = {
				enable = false,
			},
		},
	},
})
vim.lsp.enable("lua_ls")

--                _ _
--  _____   _____| | |_ ___
-- / __\ \ / / _ \ | __/ _ \
-- \__ \\ V /  __/ | ||  __/
-- |___/ \_/ \___|_|\__\___|

vim.lsp.enable("svelte")

--    _
--   (_)___  ___  _ __
--   | / __|/ _ \| '_ \
--   | \__ \ (_) | | | |
--  _/ |___/\___/|_| |_|
-- |__/

vim.lsp.enable("jsonls")

--  _                                   _       _
-- | |_ _   _ _ __   ___  ___  ___ _ __(_)_ __ | |_
-- | __| | | | '_ \ / _ \/ __|/ __| '__| | '_ \| __|
-- | |_| |_| | |_) |  __/\__ \ (__| |  | | |_) | |_
--  \__|\__, | .__/ \___||___/\___|_|  |_| .__/ \__|
--      |___/|_|                         |_|

vim.lsp.enable("ts_ls")

--   __ _  ___
--  / _` |/ _ \
-- | (_| | (_) |
--  \__, |\___/
--  |___/

vim.lsp.enable("gopls")

--                 _
--  _ __ _   _ ___| |_
-- | '__| | | / __| __|
-- | |  | |_| \__ \ |_
-- |_|   \__,_|___/\__|

lspconfig("rust_analyzer", {
	settings = {
		completion = {
			callable = { snippets = "fill_arguments" },
			fullFunctionSignatures = { enable = true },
		},
		procMacro = { enable = true },
		check = {
			command = "clippy",
			allFeatures = true,
			extraArgs = {
				"--",
				"--no-deps",
				"-Dclippy::correctness",
				"-Dclippy::complexity",
				"-Wclippy::perf",
				"-Wclippy::pedantic",
			},
		},
		cargo = {
			features = "all",
		},
	},
})
vim.lsp.enable("rust_analyzer")
vim.lsp.enable("clangd")

--  _
-- | |_ _   _ _ __   ___  ___
-- | __| | | | '_ \ / _ \/ __|
-- | |_| |_| | |_) | (_) \__ \
--  \__|\__, | .__/ \___/|___/
--      |___/|_|

vim.lsp.enable("typos_lsp")

-- Global mappings.
-- See `:help vim.diagnostic.*` for documentation on any of the below functions
vim.keymap.set("n", "gl", vim.diagnostic.open_float)
vim.keymap.set("n", "[d", function()
	vim.diagnostic.jump({ count = -1, float = true })
end)
vim.keymap.set("n", "]d", function()
	vim.diagnostic.jump({ count = 1, float = true })
end)
vim.keymap.set("n", "<space>q", vim.diagnostic.setloclist)
vim.keymap.set("n", "K", function()
	vim.lsp.buf.hover({ border = "none" })
end)
