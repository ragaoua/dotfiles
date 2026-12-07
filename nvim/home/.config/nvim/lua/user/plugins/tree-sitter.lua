return { -- Highlight, edit, and navigate code
	"nvim-treesitter/nvim-treesitter",
	commit = "cf12346a3414fa1b06af75c79faebe7f76df080a",
	lazy = false, -- this branch doesn't support lazy-loading
	build = ":TSUpdate",
	main = "nvim-treesitter.configs",
	opts = {
		highlight = {
			enable = true,
			disable = function(_, buf)
				return require("user.bigfile").is_big(buf)
			end,
		},
		auto_install = true,
		indent = {
			enable = true,
			disable = function(_, buf)
				return require("user.bigfile").is_big(buf)
			end,
		},
	},
}
