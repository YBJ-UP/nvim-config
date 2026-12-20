require("core")
require("themes")

-- if vim.g.neovide then
-- 	vim.cmd.colorscheme("2077")
-- 	vim.o.guifont = "GoMono Nerd Font Mono:h12"
--
-- 	vim.g.neovide_opacity = 1
-- 	vim.g.neovide_normal_opacity = 1
-- 	vim.g.terminal_color_0 = "#45475a"
-- 	vim.g.terminal_color_1 = "#f38ba8"
-- 	vim.g.terminal_color_2 = "#a6e3a1"
-- 	vim.g.terminal_color_3 = "#f9e2af"
-- 	vim.g.terminal_color_4 = "#89b4fa"
-- 	vim.g.terminal_color_5 = "#f5c2e7"
-- 	vim.g.terminal_color_6 = "#94e2d5"
-- 	vim.g.terminal_color_7 = "#bac2de"
-- 	vim.g.terminal_color_8 = "#585b70"
-- 	vim.g.terminal_color_9 = "#f38ba8"
-- 	vim.g.terminal_color_10 = "#a6e3a1"
-- 	vim.g.terminal_color_11 = "#f9e2af"
-- 	vim.g.terminal_color_12 = "#89b4fa"
-- 	vim.g.terminal_color_13 = "#f5c2e7"
-- 	vim.g.terminal_color_14 = "#94e2d5"
-- 	vim.g.terminal_color_15 = "#a6adc8"
-- else
-- 	vim.cmd.colorscheme("green-light")
-- end

require("plugins.base-16")

local ok, matugen = pcall(require, 'matugen')
if ok then matugen.setup() end

require("plugins")
