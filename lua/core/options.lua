 --   require 'core.options'
 --   require 'core.options'
 --   require 'core.options'
 --   require 'core.options'
 --   require 'core.options'
vim.wo.number = true -- Make line numbers default (default: false)
vim.o.relativenumber = true -- Set relative numbered lines (default: false)
vim.o.clipboard = 'unnamedplus' -- Sync clipboard between OS and Neovim. (default: '')
vim.g.clipboard = {
  name = 'tmuxClipboard',
  copy = {
     ['+'] = 'xclip -selection clipboard',
     ['*'] = 'xclip -selection primary',
  },
  paste = {
     -- 'tr -d "\n"' parametresi sayesinde kelimelerin altına yeni satır eklenmesi engellenir
     ['+'] = 'xclip -selection clipboard -o | tr -d "\\n"',
     ['*'] = 'xclip -selection primary -o | tr -d "\\n"',
  },
  cache_enabled = 1,
}

vim.o.wrap = false -- Display lines as one long line (default: true)
vim.o.linebreak = true -- Companion to wrap, don't split words (default: false)
vim.o.mouse = 'a' -- Enable mouse mode (default: '')
vim.o.autoindent = true -- Copy indent from current line when starting new one (default: true)
vim.o.ignorecase = true -- Case-insensitive searching UNLESS \C or capital in search (default: false)
vim.o.smartcase = true -- Smart case (default: false)
vim.o.shiftwidth = 4 -- The number of spaces inserted for each indentation (default: 8)
vim.o.tabstop = 4 -- Insert n spaces for a tab (default: 8)
vim.o.softtabstop = 4 -- Number of spaces that a tab counts for while performing editing operations (default: 0)
vim.o.expandtab = true -- Convert tabs to spaces (default: false)
vim.o.scrolloff = 4 -- Minimal number of screen lines to keep above and below the cursor (default: 0)
vim.o.sidescrolloff = 8 -- Minimal number of screen columns either side of cursor if wrap is `false` (default: 0)
vim.o.cursorline = true -- Highlight the current line (default: false)
vim.opt_local.conceallevel = 1

