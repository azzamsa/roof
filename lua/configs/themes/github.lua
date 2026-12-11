-- Look and feel (GitHub Dark Default, on pure black)

-- GitHub's Neovim themes
vim.pack.add({ "https://github.com/projekt0n/github-nvim-theme" }, { confirm = false })

require("github-theme").setup({
    specs = {
        github_dark_default = {
            bg0 = "#000000", -- popups, floats, sidebars
            bg1 = "#000000", -- editor
            -- comment: #8B949E, 6.82:1
        },
    },
})
vim.cmd.colorscheme("github_dark_default")
