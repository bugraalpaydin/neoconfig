return {
  "obsidian-nvim/obsidian.nvim",
  version = "*", -- use latest release, remove to use latest commit
  ---@module 'obsidian'
  ---@type obsidian.config
  opts = {
    ui = {
        enable = false,
    },
    legacy_commands = false, -- this will be removed in 4.0.0
    dependencies = {
            "nvim-lua/plenary.nvim",
    },
    workspaces = {
      {
        name = "personal",
        path = "~/personalFiles/note_vault/",
      },
    },
  },
}
