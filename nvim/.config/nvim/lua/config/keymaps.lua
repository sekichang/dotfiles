-- h/j/k/l を連続で使わないように警告
local discipline = require("util.discipline")
discipline.cowboy()

local map = vim.keymap.set

-- 削除/変更でレジスタを使わない
map({ "n" }, "x", '"_x')
map({ "n", "x" }, "c", '"_c')
map({ "n", "x" }, "C", '"_C')
map({ "n", "x" }, "D", '"_D')

-- 行頭/行末へ移動
map({ "n", "x" }, "H", "^")
map({ "n", "x" }, "L", "$")

-- ファイルの末尾へ移動
map("n", "G", "Gzz")

-- 検索結果の次/前
map("n", "n", "nzz")
map("n", "N", "Nzz")

-- 半ページスクロール
map("n", "<c-d>", "<c-d>zz")
map("n", "<c-u>", "<c-u>zz")

-- 全選択
map("n", "<C-a>", "ggVG")

-- ファイル保存
map("n", "<C-s>", "<cmd>silent w<cr><esc>")

-- マクロ記録をQに退避
map("n", "q", "<nop>")
map("n", "Q", "q", { noremap = true })

-- Insert mode cursor movement
map("i", "<C-b>", "<Left>")
map("i", "<C-f>", "<Right>")
map("i", "<C-a>", "<Home>")
map("i", "<C-e>", "<End>")

-- Bufferline: バッファーの切り替え
vim.keymap.set("n", "<Tab>", "<cmd>BufferLineCycleNext<cr>", { desc = "Next Buffer" })
vim.keymap.set("n", "<S-Tab>", "<cmd>BufferLineCyclePrev<cr>", { desc = "Previous Buffer" })
