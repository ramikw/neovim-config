-- LSP supporting plugins (signature, lazydev, file operations, language clients)

return {
	{
		"folke/lazydev.nvim",
		ft = "lua",
		opts = {
			library = {
				{ path = "${3rd}/luv/library", words = { "vim%.uv" } },
				"powershell.nvim",
				"rustaceanvim",
				"nvim-dap-view",
			},
		},
	},
	{
		"TheLeoP/powershell.nvim",
		ft = "ps1",
		---@type powershell.user_config
		opts = {
			bundle_path = require("custom-functions").mason_package("powershell-editor-services"),
		},
	},
	{
		"mrcjkb/rustaceanvim",
		version = "^9",
		ft = "rust",
		config = function()
			---@type rustaceanvim.Opts
			vim.g.rustaceanvim = {
				server = {
					default_settings = {
						["rust-analyzer"] = {
							-- Concealed link URLs still count towards wrapping and break lines in hovers
							hover = { links = { enable = false } },
						},
					},
				},
				tools = {
					float_win_config = { border = "rounded" },
				},
				dap = {
					configuration = {
						type = "rust-gdb",
						name = "rust-gdb",
						request = "launch",
					},
				},
			}
		end,
	},
	{
		"lervag/vimtex",
		ft = "tex",
		config = function()
			vim.g.vimtex_quickfix_open_on_warning = 0
			if require("custom-functions").is_windows() then
				vim.g.vimtex_view_general_viewer = "SumatraPDF"
				vim.g.vimtex_view_general_options = "-reuse-instance -forward-search @tex @line @pdf"
			else
				vim.g.vimtex_view_method = "zathura"
			end
		end,
	},
}
