local vscodefun = function()
  return vim.g.vscode == nil
end

return {
  {
    "j-hui/fidget.nvim",
    cond = vscodefun,
    opts = {
      -- options
    },
  },
  {
    "2kabhishek/nerdy.nvim",
    cmd = "Nerdy",
    cond = vscodefun,
    keys = {
      { "<leader>ni", "<cmd>Nerdy<cr>", desc = "Pick Icon" },
    },
  },
  -- {
  --   "jackMort/ChatGPT.nvim",
  --   cmd = { "ChatGPTActAs", "ChatGPT" },
  --   opts = {},
  -- },
  {
    "folke/noice.nvim",
    cond = vscodefun,
    opts = function(_, opts)
      table.insert(opts.routes, {
        filter = {
          event = "notify",
          find = "No information available",
        },
        opts = { skip = true },
      })
      local focused = true
      vim.api.nvim_create_autocmd("FocusGained", {
        callback = function()
          focused = true
        end,
      })
      vim.api.nvim_create_autocmd("FocusLost", {
        callback = function()
          focused = false
        end,
      })
      table.insert(opts.routes, 1, {
        filter = {
          ["not"] = {
            event = "lsp",
            kind = "progress",
          },
          cond = function()
            return not focused
          end,
        },
        view = "notify_send",
        opts = { stop = false },
      })

      opts.commands = {
        all = {
          -- options for the message history that you get with `:Noice`
          view = "split",
          opts = { enter = true, format = "details" },
          filter = {},
        },
      }
      -- opts.status = { lsp_progress = { event = "lsp", kind = "progress" } }

      vim.api.nvim_create_autocmd("FileType", {
        pattern = "markdown",
        callback = function(event)
          vim.schedule(function()
            require("noice.text.markdown").keys(event.buf)
          end)
        end,
      })
    end,
  },
}
