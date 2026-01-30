return {
  { "williamboman/mason.nvim", config = true },
  {
    "williamboman/mason-lspconfig.nvim",
    opts = {
      ensure_installed = { "lua_ls", "gopls", "yamlls", "ansiblels" },
    },
  },
  { "neovim/nvim-lspconfig" },
}
