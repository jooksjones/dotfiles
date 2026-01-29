local template_dir = vim.fn.stdpath("config") .. "/templates/"

local templates = {
  { name = "JMAP (default)", file = "jmap.latex" },
  { name = "Intel Report", file = "intel-report.latex" },
  { name = "Notes", file = "notes.latex" },
  { name = "Knowledge Share", file = "knowledge-share.latex" },
}

local function convert_with_template()
  require("md-pdf").convert_md_to_pdf()
end

local function pick_template_and_convert()
  local source_buf = vim.api.nvim_get_current_buf()
  local items = {}
  for _, t in ipairs(templates) do
    table.insert(items, t.name)
  end

  require("mini.pick").start({
    source = {
      name = "PDF Template",
      items = items,
      choose = function(item)
        -- Switch back to the markdown buffer before converting
        vim.api.nvim_set_current_buf(source_buf)
        for _, t in ipairs(templates) do
          if t.name == item then
            require("md-pdf").setup({
              margins = "2cm",
              highlight = "tango",
              toc = true,
              preview_cmd = function() return "zathura" end,
              title_page = true,
              pdf_engine = "xelatex",
              fonts = {
                main_font = "Monaspace Argon NF",
                sans_font = "Monaspace Krypton NF",
                mono_font = "Monaspace Neon NF",
              },
              pandoc_user_args = {
                "--template=" .. template_dir .. t.file,
              },
            })
            require("md-pdf").convert_md_to_pdf()
            return
          end
        end
      end,
    },
  })
end

return {
  "arminveres/md-pdf.nvim",
  keys = {
    { "<leader>mp", convert_with_template, desc = "Markdown to PDF" },
    { "<leader>mP", pick_template_and_convert, desc = "Markdown to PDF (pick template)" },
  },
  opts = {
    margins = "2cm",
    highlight = "tango",
    toc = true,
    preview_cmd = function() return "zathura" end,
    title_page = true,
    pdf_engine = "xelatex",
    fonts = {
      main_font = "Monaspace Argon NF",
      sans_font = "Monaspace Krypton NF",
      mono_font = "Monaspace Neon NF",
    },
    pandoc_user_args = {
      "--template=" .. template_dir .. "jmap.latex",
    },
  },
}
