vim.pack.add({
  {
    src = "https://github.com/neovim/nvim-lspconfig",
    name = "lspconfig",
  },
  {
    src = "https://github.com/nvim-treesitter/nvim-treesitter",
    name = "treesitter",
  },
})

vim.lsp.config("lua_ls", {
  settings = {
    Lua = {
      diagnostics = {
        globals = { "vim" }
      }
    }
  }
})

vim.api.nvim_create_autocmd('LspAttach', {
  desc = "Adds lsp provided completion to neovim completion",
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if client and client:supports_method('textDocument/completion') then
      vim.lsp.completion.enable(true, args.data.client_id, args.buf, {
        autotrigger = true,
      })
    end
  end,
})

vim.diagnostic.config({
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = "",
      [vim.diagnostic.severity.WARN]  = "",
      [vim.diagnostic.severity.INFO]  = "",
      [vim.diagnostic.severity.HINT]  = "",
    },
  },
})

local treesitter = require("nvim-treesitter")
treesitter.setup()

vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"

vim.lsp.enable({
  "lua_ls",
  "clangd",
  "pyright",
  "ruff",
})

local file_types = {
  "lua",
  "c",
  "python",
}

treesitter.install(file_types)

vim.api.nvim_create_autocmd("FileType", {
  pattern = file_types,
  callback = function(args) vim.treesitter.start(args.buf) end,
})
