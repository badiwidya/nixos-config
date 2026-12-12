vim.api.nvim_create_user_command("PackDel", function(opts)
	vim.pack.del(opts.fargs)
end, { nargs = "+", desc = "Delete plugins (:PackDel plugin1 plugin2)" })

vim.api.nvim_create_user_command("PackUpdate", function(opts)
  local plugins = #opts.fargs > 0 and opts.fargs or nil
  vim.pack.update(plugins)
end, { nargs = "*", desc = "Update all plugins or specific ones" })

vim.api.nvim_create_user_command("PackClean", function()
	local unused = vim.iter(vim.pack.get())
		:filter(function(p) return not p.active end)
		:map(function(p) return p.spec.name end)
		:totable()

	if #unused > 0 then
		vim.pack.del(unused)
	else
		vim.notify("No unused plugins to delete")
	end
end, { desc = "Delete all inactive plugins" })
