vim.g.mapleader = " "

local keymap = vim.keymap -- for conciseness

keymap.set("i", "jk", "<ESC>", { desc = "Exit insert mode with jk" })

keymap.set("n", "<leader>nh", ":nohl<CR>", { desc = "Clear search highlights" })

-- document jumps
keymap.set("n", "gg", "ggzz", { desc = "Top of file + center" })
keymap.set("n", "G", "Gzz", { desc = "Bottom of file + center" })

-- search navigation (kept centered for jump visibility)
keymap.set("n", "n", "nzzzv", { desc = "Next search result and center" })
keymap.set("n", "N", "Nzzzv", { desc = "Previous search result and center" })
keymap.set("n", "*", "*zzzv", { desc = "Search word forward and center" })
keymap.set("n", "#", "#zzzv", { desc = "Search word backward and center" })
keymap.set("n", "g*", "g*zzzv", { desc = "Partial word forward + center" })
keymap.set("n", "g#", "g#zzzv", { desc = "Partial word backward + center" })

-- increment/decrement numbers
keymap.set("n", "<leader>+", "<C-a>", { desc = "Increment number" })
keymap.set("n", "<leader>-", "<C-x>", { desc = "Decrement number" })

-- window management (mirrors Rex: <leader>sv = ⌘L›v, <leader>sh = ⌘L›s, <leader>sx = ⌘L›q)
keymap.set("n", "<leader>sv", "<C-w>v", { desc = "Split window vertically" })
keymap.set("n", "<leader>sh", "<C-w>s", { desc = "Split window horizontally" })
keymap.set("n", "<leader>se", "<C-w>=", { desc = "Make splits equal size" })
keymap.set("n", "<leader>sx", "<cmd>close<CR>", { desc = "Close current split" })

-- buffer management (tabs strictly belong to Rex multiplexer)
keymap.set("n", "[b", "<cmd>bprevious<CR>", { desc = "Previous buffer" })
keymap.set("n", "]b", "<cmd>bnext<CR>", { desc = "Next buffer" })
keymap.set("n", "<leader>bd", "<cmd>bdelete<CR>", { desc = "Delete buffer" })
keymap.set("n", "<leader>fb", "<cmd>Telescope buffers<CR>", { desc = "Find buffers" })

-- black hole register operations
keymap.set({ "n", "v" }, "x", '"_x', { desc = "Delete character without affecting clipboard" })
keymap.set({ "n", "v" }, "d", '"_d', { desc = "Delete text without affecting clipboard" })
keymap.set({ "n", "v" }, "c", '"_c', { desc = "Change text without affecting clipboard" })
