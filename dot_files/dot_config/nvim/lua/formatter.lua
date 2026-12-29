local conform = require("conform")

conform.setup({
	-- format_on_save = {
	-- 	timeout_ms = 500,
	-- },
	formatters_by_ft = {
		lua = {
			"stylua",
		},
		luau = {
			"stylua",
		},
		nix = {
			"nixfmt",
		},
		python = {
			"ruff_fix",
			"ruff_format",
			"ruff_organize_imports",
		},
		go = {
			"goimports",
			"gofumpt",
		},
		javascript = {
			"prettierd"
		},
		typescript = {
			"prettierd"
		},
		markdown = {
			"prettierd"
		},
		tsx = {
			"prettierd"
		},
		jsx = {
			"prettierd"
		},
		html = {
			"prettierd"
		},
		typst = {
			"typstyle"
		},
	},
	formatters = {
		stylua = function(bufnr)
			if vim.bo[bufnr].filetype == "luau" then
				return { prepend_args = { "--syntax", "Luau" } }
			end
		end,
	},
})

vim.keymap.set("n", "<leader>cf", function()
	conform.format({ async = true })
end, { desc = "Code Format" })
