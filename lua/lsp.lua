-- lua/lsp.lua

require("mason").setup()
require("mason-lspconfig").setup()

-- Rounded borders for diagnostics floats
vim.diagnostic.config({
	float = { border = "rounded" },
})

-- Keymaps when LSP attaches (your pretty_hover mapping)
vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(args)
		local bufnr = args.buf
		local opts = { buffer = bufnr }

		vim.keymap.set("n", "K", function()
			require("pretty_hover").hover()
		end, vim.tbl_extend("force", opts, { desc = "Pretty Hover" }))
	end,
})

-- ✅ Neovim 0.11+ way:
-- This *extends* the default config provided by nvim-lspconfig (no require("lspconfig") needed)
vim.lsp.config("lua_ls", {
	settings = {
		Lua = {
			diagnostics = { globals = { "vim" } },
		},
	},
})

vim.lsp.config("gopls", {
	settings = {
		gopls = {
			analyses = {
				unusedparams = true,
				shadow = true,
			},
			staticcheck = true,
			gofumpt = true,
		},
	},
})

-- Enable (start automatically for matching filetypes)
vim.lsp.enable("lua_ls")
vim.lsp.enable("gopls")
