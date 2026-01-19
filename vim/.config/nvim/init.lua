vim.g.mapleader = " "
vim.g.maplocalleader = " "

require("user.lazy")
require("user.keymap")
require("user.options")
require('user.mini')

if vim.g.vscode ~= nil then
  require("user.vscode")
else
  require("user.comment")
  require("user.switch")
  require("user.telescope")
  require("user.treesitter")
  require("user.nvimtree")
  require("user.alpha")
  require("user.project")
  require("user.dressing")
  require("user.vscode-theme")
  require("user.lualine")
end
