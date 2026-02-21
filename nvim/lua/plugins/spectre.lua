return {
	{
		"nvim-pack/nvim-spectre",
		dependencies = { "nvim-lua/plenary.nvim" },
		cmd = { "Spectre" },
		keys = {
			{
				"S",
				function()
					require("spectre").toggle()
				end,
				desc = "Toggle Spectre",
			},
		},
		opts = {},
	},
}
