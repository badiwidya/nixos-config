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

vim.lsp.enable({
  "qmlls",
  "basedpyright",
  "ruff",
  "gopls",
  "nil_ls",
  -- "vtsls",
  -- "clangd",
  "html",
  "cssls",
  -- "tailwindcss",
  -- "emmet_language_server",
  "ts_ls",
  -- "jsonls",
  "tinymist",
})
