return {
	"sainnhe/gruvbox-material",
	lazy = false,
	priority = 1000,
	config = function()
		vim.g.gruvbox_material_enable_italic = 1
		vim.g.gruvbox_material_float_style = "blend"
		vim.cmd.colorscheme("gruvbox-material")
	end,
}
