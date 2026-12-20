local map = require("utils").map

map("i", "fj", "<Esc>", "Exit from insert mode")
map("t", "<Esc>", "<C-\\><C-n>", "Exit from terminal mode")
map("t", "fj", "<C-\\><C-n>", "Exit from terminal mode")

map("n", "<leader>w", "<cmd>w<cr>", "Write file")
map("n", "<leader>q", "<cmd>q<cr>", "Quit")

map("n", "<leader>e", "<cmd>Lexplore<cr>", "Toggle file explorer")

map("n", "Y", "y$", "Yank to end of line")
map("x", "<leader>p", "\"_dP", "Paste without changing clipboard")

map("n", "<leader>ff", ":find ", "Find file")
map("n", "<leader>fg", ":Grep ", "Find text")
map("n", "<leader>fh", ":Help ", "Find help")

map("v", "<", "<gv", "Stay on visual mode after indent left")
map("v", ">", ">gv", "Stay on visual mode after indent right")

map("n", "<C-u>", "<C-u>zz", "Center screen after scrolling up")
map("n", "<C-d>", "<C-d>zz", "Center screen after scrolling down")

map("n", "n", "nzz", "Center screen after forward search")
map("n", "N", "Nzz", "Center screen after reverse search")

map("n", "<leader>lo", vim.diagnostic.open_float, "Open diagnostic on float window")
map("n", "<leader>lf", vim.lsp.buf.format, "Format current buffer")

map("n", "<C-h>", "<C-w>h", "Change focus to left split")
map("n", "<C-j>", "<C-w>j", "Change focus to down split")
map("n", "<C-l>", "<C-w>l", "Change focus to right split")
map("n", "<C-k>", "<C-w>k", "Change focus to up split")

map("n", "<A-Left>", "<cmd>vertical resize -2<cr>", "Decrease buffer width")
map("n", "<A-Down>", "<cmd>resize -2<cr>", "Decrease buffer height")
map("n", "<A-Up>", "<cmd>resize +2<cr>", "Increase buffer height")
map("n", "<A-Right>", "<cmd>vertical resize +2<cr>", "Increase buffer width")

map("n", "<A-h>", "<C-w>H", "Move to left split")
map("n", "<A-j>", "<C-w>J", "Move to down split")
map("n", "<A-l>", "<C-w>L", "Move to right split")
map("n", "<A-k>", "<C-w>K", "Move to up split")

map("n", "<leader>cc", ":Compile ", "Compile")
map("v", "<leader>c=", ":Align =<cr>", "Align to =")
map("v", "<leader>ca", ":Align ", "Align")

map("n", "<leader>sb", "<cmd>Split<cr>", "Split buffer")
map("n", "<leader>st", "<cmd>Terminal<cr>", "Split terminal")
