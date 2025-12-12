return {
	"folke/snacks.nvim",
	priority = 1000,
	lazy = false,
	opts = {
		bigfile = { -- Limit LSP and Treesitter on large files 
			notify = true,
			size = 10 * 1024 *1024, -- 10 MB
		}
	},
}
