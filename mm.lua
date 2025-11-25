local M = {}

function M.toggle_checkbox()
  local line = vim.api.nvim_get_current_line()

  -- cycle states regardless of exact glyph used
  if line:match("%[[%s]%]") then
    -- unchecked -> checked
    line = line:gsub("%[[^%]]%]", "[x]", 1)

  elseif line:match("%[x%]") then
    -- checked -> pending
    line = line:gsub("%[[^%]]%]", "[-]", 1)

  else
    -- pending or anything else -> unchecked
    line = line:gsub("%[[^%]]%]", "[ ]", 1)
  end

  vim.api.nvim_set_current_line(line)
end

-- New pending function
function M.set_pending()
  local line = vim.api.nvim_get_current_line()
  line = line:gsub("%[.%]", "[-]")  -- replaces any checkbox: [ ], [x], [?], etc.
  vim.api.nvim_set_current_line(line)
end

return M
