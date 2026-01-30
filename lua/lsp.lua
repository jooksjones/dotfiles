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

vim.lsp.config("yamlls", {
	settings = {
		yaml = {
			schemas = {
				["https://raw.githubusercontent.com/ansible/ansible-lint/main/src/ansiblelint/schemas/ansible.json#/$defs/playbook"] = "playbooks/*.{yml,yaml}",
				["https://raw.githubusercontent.com/ansible/ansible-lint/main/src/ansiblelint/schemas/tasks.json"] = "roles/*/tasks/*.{yml,yaml}",
				["https://raw.githubusercontent.com/ansible/ansible-lint/main/src/ansiblelint/schemas/ansible.json#/$defs/hosts"] = "inventory/*.{yml,yaml}",
			},
			validate = true,
			completion = true,
			hover = true,
		},
	},
})

vim.lsp.config("ansiblels", {})

-- Enable (start automatically for matching filetypes)
vim.lsp.enable("lua_ls")
vim.lsp.enable("gopls")
vim.lsp.enable("yamlls")
vim.lsp.enable("ansiblels")
