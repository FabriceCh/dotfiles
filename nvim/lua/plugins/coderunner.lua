return {
	{
		"CRAG666/code_runner.nvim",
		config = function()
			require("code_runner").setup({
				filetype = {
					python = "python -u",
				},
				options = {
					mode = "float",
				},
			})
		end,
	},
}
