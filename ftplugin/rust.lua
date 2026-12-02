require("nvim-treesitter").install({
	"rust",
})

pcall(vim.treesitter.start)

require("conform").formatters_by_ft.rust = { "rustfmt" }
