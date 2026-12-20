-- Messages
require("vim._core.ui2").enable()

-- Colorscheme
vim.pack.add({
  {
    src = "https://github.com/catppuccin/nvim",
    name = "catppuccin",
  }
})
vim.cmd.colorscheme("catppuccin-mocha")

-- Status line
local branch = ""
local prev = 0
_G.git = function()
  local time = 5000
  local now = vim.loop.now()
  if now - prev > time then
    branch = vim.fn.system("git branch --show-current 2>/dev/null | tr -d '\n'")
    prev = now
  end

  if branch == "" then
    return ""
  end

  local path = vim.fn.expand("%")
  local diff = ""
  if path ~= "" then
    diff = vim.fn.system("git diff --numstat -- " .. path)
  end

  if diff ~= "" then
    local add, rem = diff:match("(%d+)%s+(%d+)")

    diff = ""
    if add and rem then
      if tonumber(add) > 0 then
        diff = diff .. string.format(" +%d", add)
      end
      if tonumber(rem) > 0 then
        diff = diff .. string.format(" -%d", rem)
      end
      diff = diff .. " "
    end
  end

  return "  " .. branch .. " " .. diff
end

_G.file_type = function()
  local file = vim.bo.filetype
  local icons = {
    lua = " ",
    python = " ",
    c = " ",
    gitcommit = " ",
    gitconfig = " ",
    sh = " ",
    bash = " ",
    cpp = " ",
    plaintex = " ",
    html = " ",
    css = " ",
    javascript = " ",
    json = " ",
    vim = " ",
    nix = " ",
  }

  if file == "" then
    return ""
  end
  return (icons[file] or "") .. file
end

_G.file_porcentage = function()
  local current = vim.fn.line(".")
  local last = vim.fn.line("$")

  if current == 1 then
    return "Top"
  elseif current == last then
    return "Bot"
  else
    return string.format("%2d%%", math.floor(current * 100 / last))
  end
end

_G.file_pos = function()
  local line = string.format("%3d", vim.fn.line("."))
  local col = ""
  local current_col = vim.fn.col(".")
  if current_col < 10 then
    col = current_col .. " "
  else
    col = current_col
  end
  return line .. ":" .. col
end

_G.mode = function()
  local current_mode = vim.fn.mode()
  local modes = {
    n = "NORMAL",
    i = "INSERT",
    v = "VISUAL",
    V = "V-LINE",
    ["\22"] = "V-BLOCK",
    c = "COMMAND",
    s = "SELECT",
    S = "S-LINE",
    ["\19"] = "S-BLOCK",
    r = "REPLACE",
    R = "REPLACE",
    ["!"] = "SHELL",
    t = "TERMINAL",
  }

  return modes[current_mode] or mode
end

vim.api.nvim_create_autocmd({ "WinEnter", "BufEnter" }, {
  callback = function()
    vim.opt_local.statusline = table.concat({
      " ",
      "%{v:lua.mode()}",
      " ",
      "%{v:lua.git()}",
      " %f %m",
      "%=",
      "%{v:lua.file_type()}",
      "  ",
      "%{v:lua.file_porcentage()}",
      "  ",
      "%{v:lua.file_pos()}",
      " "
    })
  end,
})

vim.api.nvim_create_autocmd({ "WinLeave", "BufLeave" }, {
  callback = function()
    vim.opt_local.statusline = " %f %m %= %l:%c "
  end,
})
