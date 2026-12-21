vim.opt.foldmethod = 'indent'
vim.opt.foldenable = false
vim.opt.foldlevel = 99
vim.opt.fillchars = { fold = ' ' }

function _G.setFoldText()
	local fmt = vim.fn.getline(vim.v.foldstart) .. ' ... ' .. vim.fn.getline(vim.v.foldend):gsub("^%s*", "")
	return string.rep(' ', vim.o.columns - string.len(fmt) - 8) .. fmt
	-- why tf is it off by 6 spaces this sum bs, extra 2 for minor padding
end

-- function _G.getPotionFold()
-- 	local l = vim.v.lnum
-- 	local function indentLevel(lnum)
-- 		return vim.fn.indent(lnum)
-- 	end
--
-- 	local function nextNonBlankLine(lnum)
-- 		local numlines = vim.fn.line('$')
-- 		local current  = lnum + 1
-- 		while current <= numlines do
-- 			if string.match(vim.fn.getline(current), '\v\\S') then
-- 				return current
-- 			end
-- 			current = current + 1
-- 		end
-- 		return -2
-- 	end
--
-- 	local c = vim.fn.getline(l)
--
-- 	if string.match(c, '\v^\\s*$') then
-- 		return '-1'
-- 	end
--
-- 	local this_indent = indentLevel(l)
-- 	local next_indent = indentLevel(nextNonBlankLine(l))
--
-- 	if this_indent == next_indent then
-- 		return tostring(this_indent)
-- 	elseif next_indent < this_indent then
-- 		return tostring(this_indent)
-- 	elseif next_indent > this_indent then
-- 		return '>' .. next_indent
-- 	end
-- end

vim.opt.foldtext = "v:lua.setFoldText()"
-- vim.opt.foldexpr = 'v:lua.getPotionFold()'
