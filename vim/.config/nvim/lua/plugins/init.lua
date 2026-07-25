local vscodefun = function()
  return vim.g.vscode == nil
end

local has_compiler = vim.fn.executable("cc") == 1
  or vim.fn.executable("gcc") == 1
  or vim.fn.executable("clang") == 1
  or vim.fn.executable("zig") == 1

return {
  { "AndrewRadev/switch.vim",              cond = vscodefun },
  {
    "easymotion/vim-easymotion",
    cond = vscodefun,
  },
  --Things not required in Vscode
  --

  { "wbthomason/packer.nvim",              cond = vscodefun },
  { "nvim-lua/plenary.nvim",               cond = vscodefun },
  { "nvim-lua/popup.nvim",                 cond = vscodefun },
  { "windwp/nvim-autopairs",               cond = vscodefun },
  { "tpope/vim-commentary",                cond = vscodefun },
  { "nvim-tree/nvim-web-devicons",          cond = vscodefun },
  { "nvim-tree/nvim-tree.lua",              cond = vscodefun },
  { "famiu/bufdelete.nvim",                cond = vscodefun },

  { "akinsho/bufferline.nvim",             cond = vscodefun },
  { "nvim-lualine/lualine.nvim",           cond = vscodefun },
  { "akinsho/toggleterm.nvim",             cond = vscodefun },
  { "ahmedkhalf/project.nvim",             cond = vscodefun },
  { "lukas-reineke/indent-blankline.nvim", cond = vscodefun },
  { "goolord/alpha-nvim",                  cond = vscodefun },
  { "folke/which-key.nvim",                cond = vscodefun, event = "VeryLazy" },

  { "martinsione/darkplus.nvim",           cond = vscodefun },
  { "NTBBloodbath/doom-one.nvim",          cond = vscodefun },
  { "morhetz/gruvbox",                     cond = vscodefun },
  { "joshdick/onedark.vim",                cond = vscodefun },
  { "lunarvim/Onedarker.nvim",             cond = vscodefun },
  { "arcticicestudio/nord-vim",            cond = vscodefun },
  { "EdenEast/nightfox.nvim",              cond = vscodefun },
  { "tomasiser/vim-code-dark",             cond = vscodefun },
  { "sonph/onehalf",                       rtp = "vim", cond = vscodefun },
  { "drewtempelmeyer/palenight.vim",       cond = vscodefun },
  { "sainnhe/gruvbox-material",            cond = vscodefun },
  { "ntk148v/vim-horizon",                 cond = vscodefun },
  { "NLKNguyen/papercolor-theme",          cond = vscodefun },
  {
    "olivercederborg/poimandres.nvim",
    opts = function()
      require("poimandres").setup({})
    end,
    cond = vscodefun,
  },
  {
    "catppuccin/nvim",
    as = "catppuccin",
    cond = vscodefun,
  },
  { "NvChad/base46",                       cond = vscodefun },

  { "rcarriga/nvim-notify",          cond = vscodefun },
  {
    "neovim/nvim-lspconfig",
    lazy = false,
    config = function()
      require("user.lsp")
    end,
    cond = vscodefun,
  },

  { "github/copilot.vim",              cond = vscodefun },

  -- Telescope
  { "nvim-telescope/telescope.nvim",   cond = vscodefun },
  {
    "nvim-telescope/telescope-fzf-native.nvim",
    build = "make",
    cond = function()
      return vscodefun() and has_compiler and vim.fn.executable("make") == 1
    end,
  }, -- Treesitter
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "master",
    build = has_compiler and ":TSUpdate" or nil,
    cond = vscodefun,
  },
  { "nvim-treesitter/nvim-treesitter-context",     cond = vscodefun },
  { "JoosepAlviste/nvim-ts-context-commentstring", cond = vscodefun },
  { "windwp/nvim-ts-autotag",                      cond = vscodefun },
  { "nvim-telescope/telescope-file-browser.nvim",  cond = vscodefun },

  -- Lua
  {
    "folke/todo-comments.nvim",
    dependencies = "nvim-lua/plenary.nvim",
    opts = function()
      require("todo-comments").setup({
        -- your optsuration comes here
        -- or leave it empty to  ,the default settings
        -- refer to the optsuration section below
      })
    end,
    cond = vscodefun,
  },

  --[[ { ]]
  --[[   "aserowy/tmux.nvim", ]]
  --[[   opts = function() ]]
  --[[     require("tmux").setup({ ]]
  --[[       -- overwrite default optsuration ]]
  --[[       -- here, e.g. to enable default bindings ]]
  --[[       copy_sync = { ]]
  --[[         -- enables copy sync and overwrites all register actions to ]]
  --[[         -- sync registers *, +, unnamed, and 0 till 9 from tmux in advance ]]
  --[[         enable = true, ]]
  --[[       }, ]]
  --[[       navigation = { ]]
  --[[         -- enables default keybindings (C-hjkl) for normal mode ]]
  --[[         enable_default_keybindings = true, ]]
  --[[         cycle_navigation = true, ]]
  --[[       }, ]]
  --[[       resize = { ]]
  --[[         -- enables default keybindings (A-hjkl) for normal mode ]]
  --[[         enable_default_keybindings = false, ]]
  --[[       }, ]]
  --[[     }) ]]
  --[[   end, ]]
  --[[   cond = vscodefun, ]]
  --[[   lazy = false, ]]
  --[[ }, ]]

  -- Git
  {
    "lewis6991/gitsigns.nvim",
    cond = vscodefun,
    opts = {
      -- icons
      signcolumn = true, -- Toggle with `:Gitsigns toggle_signs`
    },
  },
  { "kdheepak/lazygit.vim",            cond = vscodefun, cmd = "LazyGit" },

  --{ "yorickpeterse/nvim-window.git", cond = vscodefun },

  -- Highlight colors
  { "norcalli/nvim-colorizer.lua",     cond = vscodefun },

  { "stevearc/dressing.nvim",          cond = vscodefun },

  { "yamatsum/nvim-cursorline",        cond = vscodefun },

  -- Firevim

  -- Dap
  --
  { "mfussenegger/nvim-dap",           cond = vscodefun },
  { "rcarriga/nvim-dap-ui",            cond = vscodefun, dependencies = "nvim-neotest/nvim-nio" },
  { "theHamsta/nvim-dap-virtual-text", cond = vscodefun },
  { "ldelossa/nvim-dap-projects",      cond = vscodefun },
  {
    "mfussenegger/nvim-dap-python",
    cond = vscodefun,
    opts = function()
      require("dap-python").setup("~/.virtualenvs/debugpy/bin/python")
      require("dap-python").test_runner = "pytest"
    end,
  },

  {
    "folke/trouble.nvim",
    dependencies = "kyazdani42/nvim-web-devicons",
    opts = function()
      require("trouble").setup({
        -- your optsuration comes here
        -- or leave it empty to  ,the default settings
        -- refer to the optsuration section below
      })
    end,
    cond = vscodefun,
  },
  {
    "folke/lsp-colors.nvim",
    opts = function()
      require("lsp-colors").setup({
        Error = "#db4b4b",
        Warning = "#e0af68",
        Information = "#0db9d7",
        Hint = "#10B981",
      })
    end,
    cond = vscodefun,
  },

  {
    "nvim-telescope/telescope-file-browser.nvim",
    dependencies = { "nvim-telescope/telescope.nvim", "nvim-lua/plenary.nvim" },
    cond = vscodefun,
  },
}
