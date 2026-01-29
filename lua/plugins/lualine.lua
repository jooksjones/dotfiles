return {
  'nvim-lualine/lualine.nvim',
  dependencies = { 'nvim-tree/nvim-web-devicons' },
  event = "VeryLazy",
  opts = {
    options = {
      globalstatus = true,
      section_separators = { left = '', right = '' },
      component_separators = { left = '', right = '' },
    },
    sections = {
      lualine_a = {
        { 'mode', fmt = function(s) return s:sub(1, 1) end },
      },
      lualine_b = {
        { 'branch', icon = '' },
        { 'diff', symbols = { added = ' ', modified = ' ', removed = ' ' } },
      },
      lualine_c = {
        { 'filename', path = 1, symbols = { modified = ' ●', readonly = ' ' } },
      },
      lualine_x = {
        {
          'diagnostics',
          sources = { 'nvim_diagnostic' },
          symbols = { error = ' ', warn = ' ', info = ' ', hint = ' ' },
        },
      },
      lualine_y = {
        { 'filetype', icon_only = true },
        { 'location' },
      },
      lualine_z = {
        { 'progress' },
      },
    },
    inactive_sections = {
      lualine_c = {
        { 'filename', path = 1 },
      },
      lualine_x = { 'location' },
    },
  },
}
