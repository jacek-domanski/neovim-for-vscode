-- Leader
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Plugins
vim.opt.runtimepath:append("~/.config/nvim/pack/plugins/start/mini.surround")

require("mini.surround").setup({
  mappings = {
    add = "ma",
    delete = "md",
    find = "mf",
    find_left = "mF",
    highlight = "mh",
    replace = "mr",
    update_n_lines = "mn",
  },
})

-- =========================
-- Register-safe delete model
-- =========================

-- delete (no yank)
vim.keymap.set({ "n", "x" }, "d", '"_d')

-- cut (normal delete behavior, uses registers)
vim.keymap.set({ "n", "x" }, "<leader>d", "d")

-- x behaves like delete (no yank)
vim.keymap.set({ "n", "x" }, "x", '"_x')

-- X (backspace-style delete) also no yank
vim.keymap.set({ "n", "x" }, "X", '"_X')

-- c (change) without yanking
vim.keymap.set({ "n", "x" }, "c", '"_c')

-- C (change to end of line) without yanking
vim.keymap.set({ "n", "x" }, "C", '"_C')

-- Visual paste fix: don't overwrite clipboard when pasting over selection
vim.keymap.set("x", "p", '"_dP')
