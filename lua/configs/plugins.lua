-- All plugins, via the built-in package manager.
-- Update: `:packupdate`   Clean: `:packdel ++all`   Lockfile: nvim-pack-lock.json
-- Their config lives in the module named in each comment.
-- Theme plugins live in their own file under `configs/themes/`.
local gh = function(repo)
    return "https://github.com/" .. repo
end

vim.pack.add({
    -- All the lua functions I don't want to write twice.
    gh("nvim-lua/plenary.nvim"),
    -- Library of 45+ independent Lua modules improving Neovim experience with minimal effort
    gh("nvim-mini/mini.nvim"),
    -- An interactive and powerful Git interface for Neovim, inspired by Magit
    gh("NeogitOrg/neogit"),
    -- Travel through a file's git history (à la git-timemachine)
    gh("FredeHoey/tardis.nvim"),
    -- A Neovim Plugin for the yazi terminal file manager
    gh("mikavilpas/yazi.nvim"),
    -- Automatically save your changes in Neovim
    gh("okuuva/auto-save.nvim"),
    -- Lightweight yet powerful formatter plugin for Neovim
    gh("stevearc/conform.nvim"),
    -- A file explorer tree for Neovim written in lua
    gh("nvim-tree/nvim-tree.lua"),
    -- Repositions the cmdline as a centered floating window, powered by Neovim's native ui2
    gh("rachartier/tiny-cmdline.nvim"),
}, { confirm = false })
