-- Detect large files (or minified ones, with very long lines) so expensive features
-- (treesitter highlighting/indent/folds, treesitter-context, dropbar) can skip them.
local M = {}

M.max_size = 1.5 * 1024 * 1024 -- bytes
M.max_avg_line_length = 1000 -- bytes per line, catches minified files

--- @param buf? integer
--- @return boolean
function M.is_big(buf)
	buf = (buf == nil or buf == 0) and vim.api.nvim_get_current_buf() or buf
	if vim.b[buf].bigfile ~= nil then
		return vim.b[buf].bigfile
	end
	local size = vim.fn.getfsize(vim.api.nvim_buf_get_name(buf))
	local big = size > M.max_size or size / math.max(vim.api.nvim_buf_line_count(buf), 1) > M.max_avg_line_length
	vim.b[buf].bigfile = big
	return big
end

return M
