return {
  "chentoast/marks.nvim",
  event = "VeryLazy",
  config = function()
    require("marks").setup({
      -- Varsayılan harf işaretlerini (a-z, A-Z) görünür yapar
      builtin_marks = { ".", "<", ">", "^" },
      default_mappings = true,
      signs = true,
      mappings = {}
    })
  end,
}

