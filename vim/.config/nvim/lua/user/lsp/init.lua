local hover_options = {
  border = "rounded",
  max_width = 100,
  max_height = 30,
}

vim.lsp.handlers["textDocument/hover"] = vim.lsp.with(vim.lsp.handlers.hover, hover_options)

local function hover_with_diagnostics()
  local bufnr = vim.api.nvim_get_current_buf()
  local line = vim.api.nvim_win_get_cursor(0)[1] - 1
  local diagnostics = vim.diagnostic.get(bufnr, { lnum = line })

  table.sort(diagnostics, function(a, b)
    return (a.severity or vim.diagnostic.severity.HINT) < (b.severity or vim.diagnostic.severity.HINT)
  end)

  local function open_float(contents)
    if #diagnostics > 0 then
      if #contents > 0 then
        contents[#contents + 1] = "---"
      end
      contents[#contents + 1] = "### Diagnostics"

      for _, diagnostic in ipairs(diagnostics) do
        local severity = ({
          [vim.diagnostic.severity.ERROR] = "Error",
          [vim.diagnostic.severity.WARN] = "Warning",
          [vim.diagnostic.severity.INFO] = "Info",
          [vim.diagnostic.severity.HINT] = "Hint",
        })[diagnostic.severity] or "Diagnostic"
        local source = diagnostic.source and (" · " .. diagnostic.source) or ""
        local message = diagnostic.message:gsub("\n", " ")
        contents[#contents + 1] = string.format("- **%s%s:** %s", severity, source, message)
      end
    end

    if #contents == 0 then
      vim.notify("No hover information or diagnostics available", vim.log.levels.INFO)
      return
    end

    vim.lsp.util.open_floating_preview(contents, "markdown", vim.tbl_extend("force", hover_options, {
      focus_id = "textDocument/hover",
    }))
  end

  local clients = vim.lsp.get_clients({ bufnr = bufnr, method = "textDocument/hover" })
  if #clients == 0 then
    open_float({})
    return
  end

  vim.lsp.buf_request_all(bufnr, "textDocument/hover", function(client)
    return vim.lsp.util.make_position_params(0, client.offset_encoding)
  end, function(results)
    if vim.api.nvim_get_current_buf() ~= bufnr then
      return
    end

    local contents = {}
    local result_count = 0
    for _, response in pairs(results) do
      if response.result and response.result.contents then
        result_count = result_count + 1
        if result_count > 1 then
          contents[#contents + 1] = "---"
        end
        vim.list_extend(contents, vim.lsp.util.convert_input_to_markdown_lines(response.result.contents))
      end
    end

    open_float(contents)
  end)
end

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(event)
    vim.keymap.set("n", "K", hover_with_diagnostics, {
      buffer = event.buf,
      desc = "Show hover information and diagnostics",
    })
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

vim.lsp.config("ruff", {
  cmd = function(dispatchers, config)
    local project_ruff = config.root_dir and vim.fs.joinpath(config.root_dir, ".venv", "bin", "ruff")
    local ruff = project_ruff and vim.fn.executable(project_ruff) == 1 and project_ruff or "ruff"

    return vim.lsp.rpc.start({ ruff, "server" }, dispatchers, {
      cwd = config.cmd_cwd,
      env = config.cmd_env,
      detached = config.detached,
    })
  end,
})

vim.lsp.enable({ "basedpyright", "biome", "ruff" })
