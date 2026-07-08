vim.opt.guicursor = ""

vim.opt.nu = true
vim.opt.relativenumber = true

vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

vim.opt.smartindent = true

vim.opt.wrap = false

vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.undodir = os.getenv("HOME") .. "/.vim/undodir"
vim.opt.undofile = true

vim.opt.hlsearch = false
vim.opt.incsearch = true

vim.opt.termguicolors = true

vim.opt.scrolloff = 8
vim.opt.signcolumn = "yes"
vim.opt.isfname:append("@-@")

vim.opt.updatetime = 50

-- Clipboard settings for universal copy-paste
vim.opt.clipboard = "unnamedplus"

if vim.fn.has("wsl") == 0 and os.getenv("WAYLAND_DISPLAY") then 
	vim.g.clipboard = { 
		name = "wl-clipboard", 
		copy = { 
			["+"] = "wl-copy", 
			["*"] = "wl-copy", 
		}, 
		paste = { 
			["+"] = "wl-paste", 
			["*"] = "wl-paste", 
		}, 
		cache_enabled = 1, 
	} 
end

-- vim.opt.colorcolumn = "80"

