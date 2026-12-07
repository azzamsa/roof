-- All plugins, via the built-in package manager.
-- Update: `:packupdate`   Clean: `:packdel ++all`   Lockfile: nvim-pack-lock.json
-- Their config lives in the module named in each comment.
local gh = function(repo)
    return "https://github.com/" .. repo
end

vim.pack.add({
    gh("miikanissi/modus-themes.nvim"), -- theme
    gh("nvim-mini/mini.nvim"), -- base, evil
    gh("nvim-lua/plenary.nvim"), -- neogit, yazi (dependency)
    gh("NeogitOrg/neogit"), -- base
    gh("mikavilpas/yazi.nvim"), -- base
    gh("okuuva/auto-save.nvim"), -- base
    gh("stevearc/conform.nvim"), -- base
}, { confirm = false })
