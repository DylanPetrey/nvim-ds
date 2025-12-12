-- Set to true if you want format on save
local do_autoformat = false

-- Create autoformat toggle
vim.api.nvim_create_user_command("AutoformatToggle", function()
	do_autoformat = not do_autoformat
	if do_autoformat then
		print("Autoformat enabled")
	else
		print("Autoformat disabled")
	end
end, { nargs = 0 })

require("conform").setup({
	ensure_installed = { "stylua", "rubyfmt" },
	formatters_by_ft = {
		lua = { "stylua" },
		ruby = { "rubyfmt" },
	},
	format_on_save = function(bufnr)
		if not do_autoformat then
			return
		end
		-- These options will be passed to conform.format()
		local ignore_filetypes = { "java" }
		if vim.tbl_contains(ignore_filetypes, vim.bo[bufnr].filetype) then
			return
		end
		return {
			timeout_ms = 500,
			lsp_fallback = true,
		}
	end,
})
