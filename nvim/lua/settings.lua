-- ----------------------------------
-- This file contains all global settings
-- See `:help vim.opt`
--  For more options `:help option-list`
-- ----------------------------------

-- Don't show the mode, since it's already in the status line
vim.opt.showmode = false

-- disable netrw at the very start of your init.lua
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
--
---- if #vim.fn.argv() == 0 then
-- 	require("nvim-tree.api").tree.open()
-- end

-- optionally enable 24-bit colour
-- vim.opt.termguicolors = true

-- vim.cmd.highlight("MsgArea guifg=black")

-- Set window title
vim.opt.title = true

-- Set to true if you have a Nerd Font installed and selected in the terminal
vim.g.have_nerd_font = true

-- Make line numbers default
vim.opt.number = true
-- You can also add relative line numbers, to help with jumping.
--  Experiment for yourself to see if you like it!

vim.opt.relativenumber = true

-- Enable mouse mode, can be useful for resizing splits for example
vim.opt.mouse = "a"

-- Sync clipboard between OS and Neovim.
--  Remove this option if you want your OS clipboard to remain independent.
--  See `:help 'clipboard'`
vim.opt.clipboard = "unnamedplus"

-- Enable break indent
vim.opt.breakindent = true

-- Save undo history
vim.opt.undofile = true

-- Case-insensitive searching UNLESS \C or one or more capital letters in the search term
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Keep signcolumn on by default
vim.opt.signcolumn = "yes"

-- Decrease update time
vim.opt.updatetime = 250

-- Decrease mapped sequence wait time
-- Displays which-key popup sooner
vim.opt.timeoutlen = 300

-- Configure how new splits should be opened
vim.opt.splitright = true
vim.opt.splitbelow = true

-- Sets how neovim will display certain whitespace characters in the editor.
--  See `:help 'list'`
--  and `:help 'listchars'`
vim.opt.list = true
vim.opt.listchars = { tab = "  ", trail = "·", nbsp = "␣" }

-- Preview substitutions live, as you type
vim.opt.inccommand = "split"

-- Show which line your cursor is on
vim.opt.cursorline = true

-- Minimal number of screen lines to keep above and below the cursor.
vim.opt.scrolloff = 10

-- Set highlight on search
vim.opt.hlsearch = true

vim.diagnostic.config({ jump = { float = true } })

-- python3 maybe gets resolved after by another plugin for lsp and linting
vim.g.loaded_python3_provider = 0

-- setting the color for cursorline needs to be done before setting the colorscheme
vim.api.nvim_create_autocmd("ColorScheme", {
	command = [[highlight Visual guibg=#6b4687 ]],
})

local lineColor = "grey"
vim.api.nvim_set_hl(0, "LineNrAbove", { fg = lineColor })
vim.api.nvim_set_hl(0, "LineNr", { bold = true })
vim.api.nvim_set_hl(0, "LineNrBelow", { fg = lineColor })

-- [[ Basic Autocommands ]]
--  See `:help lua-guide-autocommands`
-- Highlight when yanking text
--  See `:help vim.highlight.on_yank()`
vim.api.nvim_create_autocmd("TextYankPost", {
	desc = "Highlight when yanking (copying) text",
	group = vim.api.nvim_create_augroup("kickstart-highlight-yank", { clear = true }),
	callback = function()
		vim.highlight.on_yank()
	end,
})
