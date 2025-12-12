local work = {
	{
			"  _____           _",
			" / ____|         | |",
			"| (___  _   _ ___| |_ ___ _ __ _____      ____ _ _ __ ___",
			" \\___ \\| | | / __| __/ _ \\ '_ ` _ \\ \\ /\\ / / _` | '__/ _ \\",
			" ____) | |_| \\__ \\ ||  __/ | | | | \\ V  V / (_| | | |  __/",
			"|_____/ \\__, |___/\\__\\___|_| |_| |_|\\_/\\_/ \\__,_|_|  \\___|",
			"        __/ |",
			"       |___/",
	}
}


return {
	"goolord/alpha-nvim",
	config = function()
		local status_ok, alpha = pcall(require, "alpha")
		if not status_ok then
			return
		end
		
		local dashboard = require("alpha.themes.dashboard")

		local isWork = false
		local options = work
		if isWork == true then options = work end

		-- pick random option
		math.randomseed(os.time())
		dashboard.section.header.val = options[math.random(#options)]

		dashboard.section.buttons.val = {
			dashboard.button("c", "  Configuration", ":e $MYVIMRC <CR>"),
			dashboard.button("q", "  Quit Neovim", ":qa<CR>"),
		}

		local function footer()
			-- NOTE: requires the fortune-mod package to work
			-- local handle = io.popen("fortune")
			-- local fortune = handle:read("*a")
			-- handle:close()
			-- return fortune
			return ""
		end

		dashboard.section.footer.val = footer()

		dashboard.section.footer.opts.hl = "Type"
		dashboard.section.header.opts.hl = "Include"
		dashboard.section.buttons.opts.hl = "Keyword"

		dashboard.opts.opts.noautocmd = true
		-- vim.cmd([[autocmd User AlphaReady echo 'ready']])
		alpha.setup(dashboard.opts)
	end,
}
