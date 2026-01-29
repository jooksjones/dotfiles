return {
  {
    'nvim-mini/mini.ai',
    version = '*',
    config = function() require('mini.ai').setup() end,
  },
  {
    'nvim-mini/mini.pairs',
    version = '*',
    config = function() require('mini.pairs').setup() end,
  },
  {
    'nvim-mini/mini.surround',
    version = '*',
    config = function() require('mini.surround').setup() end,
  },
  {
    'nvim-mini/mini.icons',
    version = '*',
    config = function() require('mini.icons').setup() end,
  },
  {
    'nvim-mini/mini.files',
    version = '*',
    config = function() require('mini.files').setup() end,
  },
  {
    'nvim-mini/mini.pick',
    version = '*',
    config = function() require('mini.pick').setup() end,
  },
  {
    'nvim-mini/mini.clue',
    version = '*',
    config = function()
      local miniclue = require('mini.clue')
      miniclue.setup({
        window = {
          delay = 300,
          config = {
            width = 50,
            border = "rounded",
          },
        },

        triggers = {
          -- Leader
          { mode = 'n', keys = '<Leader>' },
          { mode = 'x', keys = '<Leader>' },

          -- Surround (sa, sd, sr, sf, sF, sh)
          { mode = 'n', keys = 's' },

          -- Text objects (a/i in operator-pending and visual)
          { mode = 'o', keys = 'a' },
          { mode = 'o', keys = 'i' },
          { mode = 'x', keys = 'a' },
          { mode = 'x', keys = 'i' },

          -- Built-in
          { mode = 'n', keys = '[' },
          { mode = 'n', keys = ']' },
          { mode = 'i', keys = '<C-x>' },
          { mode = 'n', keys = 'g' },
          { mode = 'x', keys = 'g' },
          { mode = 'n', keys = "'" },
          { mode = 'n', keys = '`' },
          { mode = 'x', keys = "'" },
          { mode = 'x', keys = '`' },
          { mode = 'n', keys = '"' },
          { mode = 'x', keys = '"' },
          { mode = 'i', keys = '<C-r>' },
          { mode = 'c', keys = '<C-r>' },
          { mode = 'n', keys = '<C-w>' },
          { mode = 'n', keys = 'z' },
          { mode = 'x', keys = 'z' },
        },

        clues = {
          -- === Leader groups ===
          { mode = 'n', keys = '<Leader>e', desc = '+explore/edit' },
          { mode = 'n', keys = '<Leader>f', desc = '+find (pick)' },
          { mode = 'n', keys = '<Leader>x', desc = '+diagnostics (trouble)' },
          { mode = 'n', keys = '<Leader>c', desc = '+code' },
          { mode = 'n', keys = '<Leader>m', desc = '+markdown' },

          -- === g: goto/misc (grouped) ===
          { mode = 'n', keys = 'gd', postkeys = '', desc = 'Go to definition' },
          { mode = 'n', keys = 'gD', postkeys = '', desc = 'Go to declaration' },
          { mode = 'n', keys = 'gi', postkeys = '', desc = 'Go to implementation' },
          { mode = 'n', keys = 'gr', postkeys = '', desc = 'Go to references' },
          { mode = 'n', keys = 'gx', postkeys = '', desc = 'Open under cursor' },
          { mode = 'n', keys = 'gf', postkeys = '', desc = 'Go to file under cursor' },
          { mode = 'n', keys = 'gg', postkeys = '', desc = 'Go to first line' },
          { mode = 'n', keys = 'ge', postkeys = '', desc = 'End of prev word' },
          { mode = 'n', keys = 'gE', postkeys = '', desc = 'End of prev WORD' },
          { mode = 'n', keys = 'g;', postkeys = '', desc = 'Last change position' },
          { mode = 'n', keys = 'g,', postkeys = '', desc = 'Newer change position' },
          { mode = 'n', keys = 'gn', postkeys = '', desc = 'Next search match (visual)' },
          { mode = 'n', keys = 'gN', postkeys = '', desc = 'Prev search match (visual)' },
          { mode = 'n', keys = 'gj', postkeys = '', desc = 'Down (display line)' },
          { mode = 'n', keys = 'gk', postkeys = '', desc = 'Up (display line)' },
          { mode = 'n', keys = 'g0', postkeys = '', desc = 'Start of display line' },
          { mode = 'n', keys = 'g$', postkeys = '', desc = 'End of display line' },
          { mode = 'n', keys = 'gJ', postkeys = '', desc = 'Join lines (no space)' },
          { mode = 'n', keys = 'gu', postkeys = '', desc = 'Lowercase (operator)' },
          { mode = 'n', keys = 'gU', postkeys = '', desc = 'Uppercase (operator)' },
          { mode = 'n', keys = 'g~', postkeys = '', desc = 'Toggle case (operator)' },
          { mode = 'n', keys = 'ga', postkeys = '', desc = 'Print ascii value' },
          { mode = 'n', keys = 'g8', postkeys = '', desc = 'Print utf-8 bytes' },
          { mode = 'n', keys = 'g<C-g>', postkeys = '', desc = 'Show cursor info' },

          -- === mini.surround: s ===
          { mode = 'n', keys = 'sa', postkeys = '', desc = 'Add surrounding' },
          { mode = 'n', keys = 'sd', postkeys = '', desc = 'Delete surrounding' },
          { mode = 'n', keys = 'sr', postkeys = '', desc = 'Replace surrounding' },
          { mode = 'n', keys = 'sf', postkeys = '', desc = 'Find surrounding (right)' },
          { mode = 'n', keys = 'sF', postkeys = '', desc = 'Find surrounding (left)' },
          { mode = 'n', keys = 'sh', postkeys = '', desc = 'Highlight surrounding' },
          { mode = 'n', keys = 'sn', postkeys = '', desc = 'Update n_lines (search range)' },

          -- === mini.ai: text objects (a = around, i = inside) ===
          -- After pressing a/i you pick the object:

          -- Brackets & quotes
          { mode = 'o', keys = 'a)', desc = 'Around ()' },
          { mode = 'o', keys = 'i)', desc = 'Inside ()' },
          { mode = 'o', keys = 'a]', desc = 'Around []' },
          { mode = 'o', keys = 'i]', desc = 'Inside []' },
          { mode = 'o', keys = 'a}', desc = 'Around {}' },
          { mode = 'o', keys = 'i}', desc = 'Inside {}' },
          { mode = 'o', keys = 'a>', desc = 'Around <>' },
          { mode = 'o', keys = 'i>', desc = 'Inside <>' },
          { mode = 'o', keys = 'a"', desc = 'Around "' },
          { mode = 'o', keys = 'i"', desc = 'Inside "' },
          { mode = 'o', keys = "a'", desc = "Around '" },
          { mode = 'o', keys = "i'", desc = "Inside '" },
          { mode = 'o', keys = 'a`', desc = 'Around `' },
          { mode = 'o', keys = 'i`', desc = 'Inside `' },

          -- Semantic objects
          { mode = 'o', keys = 'af', desc = 'Around function call' },
          { mode = 'o', keys = 'if', desc = 'Inside function call' },
          { mode = 'o', keys = 'aa', desc = 'Around argument' },
          { mode = 'o', keys = 'ia', desc = 'Inside argument' },
          { mode = 'o', keys = 'at', desc = 'Around tag (<div>...</div>)' },
          { mode = 'o', keys = 'it', desc = 'Inside tag' },
          { mode = 'o', keys = 'ab', desc = 'Around block (any bracket)' },
          { mode = 'o', keys = 'ib', desc = 'Inside block (any bracket)' },
          { mode = 'o', keys = 'aq', desc = 'Around quote (any)' },
          { mode = 'o', keys = 'iq', desc = 'Inside quote (any)' },
          { mode = 'o', keys = 'a?', desc = 'Around (user prompt)' },
          { mode = 'o', keys = 'i?', desc = 'Inside (user prompt)' },

          -- Same for visual mode
          { mode = 'x', keys = 'a)', desc = 'Around ()' },
          { mode = 'x', keys = 'i)', desc = 'Inside ()' },
          { mode = 'x', keys = 'a]', desc = 'Around []' },
          { mode = 'x', keys = 'i]', desc = 'Inside []' },
          { mode = 'x', keys = 'a}', desc = 'Around {}' },
          { mode = 'x', keys = 'i}', desc = 'Inside {}' },
          { mode = 'x', keys = 'a>', desc = 'Around <>' },
          { mode = 'x', keys = 'i>', desc = 'Inside <>' },
          { mode = 'x', keys = 'a"', desc = 'Around "' },
          { mode = 'x', keys = 'i"', desc = 'Inside "' },
          { mode = 'x', keys = "a'", desc = "Around '" },
          { mode = 'x', keys = "i'", desc = "Inside '" },
          { mode = 'x', keys = 'a`', desc = 'Around `' },
          { mode = 'x', keys = 'i`', desc = 'Inside `' },
          { mode = 'x', keys = 'af', desc = 'Around function call' },
          { mode = 'x', keys = 'if', desc = 'Inside function call' },
          { mode = 'x', keys = 'aa', desc = 'Around argument' },
          { mode = 'x', keys = 'ia', desc = 'Inside argument' },
          { mode = 'x', keys = 'at', desc = 'Around tag' },
          { mode = 'x', keys = 'it', desc = 'Inside tag' },
          { mode = 'x', keys = 'ab', desc = 'Around block (any bracket)' },
          { mode = 'x', keys = 'ib', desc = 'Inside block (any bracket)' },
          { mode = 'x', keys = 'aq', desc = 'Around quote (any)' },
          { mode = 'x', keys = 'iq', desc = 'Inside quote (any)' },
          { mode = 'x', keys = 'a?', desc = 'Around (user prompt)' },
          { mode = 'x', keys = 'i?', desc = 'Inside (user prompt)' },

          -- Built-in generators
          miniclue.gen_clues.square_brackets(),
          miniclue.gen_clues.builtin_completion(),
          miniclue.gen_clues.g(),
          miniclue.gen_clues.marks(),
          miniclue.gen_clues.registers(),
          miniclue.gen_clues.windows(),
          miniclue.gen_clues.z(),
        },
      })
    end,
  },
}
