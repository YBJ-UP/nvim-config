vim.opt.foldmethod = "syntax"
vim.opt.foldenable = false
vim.opt.foldlevel = 99
vim.opt.fillchars = { fold = ' ' }

local function setFoldText()
	local indent = vim.text.indent(vim.v.foldstart - 1, '')
	local foldsize = 1 + vim.v.foldend - vim.v.foldstart
	local foldSizeStr = ' ' .. foldsize .. ' lines '
	local foldLevelStr = string.rep('+', vim.v.foldlevel)
	local expansionStr = string.rep(' ', indent)
	return expansionStr .. foldLevelStr .. foldSizeStr
end

-- vim.opt.foldtext = setFoldText()
