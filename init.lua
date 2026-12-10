require("core")
require("themes")
require("plugins")

if vim.g.neovide then
	vim.cmd.colorscheme("2077")
	vim.o.guifont = "GoMono Nerd Font Mono:h12"

	vim.g.neovide_opacity = 1
	vim.g.neovide_normal_opacity = 1
else
	vim.cmd.colorscheme("green-light")
end
