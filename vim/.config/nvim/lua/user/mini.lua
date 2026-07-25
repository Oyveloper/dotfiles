require("mini.surround").setup()

if vim.g.vscode == nil then
  require("mini.ai").setup()
  require("mini.align").setup()
  require("mini.snippets").setup()
  require("mini.completion").setup()
end
