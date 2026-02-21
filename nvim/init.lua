require("settings")
require("keymaps")

-- [[ Install `lazy.nvim` plugin manager ]]
--    See `:help lazy.nvim.txt` or https://github.com/folke/lazy.nvim for more info
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
	local lazyrepo = "https://github.com/folke/lazy.nvim.git"
	vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
end ---@diagnostic disable-next-line: undefined-field
vim.opt.rtp:prepend(lazypath)

--  To update plugins you can run
--    :Lazy update
--    For additional information, see `:help lazy.nvim-lazy.nvim-structuring-your-plugins`
require("lazy").setup({
	"nvim-tree/nvim-web-devicons",
	"tpope/vim-sleuth", -- Detect tabstop and shiftwidth automatically
	"tpope/vim-repeat",
	"tpope/vim-surround",
	"tpope/vim-eunuch",
	"towolf/vim-helm",
	"norcalli/nvim-colorizer.lua", -- color code highlighting

	-- NOTE: Plugins can also be configured to run Lua code when they are loaded.
	--
	-- This is often very useful to both group configuration, as well as handle
	-- lazy loading plugins that don't need to be loaded immediately at startup.
	-- For example, in the following configuration, we use:
	--  event = 'VimEnter'
	-- which loads which-key before all the UI elements are loaded. Events can be
	-- normal autocommands events (`:help autocmd-events`).
	-- Then, because we use the `config` key, the configuration only runs
	-- after the plugin has been loaded:
	--  config = function() ... end

	-- NOTE: Plugins can specify dependencies.
	-- The dependencies are proper plugin specifications as well - anything
	-- you do for a plugin at the top level, you can do for a dependency.

	require("kickstart.plugins.debug"),
	require("kickstart.plugins.indent_line"),
	require("kickstart.plugins.autopairs"),
	require("kickstart.plugins.gitsigns"), -- adds gitsigns recommend keymaps

	require("plugins.completion"),
	require("plugins.neogen"),
	require("plugins.fugitive"),
	require("plugins.genai"),
	require("plugins.gitsigns"),
	require("plugins.harpoon"),
	require("plugins.lsp"),
	require("plugins.lazydev"),
	require("plugins.lualine"),
	-- require("plugins.peek"), -- not using in favor of markview
	require("plugins.telescope"),
	require("plugins.whichkey"),
	require("plugins.coderunner"),
	require("plugins.comment"),
	require("plugins.oil"),
	require("plugins.copilot"),
	require("plugins.spectre"),

	require("kickstart.plugins.lint"),
	require("plugins.conform"),

	require("plugins.catppuccin"),
	require("plugins.todocomments"),
	require("plugins.mini"),
	require("plugins.treesitter"),

	require("plugins.markview"), -- needs to be loaded after the color scheme
}, {
	ui = {
		-- If you are using a Nerd Font: set icons to an empty table which will use the
		-- default lazy.nvim defined Nerd Font icons, otherwise define a unicode icons table
		icons = vim.g.have_nerd_font and {} or {
			cmd = "⌘",
			config = "🛠",
			event = "📅",
			ft = "📂",
			init = "⚙",
			keys = "🗝",
			plugin = "🔌",
			runtime = "💻",
			require = "🌙",
			source = "📄",
			start = "🚀",
			task = "📌",
			lazy = "💤 ",
		},
	},
})

require("colorizer").setup({
	"*", -- Highlight all files, but customize some others.
	css = { rgb_fn = true }, -- Enable parsing rgb(...) functions in css.
})

-- set different colors for focused and unfocused windows
local function define_window_highlights()
	vim.cmd([[
		highlight FocusedWindow guibg=#1e1e2e
		highlight UnfocusedWindow guibg=#24273a
  ]])
end

local function update_window_highlight()
	for _, win in ipairs(vim.api.nvim_list_wins()) do
		if vim.api.nvim_get_current_win() == win then
			vim.api.nvim_win_set_option(win, "winhighlight", "Normal:FocusedWindow")
		else
			vim.api.nvim_win_set_option(win, "winhighlight", "Normal:UnfocusedWindow")
		end
	end
end

vim.api.nvim_create_autocmd("ColorScheme", {
	callback = function()
		define_window_highlights()
		update_window_highlight()
		lineNumberColors()
	end,
})

vim.api.nvim_create_autocmd({ "WinEnter", "WinLeave", "BufWinEnter", "BufWinLeave", "VimResized" }, {
	callback = update_window_highlight,
})

define_window_highlights()
update_window_highlight()
