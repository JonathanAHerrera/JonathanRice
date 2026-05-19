require('nvim-treesitter').install{ 'javascript', 'lua', 'python', 'zig' }

function monkeyMan()
	vim.api.nvim_create_autocmd('FileType', {
		pattern = { 'javascript', 'lua', 'python', 'zig' },
		callback = function() vim.treesitter.start() end,
	})
	vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
end

monkeyMan()
