return {
  "folke/snacks.nvim",
  priority = 1000,
  lazy = false,
  opts = {
    indent = {
      enabled = true,
      char = "│",
      scope = { char = "│" },
    },
    dashboard = {
      preset = {
        header = "Welcome\n\n"
          .. " ▄▄▄██▀▀▀███▄ ▄███▓ ▄▄▄       ██▓███  \n"
          .. "   ▒██  ▓██▒▀█▀ ██▒▒████▄    ▓██░  ██▒\n"
          .. "   ░██  ▓██    ▓██░▒██  ▀█▄  ▓██░ ██▓▒\n"
          .. "▓██▄██▓ ▒██    ▒██ ░██▄▄▄▄██ ▒██▄█▓▒ ▒\n"
          .. " ▓███▒  ▒██▒   ░██▒ ▓█   ▓██▒▒██▒ ░  ░\n"
          .. " ▒▓▒▒░  ░ ▒░   ░  ░ ▒▒   ▓▒█░▒▓▒░ ░  ░\n"
          .. " ▒ ░▒░  ░  ░      ░  ▒   ▒▒ ░░▒ ░     \n"
          .. " ░ ░ ░  ░      ░     ░   ▒   ░░       \n"
          .. " ░   ░         ░         ░  ░         \n\n"
          .. os.date("%A, %B %d, %Y"),
      },
      sections = {
        { section = "header" },
        { section = "recent_files", limit = 8, padding = 1 },
        { section = "keys", gap = 1, padding = 1 },
        { section = "startup" },
        {
          section = "terminal",
          cmd = "pokemon-colorscripts -r --no-title; sleep .1",
          random = 10,
          pane = 2,
          indent = 4,
          height = 30,
        },
      },
    },
  },
}
