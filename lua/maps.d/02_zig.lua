vim.keymap.set("n", "<leader>zb", ":w<CR>" .. ":!zig build<CR>", { silent = true, desc = "zig build" })
vim.keymap.set("n", "<leader>zr", ":w<CR>" .. ":!zig run %<CR>", { silent = true, desc = "zig run" })
