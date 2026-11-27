local config = require("config")

return {
	{
		"dariobtw/vipriz.nvim",
		priority = 1000,
		lazy = false,
		opts = {
			transparent = config.transparent,
			terminal_colors = true,
		},
		config = function(_, opts)
			require("vipriz").setup(opts)
			vim.cmd.colorscheme("vipriz")
		end,
	},
}
