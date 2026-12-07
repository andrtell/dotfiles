vim.g.mapleader      = ";"
vim.g.maplocalleader = ","

require("config.options")
require("config.keymaps")
require("config.pack")

require("config.lsp")
require("config.diagnostics")
require("config.treesitter")
require("config.ui")
require("config.autocmds")
