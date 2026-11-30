return {
	"iamcco/markdown-preview.nvim",
	cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
	ft = { "markdown" },
	build = ":call mkdp#util#install()",
	init = function()
		-- Catppuccin Macchiato styling, matching the nvim colorscheme
		local dir = vim.fn.stdpath("config") .. "/markdown-preview"
		vim.g.mkdp_theme = "dark"
		vim.g.mkdp_markdown_css = dir .. "/markdown.css"
		vim.g.mkdp_highlight_css = dir .. "/highlight.css"
	end,
	config = function()
		vim.api.nvim_create_autocmd("FileType", {
			pattern = "markdown",
			callback = function(args)
				vim.keymap.set("n", "<leader>p", ":MarkdownPreview<CR>", { buffer = args.buf })
			end,
		})
	end,
}
