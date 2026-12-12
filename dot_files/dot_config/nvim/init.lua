require("vim._core.ui2").enable({})

require("options")
require("keymaps")
require("commands")
require("pack")

local function apply_colorscheme()
	if not pcall(vim.cmd, "colorscheme noctalia") then
		vim.cmd("colorscheme habamax")
	end
end

apply_colorscheme()
vim.api.nvim_create_autocmd("Signal", {
	pattern = "SIGUSR1",
	callback = apply_colorscheme,
})
