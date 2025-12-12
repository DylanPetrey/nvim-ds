-- PUT DEFAULT COLOR SCHEME HERE
-- local colorscheme = "koehler"
local colorscheme = "unokai"

local status_ok, _ = pcall(vim.cmd, "colorscheme " .. colorscheme)
if not status_ok then
	return
end
