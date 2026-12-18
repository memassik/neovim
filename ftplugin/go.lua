require("nvim-treesitter").install({
	"go",
})

pcall(vim.treesitter.start)

vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
