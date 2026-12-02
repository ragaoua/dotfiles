return { -- One-line breadcrumb of the cursor's position in the winbar
	"Bekaboo/dropbar.nvim",
	event = "BufReadPost",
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
