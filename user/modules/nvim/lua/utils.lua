local M = {}

---Adds a new keymap
---@param modes string|string[] Mode "short-name", or a list thereof
---@param lhs string Left-hand side of the mapping
---@param rhs string|function Right-hand side of the mapping, can be a Lua function
---@param desc string Descriptions of what the keymaps does
M.map = function(modes, lhs, rhs, desc)
  vim.keymap.set(modes, lhs, rhs, { desc = desc })
end

return M
