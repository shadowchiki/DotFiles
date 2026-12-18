vim.g.mapleader = " "

local map = vim.keymap.set

map("n", "<Esc>", "<cmd>nohlsearch<CR>")
map("n", "<leader>q", "<cmd>quit<CR>")

map("x", "<", "<gv")
map("x", ">", ">gv")

map("n", "<A-j>", "<cmd>execute 'move .+' . v:count1<cr>==", { desc = "Move Down" })
map("n", "<A-k>", "<cmd>execute 'move .-' . (v:count1 + 1)<cr>==", { desc = "Move Up" })
map("v", "<A-j>", ":<C-u>execute \"'<,'>move '>+\" . v:count1<cr>gv=gv", { desc = "Move Down" })
map("v", "<A-k>", ":<C-u>execute \"'<,'>move '<-\" . (v:count1 + 1)<cr>gv=gv", { desc = "Move Up" })

map("n", "<S-h>", "<cmd>bprevious<cr>", { desc = "Prev Buffer" })
map("n", "<S-l>", "<cmd>bnext<cr>", { desc = "Next Buffer" })
map("n", "[b", "<cmd>bprevious<cr>", { desc = "Prev Buffer" })
map("n", "]b", "<cmd>bnext<cr>", { desc = "Next Buffer" })

map("n", "<C-s>", "<cmd>w<CR>", { desc = "Save Buffer"})

map("n", "<leader>qq", "<cmd>quit<CR>", { desc = "Quit"})

map("n", "[d", function()
        vim.diagnostic.jump({ count = -1})
    end ,
    { desc = "Previous Diagnostic" })
map("n", "]d", function()
        vim.diagnostic.jump({ count = 1})
    end,
    { desc = "Next Diagnostic" })



