return {
	"stevearc/overseer.nvim",
	---@type overseer.SetupOpts
	opts = {
		dap = false,
		form = { border = "rounded" },
		task_win = { border = "rounded" },
		task_list = {
			keymaps = {
				-- Defaults shadow the global <C-j>/<C-k> window navigation, trapping you in the task list
				["<C-k>"] = false,
				["<C-j>"] = false,
			},
		},
	},
	config = function(_, opts)
		require("overseer").setup(opts)
		-- The g? help popup has no border option; apply winborder just while it opens
		local keymap_util = require("overseer.keymap_util")
		local show_help = keymap_util.show_help
		keymap_util.show_help = function(...)
			local prev = vim.o.winborder
			vim.o.winborder = "rounded"
			local ok, err = pcall(show_help, ...)
			vim.o.winborder = prev
			if not ok then
				error(err)
			end
		end
	end,
	keys = {
		{
			"<leader>ot",
			function()
				require("overseer").toggle()
			end,
			desc = "Toggle Overseer",
		},
		{
			"<leader>or",
			function()
				require("overseer").run_task({})
			end,
			desc = "Run Overseer Task",
		},
	},
}
