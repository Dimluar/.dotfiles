local M = {}

---Adds a new keymap
---@param modes string|string[] Mode "short-name", or a list thereof
---@param lhs string Left-hand side of the mapping
---@param rhs string|function Right-hand side of the mapping, can be a Lua function
---@param desc string Descriptions of what the keymaps does
M.map = function(modes, lhs, rhs, desc)
  vim.keymap.set(modes, lhs, rhs, { desc = desc })
end

---Selects the split most suited for the aspect ratio of the buffer
---@return string mode Returns "vertical" if the viewport is in landscape and "horizontal" otherwise
M.get_viewport_mode = function()
  local width = vim.fn.winwidth(0)
  local height = 2 * vim.fn.winheight(0)
  local mode = ""
  if width > height then
    mode = "vertical"
  else
    mode = "horizontal"
  end

  return mode
end

---Runs the given command on a split terminal
---@param self table
---@param opts table
M.compile = function(self, opts)
  local mode = self.get_viewport_mode()
  vim.cmd(mode .. " term " .. opts.args)
  vim.cmd("startinsert")
end

---Aligns selected lines in columns separated by a given character
---@param opts table
M.align = function(opts)
  if opts.range > 0 then
    local range = opts.line1 .. "," .. opts.line2
    local sign = opts.args
    local command = " !column -t -s" .. sign .. " -o" .. sign
    vim.cmd(range .. command)
  end
end

---Splits the current buffer following it's viewport mode
---@param self table
M.split = function(self)
  local mode = self.get_viewport_mode()
  if mode == "vertical" then
    vim.cmd("vsplit")
  else
    vim.cmd("split")
  end
end

---Opens a split terminal following it's viewport mode
---@param self table
M.terminal = function(self)
  local mode = self.get_viewport_mode()
  vim.cmd(mode .. " term")
  vim.cmd("startinsert")
end

---Opens help with split following it's viewport mode
---@param self table
---@param opts table
M.help = function(self, opts)
  local mode = self.get_viewport_mode()
  vim.cmd(mode .. " help " .. opts.args)
end

---Installs a plugin from github
---@param src string Link to github repository omitting "https://github.com/"
---@param name? string Name for the plugin assign by the user
M.pack_add = function(src, name)
  name = name or ""

  if name ~= "" then
    vim.pack.add({
      {
        src = "https://github.com/" .. src,
        name = name,
      }
    })
  else
    vim.pack.add({ { src = "https://github.com/" .. src } })
  end
end

---Uninstalls all unused plugins
M.pack_clean = function()
  local inactive_plugins = vim.iter(vim.pack.get())
      :filter(function(x) return not x.active end)
      :map(function(x) return x.spec.name end)
      :totable()

  vim.pack.del(inactive_plugins)
end

---Opens quickfix menu after grep
---@param opts any
M.grep = function(opts)
  vim.cmd("silent grep! " .. opts.args)
  vim.cmd("copen")
end

return M
