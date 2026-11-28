return {
	{
		"igorlfs/nvim-dap-view",
		keys = {
			{
				"<leader>dt",
				function()
					require("dap-view").toggle()
				end,
				desc = "Toggle DAP view",
			},
		},
		---@module "dap-view"
		---@type dapview.Config
		opts = {
			winbar = {
				default_section = "scopes",
				sections = { "scopes", "watches", "repl", "sessions", "breakpoints" },
				controls = {
					enabled = true,
				},
			},
			windows = {
				size = 0.20,
				terminal = {
					size = 0.4,
					position = "right",
				},
			},
			auto_toggle = true,
			help = { border = "rounded" },
			hover = { border = "rounded" },
		},
	},
}
