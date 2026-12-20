vim.api.nvim_create_autocmd("ColorScheme", {
  desc = "Turn on transparency after changing colorscheme",
  callback = function()
    local groups = {
      "Normal",
      "NormalNC",
      "NormalFloat",
      "FloatBorder",
      "Pmenu",
      "PmenuBorder",
      "PmenuKind",
      "StatusLine",
    }
    for _, group in ipairs(groups) do
      vim.api.nvim_set_hl(0, group, { bg = "NONE", ctermbg = "NONE" })
    end
  end
})

vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Highlight text while yanking",
  callback = function()
    vim.hl.on_yank()
  end
})

vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI", "BufEnter" }, {
  desc = "User scrolloff even on end of file",
  group = vim.api.nvim_create_augroup("ScrollOffEOF", {}),
  callback = function()
    local win_h = vim.api.nvim_win_get_height(0)
    local off = math.min(vim.o.scrolloff, math.floor(win_h / 2))
    local dist = vim.fn.line("$") - vim.fn.line(".")
    local rem = vim.fn.line("w$") - vim.fn.line("w0") + 1
    if dist < off and win_h - rem + dist < off then
      local view = vim.fn.winsaveview()
      view.topline = view.topline + off - (win_h - rem + dist)
      vim.fn.winrestview(view)
    end
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  desc = "Open quickfix menu after selecting file",
  pattern = "qf",
  callback = function()
    vim.keymap.set("n", "<cr>", "<cr><cmd>:cclose<cr>", { buffer = true, silent = true })
  end
})
