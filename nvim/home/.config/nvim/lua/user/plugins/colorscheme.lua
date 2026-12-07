return {
	"catppuccin/nvim",
	name = "catppuccin",
	lazy = false,
	priority = 1000,
	config = function()
		require("catppuccin").setup({
			flavour = "macchiato",
			show_end_of_buffer = true,
			transparent_background = true,
		})
		vim.cmd.colorscheme("catppuccin")
	end,
}
