local vscodefun = function()
  return vim.g.vscode == nil
end

return {
  {
    "echasnovski/mini.ai",
    config = function()
      require("mini.ai").setup()
    end,
    cond = vscodefun,
  },

  {
    "echasnovski/mini.surround",
    config = function()
      require("mini.surround").setup()
    end,
  },
  {
    "echasnovski/mini.align",
    config = function()
      require("mini.align").setup()
    end,
    cond = vscodefun,
  },
  {
    'michaeljsmith/vim-indent-object',
    cond = vscodefun,
  },

  {
    "DanielWeidinger/nvim-sshfs",
    cond = vscodefun,
    cmd = { "SSHFSConnect", "SSHFSDisconnect" },
    opts = function()
      require("sshfs").setup({
        mnt_base_dir = vim.fn.expand("$HOME") .. "/mnt",
        width = 0.6,
        height = 0.5,
        connection_icon = "✓",
      })
    end,
  },

  {
    "sindrets/diffview.nvim",
    cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewToggleFiles", "DiffviewFocusFiles" },
    opts = {},
    keys = { { "<leader>gd", "<cmd>DiffviewOpen<cr>", desc = "DiffView" } },
    cond = vscodefun,
  },

  {
    "stevearc/conform.nvim",
    optional = true,
    cond = vscodefun,
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      formatters_by_ft = {
        ["markdown"] = { { "prettierd", "prettier" } },
        ["markdown.mdx"] = { { "prettierd", "prettier" } },
        ["javascript"] = { "dprint" },
        ["javascriptreact"] = { "dprint" },
        ["typescript"] = { "dprint" },
        ["typescriptreact"] = { "dprint" },
      },
      formatters = {
        shfmt = {
          prepend_args = { "-i", "2", "-ci" },
        },
        dprint = {
          condition = function(ctx)
            return vim.fs.find({ "dprint.json" }, { path = ctx.filename, upward = true })[1]
          end,
        },
      },
    },
  },
}
