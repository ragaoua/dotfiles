return { -- One-line breadcrumb of the cursor's position in the winbar
	"Bekaboo/dropbar.nvim",
	event = "BufReadPost",
	config = function(_, opts)
		-- Wrap the default `enable` check to skip large files
		local default_enable = require("dropbar.configs").opts.bar.enable
		opts.bar = {
			enable = function(buf, win, info)
				buf = vim._resolve_bufnr(buf)
				return not require("user.bigfile").is_big(buf) and default_enable(buf, win, info)
			end,
		}
		require("dropbar").setup(opts)
	end,
	keys = {
		{
			"<leader>;",
			function()
				require("dropbar.api").pick()
			end,
			desc = "Pick breadcrumb symbol",
		},
	},
}
