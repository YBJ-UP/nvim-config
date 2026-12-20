 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#f3d8e4',
    base01 = '#eec8d9',
    base02 = '#e9b8ce',
    base03 = '#907983',
    base04 = '#51484c',
    base05 = '#1b1819',
    base06 = '#1b1819',
    base07 = '#1b1819',
    base08 = '#cd5d8d',
    base09 = '#88602a',
    base0A = '#a33229',
    base0B = '#c32267',
    base0C = '#7e541b',
    base0D = '#821745',
    base0E = '#7e221b',
    base0F = '#ad291f',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- telescope.nvim
  hi('TelescopeNormal',         { fg = '#1b1819',          bg = '#f3d8e4' })
  hi('TelescopeBorder',         { fg = '#907983',             bg = '#f3d8e4' })
  hi('TelescopePromptNormal',   { fg = '#1b1819',          bg = '#f3d8e4' })
  hi('TelescopePromptBorder',   { fg = '#907983',             bg = '#f3d8e4' })
  hi('TelescopePromptPrefix',   { fg = '#c32267',             bg = '#f3d8e4' })
  hi('TelescopePromptCounter',  { fg = '#51484c',  bg = '#f3d8e4' })
  hi('TelescopePromptTitle',    { fg = '#f3d8e4',             bg = '#c32267' })
  hi('TelescopePreviewTitle',   { fg = '#f3d8e4',             bg = '#a33229' })
  hi('TelescopeResultsTitle',   { fg = '#f3d8e4',             bg = '#88602a' })
  hi('TelescopeSelection',      { fg = '#1b1819',          bg = '#e9b8ce' })
  hi('TelescopeSelectionCaret', { fg = '#c32267',             bg = '#e9b8ce' })
  hi('TelescopeMatching',       { fg = '#c32267',             bold = true })

  -- mini.pick
  hi('MiniPickNormal',         { fg = '#1b1819',          bg = '#f3d8e4' })
  hi('MiniPickBorder',         { fg = '#907983',             bg = '#f3d8e4' })
  hi('MiniPickPrompt',   { fg = '#1b1819',          bg = '#f3d8e4' })
  hi('MiniPickPromptPrefix',   { fg = '#c32267',             bg = '#f3d8e4' })
  hi('MiniPickBorderText',    { fg = '#f3d8e4',             bg = '#c32267' })
  hi('MiniPickMatchCurrent',      { fg = '#1b1819',          bg = '#e9b8ce' })
  hi('MiniPickPromptCaret', { fg = '#c32267',             bg = '#e9b8ce' })
  hi('MiniPickMatchRanges',       { fg = '#c32267',             bold = true })
end

-- Register a signal handler for SIGUSR1 (matugen updates).
-- The handler re-requires this module, which re-runs the code below, so the
-- previous handle is stopped first; otherwise handlers double on every signal.
if _G.__matugen_signal then
  _G.__matugen_signal:stop()
  _G.__matugen_signal:close()
end

local signal = vim.uv.new_signal()
_G.__matugen_signal = signal
signal:start(
  'sigusr1',
  vim.schedule_wrap(function()
    package.loaded['matugen'] = nil
    require('matugen').setup()
  end)
)

return M
