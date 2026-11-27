local function harpoon()
	return require("harpoon")
end

return {
	{
		"ThePrimeagen/harpoon",
		branch = "harpoon2",
		dependencies = { "nvim-lua/plenary.nvim" },
		config = function()
			harpoon():setup()
		end,
		keys = {
			{ "<leader>a", function() harpoon():list():add() end, desc = "Harpoon: add file" },
			{
				"<leader>e",
				function()
					local h = harpoon()
					h.ui:toggle_quick_menu(h:list())
				end,
				desc = "Harpoon: toggle menu",
			},
			{ "<leader>1", function() harpoon():list():select(1) end, desc = "Harpoon: file 1" },
			{ "<leader>2", function() harpoon():list():select(2) end, desc = "Harpoon: file 2" },
			{ "<leader>3", function() harpoon():list():select(3) end, desc = "Harpoon: file 3" },
			{ "<leader>4", function() harpoon():list():select(4) end, desc = "Harpoon: file 4" },
			{ "<leader>5", function() harpoon():list():select(5) end, desc = "Harpoon: file 5" },
			{ "<leader>6", function() harpoon():list():select(6) end, desc = "Harpoon: file 6" },
			{ "<leader>7", function() harpoon():list():select(7) end, desc = "Harpoon: file 7" },
			{ "<leader>8", function() harpoon():list():select(8) end, desc = "Harpoon: file 8" },
			{ "<leader>9", function() harpoon():list():select(9) end, desc = "Harpoon: file 9" },
		},
	},
}
