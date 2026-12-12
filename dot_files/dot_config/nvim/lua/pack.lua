vim.pack.add({
	"https://github.com/rktjmp/lush.nvim",
	"https://github.com/zenbones-theme/zenbones.nvim",
	"https://github.com/nvim-mini/mini.nvim",
	"https://github.com/NMAC427/guess-indent.nvim",
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter", branch = "main" },
	"https://github.com/neovim/nvim-lspconfig",
	{ src = "https://github.com/saghen/blink.cmp", version = "v1.10.2" },
	"https://github.com/stevearc/conform.nvim",
	"https://github.com/folke/flash.nvim",
})

vim.g.noctalia = {
	transparent_background = true,
	italic_strings = false,
}

require("mini.icons").setup()
require("guess-indent").setup()
require("mini.ai").setup()
require("mini.surround").setup()
require("mini.diff").setup()
require("mini.notify").setup({
	lsp_progress = {
		enable = false,
	},
})
require("mini.splitjoin").setup()

local MiniPick = require("mini.pick")
local MiniExtra = require("mini.extra")

MiniPick.setup()
MiniExtra.setup()

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function()
    vim.keymap.set("n", "gri", function() MiniExtra.pickers.lsp({ scope = "implementation" }) end, { desc = "Go to implementation" })
    vim.keymap.set("n", "grr", function() MiniExtra.pickers.lsp({ scope = "references" }) end, { desc = "Go to references" })
    vim.keymap.set("n", "grt", function() MiniExtra.pickers.lsp({ scope = "type_definition" }) end, { desc = "Go to type definition" })
    vim.keymap.set("n", "gO", function() MiniExtra.pickers.lsp({ scope = "document_symbol" }) end, { desc = "Document Symbol" })
    vim.keymap.set("n", "gd", vim.lsp.buf.definition, { desc = "Go to definition" })
    vim.keymap.set("n", "gD", vim.lsp.buf.declaration, { desc = "Go to declaration" })

    vim.keymap.set("n", "<leader>od", vim.diagnostic.open_float, { desc = "Open diagnostic window" })
  end
})

vim.keymap.set("n", "<leader>sf", function() MiniPick.builtin.files() end, { desc = "Search Files" })
vim.keymap.set("n", "<leader>sg", function() MiniPick.builtin.grep_live() end, { desc = "Search Grep" })
vim.keymap.set("n", "<leader>sb", function() MiniPick.builtin.buffers() end, { desc = "Search Buffers" })
vim.keymap.set("n", "<leader>sl", function() MiniExtra.pickers.buf_lines() end, { desc = "Search Lines" })
vim.keymap.set("n", "<leader>sd", function() MiniExtra.pickers.diagnostic() end, { desc = "Search Diagnostic" })

require("mini.files").setup({
	mappings = {
		go_in = "<CR>",
		go_out = "-",
	},
})

vim.keymap.set("n", "\\", function()
	if not MiniFiles.close() then
		MiniFiles.open(vim.api.nvim_buf_get_name(0), false)
		MiniFiles.reveal_cwd()
	end
end, { desc = "Toggle Files" })

-- blink autocompletion
require("blink.cmp").setup({
	keymap = { preset = "default" },
	completion= {
		list = {
			selection = {
				preselect = false,
				auto_insert = false,
			},
		},
		menu = {
			draw = {
				components = {
					kind_icon = {
						text = function(ctx)
							local kind_icon, _, _ = require('mini.icons').get('lsp', ctx.kind)
							return kind_icon
						end,
						-- (optional) use highlights from mini.icons
						highlight = function(ctx)
							local _, hl, _ = require('mini.icons').get('lsp', ctx.kind)
							return hl
						end,
					},
					kind = {
						-- (optional) use highlights from mini.icons
						highlight = function(ctx)
							local _, hl, _ = require('mini.icons').get('lsp', ctx.kind)
							return hl
						end,
					},
				},
			},
		},
	},
	signature = { enabled = true, window = { border = "none" } },
})

-- flash.nvim
local flash = require("flash")
flash.setup({
	modes = {
		char = {
			highlight = {
				backdrop = false,
			},
		},
	},
})

vim.keymap.set({ "n", "x", "o" }, "gl", function() flash.jump() end, { desc = "Flash" })
vim.keymap.set({ "n", "x", "o" }, "gL", function() flash.treesitter() end, { desc = "Flash Treesitter" })

require("formatter")

-- treesitter
require("treesitter")

-- lsp
require("lsp")
