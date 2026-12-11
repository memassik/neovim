require("nvim-treesitter").install({
	"cpp",
})

pcall(vim.treesitter.start)

require("conform").formatters_by_ft.cpp = {
	"clang-format",
}

vim.bo.formatexpr = "v:lua.require'conform'.formatexpr()"
vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"

vim.lsp.config["clangd"] = {
	cmd = {
		"clangd",
		"--background-index",
		"-j=8",
		"--clang-tidy",
		"--cross-file-rename",
		"--header-insertion=never",
		"--completion-style=detailed",
		"--function-arg-placeholders",
		"--fallback-style=gnu",
	},
}
