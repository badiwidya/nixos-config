local treesitter = require("nvim-treesitter")

local ensure_installed = {
  "python", "go", "javascript", "html",
  "json", "make", "typescript", "tsx",
  "yaml", "jsdoc", "bash", "zsh", "lua", "luau",
  "xml", "typst", "c", "cpp", "just",
}

treesitter.install(ensure_installed)

vim.api.nvim_create_autocmd("FileType", {
  pattern = "*",
  callback = function(args)
    local buf = args.buf
    local ft = vim.bo[buf].filetype

    local lang = vim.treesitter.language.get_lang(ft)
    if not lang then
      return
    end

    local ok_add = pcall(vim.treesitter.language.add, lang)
    if not ok_add then
      return
    end

    pcall(vim.treesitter.start, buf, lang)

    vim.wo.foldmethod = "expr"
    vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"
    vim.wo.foldlevel = 99
  end,
})
