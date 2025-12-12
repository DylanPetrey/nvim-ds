local status_ok, which_key = pcall(require, "which-key")
if not status_ok then
	return
end

local conform_ok, conform = pcall(require, "conform")
if not conform_ok then
	return
end

local setup = {
	preset = "modern",
	notify = false,
}

local opts = {
	mode = "n", -- NORMAL mode
	prefix = "<leader>",
	buffer = nil, -- Global mappings. Specify a buffer number for buffer local mappings
	silent = true, -- use `silent` when creating keymaps
	noremap = true, -- use `noremap` when creating keymaps
	nowait = true, -- use `nowait` when creating keymaps
}

local mappings = {
	["x"] = { "<cmd>bw<CR>", "Close Buffer" },
	["p"] = { "<cmd>b#<cr>", "Previous Buffer" },

	-- ["a"] = { "<cmd>Alpha<cr>", "Alpha" },
	["e"] = { "<cmd>Neotree toggle<cr>", "Explorer" },
	["w"] = { "<cmd>w!<CR>", "Save" },
	["n"] = { "<cmd>nohlsearch<CR>", "No Highlight" },

	l = {
		name = "LSP",
		-- a = { "<cmd>lua vim.lsp.buf.code_action()<cr>", "Code Action" },
		-- d = {
		-- 	"<cmd>Telescope diagnostics bufnr=0<cr>",
		-- 	"Document Diagnostics",
		-- },
		-- w = {
		-- 	"<cmd>Telescope diagnostics<cr>",
		-- 	"Workspace Diagnostics",
		-- },
		f = {
			function()
				conform.format({ async = true, lsp_fallback = true })
			end,
			"Format",
		},
		i = { "<cmd>LspInfo<cr>", "Info" },
		j = {
			"<cmd>lua vim.lsp.diagnostic.goto_next()<CR>",
			"Next Diagnostic",
		},
		k = {
			"<cmd>lua vim.lsp.diagnostic.goto_prev()<cr>",
			"Prev Diagnostic",
		},
		-- l = { "<cmd>lua vim.lsp.codelens.run()<cr>", "CodeLens Action" },
		q = { "<cmd>lua vim.diagnostic.setloclist()<cr>", "Quickfix" },
		r = { "<cmd>lua vim.lsp.buf.rename()<cr>", "Rename" },
		s = { "<cmd>Telescope lsp_document_symbols<cr>", "Document Symbols" },
		S = {
			"<cmd>Telescope lsp_dynamic_workspace_symbols<cr>",
			"Workspace Symbols",
		},
	},
	s = {
		name = "Search",
		c = { "<cmd>Telescope colorscheme<cr>", "Colorscheme" },
		h = { "<cmd>Telescope help_tags<cr>", "Find Help" },
		g = { "<cmd>Telescope live_grep theme=ivy<cr>", "Find Text" },
		-- M = { "<cmd>Telescope man_pages<cr>", "Man Pages" },
		r = { "<cmd>Telescope oldfiles<cr>", "Open Recent File" },
		R = { "<cmd>Telescope registers<cr>", "Registers" },
		k = { "<cmd>Telescope keymaps<cr>", "Keymaps" },
		C = { "<cmd>Telescope commands<cr>", "Commands" },
	},

	b = {
		name = "Buffer",
		t = {
			"<cmd>lua require('telescope.builtin').buffers(require('telescope.themes').get_dropdown{previewer = false})<cr>",
			"Telescope",
		},
		c = { "<cmd>Bdelete!<CR>", "Close Buffer" },
	},

	-- Edit this if you would like to jump to specific files
	-- ILF could be good
	-- xptrds.ini?
	-- k = {
	-- 	name = "Kwik files!!!",
	-- 	e = { "<cmd>e .env<cr>", "Open env file" },
	-- 	i = { "<cmd>e .gitignore<cr>", "Open gitignore" },
	-- 	p = { "<cmd>e package.json<cr>", "Open package.json" },
	-- 	r = { "<cmd>e README.md<cr>", "Open README.md" },
	-- 	d = { "<cmd>e .dockerignore<cr>", "Open dockerignore" },
	-- },
}

which_key.setup(setup)
which_key.register(mappings, opts)
