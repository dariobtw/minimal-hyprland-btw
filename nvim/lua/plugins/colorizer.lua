-- Shows actual colors for hex, rgb() and hsl() values in any file.

return {
	{
		"catgoose/nvim-colorizer.lua",
		event = "BufReadPre",
		opts = {
			filetypes = { "*", "!lazy", "!mason" },
			options = {
				parsers = {
					hex = { default = true, rrggbbaa = true },
					rgb = { enable = true },
					hsl = { enable = true },
					names = { enable = false },
				},
				display = {
					mode = "background",
				},
			},
		},
	},
}
