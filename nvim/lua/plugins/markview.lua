return {
	"OXY2DEV/markview.nvim",
	lazy = false,
	opts = { preview = { enable = false } },
	config = function()
		vim.api.nvim_set_keymap(
			"n",
			"<leader>v",
			"<CMD>Markview splitToggle<CR>",
			{ desc = "Toggles `splitview` for current buffer." }
		)
	end,
}
