return {
  "Mofiqul/dracula.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    local dracula = require("dracula")
    dracula.setup({
      transparent = true, 
      italic_comment = true,
      show_end_of_buffer = true,
    })
    vim.cmd([[colorscheme dracula]])
  end
}

