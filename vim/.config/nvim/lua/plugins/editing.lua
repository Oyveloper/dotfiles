local vscodefun = function()
  return vim.g.vscode == nil
end

local function project_ruff(self, ctx)
  return require("conform.util").find_executable({ ".venv/bin/ruff" }, "ruff")(self, ctx)
end

local function biome_check_args(_, ctx)
  local config_path = vim.fs.find({
    "biome.json",
    "biome.jsonc",
    ".biome.json",
    ".biome.jsonc",
  }, {
    path = ctx.dirname,
    upward = true,
  })[1]

  return {
    "check",
    "--write",
    "--config-path",
    config_path,
    "--stdin-file-path",
    "$FILENAME",
  }
end

return {
  {
    "echasnovski/mini.nvim",
    lazy = false,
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
    cond = vscodefun,
    event = { "BufReadPre", "BufNewFile" },
    cmd = { "ConformInfo" },
    keys = {
      {
        "<leader>cf",
        function()
          require("conform").format({ async = true, lsp_format = "fallback" })
        end,
        mode = "n",
        desc = "Format buffer",
      },
    },
    opts = {
      formatters_by_ft = {
        python = { "ruff_fix", "ruff_format" },
        javascript = { "biome-check" },
        javascriptreact = { "biome-check" },
        typescript = { "biome-check" },
        typescriptreact = { "biome-check" },
        json = { "biome-check" },
        jsonc = { "biome-check" },
        css = { "biome-check" },
        html = { "biome-check" },
      },
      format_on_save = {
        timeout_ms = 2000,
        lsp_format = "fallback",
      },
      formatters = {
        ["biome-check"] = {
          args = biome_check_args,
          require_cwd = true,
        },
        ruff_fix = {
          command = project_ruff,
        },
        ruff_format = {
          command = project_ruff,
        },
      },
    },
  },
}
