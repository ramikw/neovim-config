return {
	"esmuellert/codediff.nvim",
	cmd = "CodeDiff",
	keys = {
		{
			"<leader>g",
			function()
				vim.cmd.CodeDiff()
			end,
			desc = "Toggle Diff View",
		},
		{
			"<leader>G",
			function()
				vim.cmd("CodeDiff history")
			end,
			desc = "Diff History",
		},
	},
	opts = {
		diff = {
			layout = "side-by-side",
			ignore_trim_whitespace = true,
			compute_moves = true,
		},
		explorer = {
			width = 45,
			view_mode = "tree",
			focus_on_select = true,
		},
		history = {
			view_mode = "tree",
		},
	},
}
