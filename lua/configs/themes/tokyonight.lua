-- Look and feel (Tokyo Night, on pure black)

-- A clean, dark Neovim theme, celebrating the lights of Downtown Tokyo at night.
vim.pack.add({ "https://github.com/folke/tokyonight.nvim" }, { confirm = false })

require("tokyonight").setup({
    style = "moon",
    on_colors = function(c)
        local black = "#000000"
        c.bg = black
        c.bg_dark = black
        c.bg_dark1 = black
        c.bg_float = black
        c.bg_popup = black
        c.bg_sidebar = black
        c.bg_statusline = black
        c.comment = "#828bb8" -- Moon's fg_dark, brighter than default #636da6
    end,
})
vim.cmd.colorscheme("tokyonight-moon")
