vim.lsp.handlers["textDocument/hover"] = vim.lsp.with(vim.lsp.handlers.hover, {
  border = "rounded",
  max_width = 100,
  max_height = 30,
})

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(event)
    vim.keymap.set("n", "gd", vim.lsp.buf.definition, {
      buffer = event.buf,
      desc = "Go to definition",
    })
    vim.keymap.set("n", "gn", function()
      vim.diagnostic.jump({ count = 1, float = true })
    end, {
      buffer = event.buf,
      desc = "Go to next diagnostic",
    })
    vim.keymap.set("n", "gp", function()
      vim.diagnostic.jump({ count = -1, float = true })
    end, {
      buffer = event.buf,
      desc = "Go to previous diagnostic",
    })
  end,
})

vim.lsp.enable("basedpyright")
