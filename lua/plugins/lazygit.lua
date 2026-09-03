return {
  -- Gitsigns: Satır bazlı anlık Git değişiklikleri
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      require("gitsigns").setup({
        signs = {
          add = { text = "│" },
          change = { text = "│" },
          delete = { text = "_" },
          topdelete = { text = "‾" },
          changedelete = { text = "~" },
        },
        on_attach = function(bufnr)
          local gs = package.loaded.gitsigns

          local function map(mode, l, r, opts)
            opts = opts or {}
            opts.buffer = bufnr
            vim.keymap.set(mode, l, r, opts)
          end

          -- Hunk (kod bloğu) önizleme kısayolu
          map("n", "<leader>hp", gs.preview_hunk, { desc = "Preview Git Hunk" })
          -- Değişikliği geri alma
          map("n", "<leader>hr", gs.reset_hunk, { desc = "Reset Git Hunk" })
        end,
      })
    end,
  },

  -- Diffview: Proje geneli detaylı yan yana karşılaştırma
  {
    "sindrets/diffview.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewToggleFiles" },
    keys = {
      { "<leader>gd", "<cmd>DiffviewOpen<CR>", desc = "Open Diffview" },
      { "<leader>gc", "<cmd>DiffviewClose<CR>", desc = "Close Diffview" },
    },
  },

  -- Lazygit.nvim: Neovim içinde yüzen Lazygit penceresi
  {
    "kdheepak/lazygit.nvim",
    cmd = {
      "LazyGit",
      "LazyGitConfig",
      "LazyGitCurrentFile",
      "LazyGitFilter",
      "LazyGitFilterCurrentFile",
    },
    -- Lazygit'i plenary ile destekliyoruz
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
    keys = {
      { "<leader>lg", "<cmd>LazyGit<CR>", desc = "Open LazyGit" },
    },
  },
}

