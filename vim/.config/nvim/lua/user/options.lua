vim.opt.splitbelow = true
vim.opt.splitright = true
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.hlsearch = false
vim.opt.showmatch = true
vim.opt.ignorecase = true
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true
vim.opt.sidescrolloff = 8
vim.opt.scrolloff = 8
vim.g.clipboard = "osc52"
vim.opt.clipboard = "unnamedplus"

if vim.g.vscode ~= nil then
  vim.opt.timeoutlen = 300
else
  vim.opt.timeoutlen = 400
  vim.opt.termguicolors = true
  vim.opt.wrap = false
  vim.opt.smartcase = true
  vim.opt.swapfile = false
  vim.opt.backup = false
  vim.opt.undodir = "~/.vim/undodir"
  vim.opt.incsearch = true
  vim.opt.mouse = "va"
  vim.opt.cursorline = true
  vim.opt.ttyfast = true

  vim.cmd([[colorscheme carbonfox]])
  vim.opt.background = "dark"
  vim.g.highlighturl_enabled = true
end
