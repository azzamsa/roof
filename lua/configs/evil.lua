-- Editing
vim.cmd.packadd("nvim.undotree") -- :Undotree (à la vundo)
vim.cmd.packadd("matchit") -- à la evil-matchit

-- à la evil-avy
require("mini.jump2d").setup({ mappings = { start_jumping = "" } })

-- à la evil-surround: ys / cs / ds, visual S
require("mini.surround").setup({
    mappings = {
        add = "ys",
        delete = "ds",
        replace = "cs",
        find = "",
        find_left = "",
        highlight = "",
        update_n_lines = "",
        suffix_last = "",
        suffix_next = "",
    },
    search_method = "cover_or_next",
})
vim.keymap.del("x", "ys")
vim.keymap.set("x", "S", [[:<C-u>lua MiniSurround.add('visual')<CR>]], { silent = true, desc = "Surround region" })
vim.keymap.set("n", "yss", "ys_", { remap = true, desc = "Surround line" })
