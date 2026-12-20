local u = require("utils")

vim.api.nvim_create_user_command(
  "Compile",
  function(opts) u:compile(opts) end,
  {
    desc = "Execute command and show output on split terminal",
    nargs = "*",
    complete = "shellcmdline",
  })

vim.api.nvim_create_user_command(
  "Align",
  function(opts) u.align(opts) end,
  {
    desc = "Align instances of a given sign in each line to the same col value",
    range = true,
    nargs = 1,
  })

vim.api.nvim_create_user_command(
  "Split",
  function() u:split() end,
  {
    desc = "Splits buffer to best position (vertical or horizontal) automatically"
  })

vim.api.nvim_create_user_command(
  "Terminal",
  function() u:terminal() end,
  {
    desc = "Splits terminal to best position (vertical or horizontal) automatically"
  })

vim.api.nvim_create_user_command(
  "Help",
  function(opts) u:help(opts) end,
  {
    desc = "Execute command and show output on split terminal",
    nargs = 1,
    complete = "help",
  })

vim.api.nvim_create_user_command(
  "PackClean",
  function() u.pack_clean() end,
  {
    desc = "Clean unused plugins",
  })

vim.api.nvim_create_user_command(
  "Grep",
  function(opts) u.grep(opts) end,
  {
    desc = "Use grep to find a pattern on files",
    nargs = 1,
  })
