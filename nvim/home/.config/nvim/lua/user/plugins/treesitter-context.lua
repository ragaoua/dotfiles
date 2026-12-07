return { -- Pin the enclosing function/class/block at the top of the window
	"nvim-treesitter/nvim-treesitter-context",
	dependencies = { "nvim-treesitter/nvim-treesitter" },
	event = "BufReadPost",
	opts = {
		max_lines = 0,
		trim_scope = "outer",
		mode = "topline",
		on_attach = function(buf)
			return not require("user.bigfile").is_big(buf)
		end,
	},
	keys = {
		{
			"grx",
			function()
				require("treesitter-context").go_to_context(vim.v.count1)
			end,
			desc = "Jump to context",
		},
	},
}
