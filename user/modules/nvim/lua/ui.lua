vim.pack.add({
  {
    src = "https://github.com/catppuccin/nvim",
    name = "catppuccin",
  }
})
vim.cmd.colorscheme("catppuccin-mocha")

vim.pack.add({
  {
    src = "https://github.com/nvim-tree/nvim-web-devicons",
    name = "devicons",
  },
  {
    src = "https://github.com/nvim-lualine/lualine.nvim",
    name = "lualine",
  }
})
require("lualine").setup()
