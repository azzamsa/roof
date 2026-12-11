-- Look and feel (Catppuccin Mocha, on pure black)

-- Soothing pastel theme for (Neo)vim
vim.pack.add({ { src = "https://github.com/catppuccin/nvim", name = "catppuccin" } }, { confirm = false })

require("catppuccin").setup({
    flavour = "mocha",
    color_overrides = {
        mocha = {
            base = "#000000",
            mantle = "#000000",
            crust = "#000000",
        },
    },
})
vim.cmd.colorscheme("catppuccin")
