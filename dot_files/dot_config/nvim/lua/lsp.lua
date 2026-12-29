vim.lsp.config("basedpyright", {
  settings = {
    basedpyright = {
      disableOrganizeImports = true,
      typeCheckingMode = "standard",
      analysis = {
        autoImportCompletions = true,
      },
    },
  },
})

-- Ruff hover capability
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("lsp_atach_disable_ruff_hover", { clear = true }),
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if not client then
      return
    end

    if client.name == "ruff" then
      client.server_capabilities.hoverProvider = false
    end
  end,
})

vim.lsp.config("qmlls", {
  cmd = { "qmlls", "-E" },
  filetypes = { "qml", "qmljs" },
})

vim.lsp.config("luau_lsp", {
  root_markers = { { "noctalia.d.luau", "plugin.toml", ".luaurc", ".git" } },
  settings = {
    ["luau-lsp"] = {
      platform = { type = "standard" },
      types = { roblox = false },
      sourcemap = { enabled = false },
    },
  },
  -- Standalone luau-lsp needs definition files on the command line.
  cmd = function(dispatchers, config)
    local cmd = { "luau-lsp", "lsp" }
    local root = config.root_dir
    local definitions = root and (root .. "/noctalia.d.luau")
    if definitions and vim.fn.filereadable(definitions) == 1 then
      table.insert(cmd, "--definitions:@noctalia=" .. definitions)
    end
    return vim.lsp.rpc.start(cmd, dispatchers, { cwd = root })
  end,
})

vim.lsp.enable({
  "qmlls",
  "luau_lsp",
  "basedpyright",
  "ruff",
  "gopls",
  "nil_ls",
  -- "vtsls",
  "clangd",
  "html",
  "cssls",
  -- "tailwindcss",
  -- "emmet_language_server",
  "ts_ls",
  -- "jsonls",
  "tinymist",
})
