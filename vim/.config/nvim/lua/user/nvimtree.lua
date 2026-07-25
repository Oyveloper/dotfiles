-- following options are the default
-- each of these are documented in `:help nvim-tree.OPTION_NAME`
local status_ok, nvim_tree = pcall(require, "nvim-tree")
if not status_ok then
  return
end

-- -- Replaces auto_close
-- local tree_cb = nvim_tree_config.nvim_tree_callback
-- vim.api.nvim_create_autocmd("BufEnter", {
--   nested = true,
--   callback = function()
--     if #vim.api.nvim_list_wins() == 1 and vim.api.nvim_buf_get_name(0):match("NvimTree_") ~= nil then
--       vim.cmd("quit")
--     end
--   end,
-- })

local function on_attach(bufnr)
  local api_status, api = pcall(require, "nvim-tree.api")
  if not api_status then
    return
  end

  local function opts(desc)
    return { desc = "nvim-tree: " .. desc, buffer = bufnr, noremap = true, silent = true, nowait = true }
  end

  -- default mappings
  api.config.mappings.default_on_attach(bufnr)

  -- custom mappings
  vim.keymap.set("n", "?", api.tree.toggle_help, opts("Help"))
  vim.keymap.set("n", "l", api.node.open.edit, opts("Toggle"))
  vim.keymap.set("n", "h", api.node.navigate.parent_close, opts("Toggle"))
  vim.keymap.set("n", "v", api.node.open.vertical, opts("Toggle"))
  vim.keymap.set("n", "s", api.node.open.horizontal, opts("Toggle"))
end

nvim_tree.setup({
  on_attach = on_attach,
  renderer = {
    add_trailing = false,
    group_empty = false,
    highlight_git = "name",
    full_name = false,
    highlight_opened_files = "none",
    -- root_folder_modifier = ":~",
    indent_markers = {
      enable = false,
      icons = {
        corner = "└ ",
        edge = "│ ",
        item = "│ ",
        none = "  ",
      },
    },
    icons = {
      git_placement = "before",
      padding = {
        icon = " ",
      },
      symlink_arrow = " ➛ ",
      show = {
        file = true,
        folder = true,
        folder_arrow = true,
        git = true,
      },
      glyphs = {
        default = "",
        symlink = "",
        folder = {
          arrow_closed = "",
          arrow_open = "",
          default = "",
          open = "",
          empty = "",
          empty_open = "",
          symlink = "",
          symlink_open = "",
        },
        git = {
          unstaged = "✗",
          staged = "✓",
          unmerged = "",
          renamed = "➜",
          untracked = "★",
          deleted = "",
          ignored = "◌",
        },
      },
    },
    special_files = { "Cargo.toml", "Makefile", "README.md", "readme.md" },
  },
  disable_netrw = true,
  hijack_netrw = true,
  hijack_cursor = false,
  sync_root_with_cwd = true,
  diagnostics = {
    enable = true,
    icons = {
      hint = "",
      info = "",
      warning = "",
      error = "",
    },
  },
  update_focused_file = {
    enable = true,
    update_root = {
      enable = true,
      ignore_list = {},
    },
  },
  system_open = {
    cmd = nil,
    args = {},
  },
  filters = {
    dotfiles = false,
    custom = {},
    git_ignored = false,
  },
  git = {
    enable = true,
    timeout = 500,
  },
  view = {
    width = 30,
    --[[ height = 30, ]]
    -- hide_root_folder = false,
    side = "left",
    number = false,
    relativenumber = false,
  },
  trash = {
    cmd = "gio trash",
  },
  ui = {
    confirm = {
      trash = true,
    },
  },
  actions = {
    open_file = {
      quit_on_open = true,
      window_picker = {
        enable = true,
        chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZ1234567890",
        exclude = {
          filetype = { "notify", "packer", "qf", "diff", "fugitive", "fugitiveblame" },
          buftype = { "nofile", "terminal", "help" },
        },
      },
    },
  },

  --  unknown options as of 22.05
  --
  --  update_to_buf_dir = {
  --    enable = true,
  --    auto_open = true,
  --  },
  --  auto_resize = true,
  --  git_hl = 1,
  -- t_folder_modifier = ":t",
})
