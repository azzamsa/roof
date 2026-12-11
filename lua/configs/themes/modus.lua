-- Look and feel (Modus Mochandi)
-- I love Modus's WCAG AAA syntax colors, but its UI chrome feels dated.

-- Highly accessible themes for Neovim, conforming with the highest standard
-- for color contrast (WCAG AAA). A port of the Emacs Modus Themes.
vim.pack.add({ "https://github.com/miikanissi/modus-themes.nvim" }, { confirm = false })

require("modus-themes").setup({
    on_colors = function(c)
        -- Catppuccin Mocha statusline: mantle (active), crust (inactive)
        c.bg_status_line_active = "#181825"
        c.bg_status_line_inactive = "#11111b"
    end,
    on_highlights = function(hl, c)
        -- Catppuccin Mocha mantle for the line number gutter
        local mantle = "#181825"
        hl.LineNr = { fg = c.fg_dim, bg = mantle }
        hl.LineNrAbove = { fg = c.fg_dim, bg = mantle }
        hl.LineNrBelow = { fg = c.fg_dim, bg = mantle }
        hl.CursorLineNr = { fg = c.fg_active, bg = mantle, bold = true }
        -- Sign column (left of line numbers) shares the same gutter bg
        hl.SignColumn = { fg = c.fg_dim, bg = mantle }
        hl.MiniDiffSignAdd = { fg = c.fg_added_intense, bg = mantle }
        hl.MiniDiffSignChange = { fg = c.fg_changed_intense, bg = mantle }
        hl.MiniDiffSignDelete = { fg = c.fg_removed_intense, bg = mantle }

        -- nvim-tree side panel on Catppuccin Mocha mantle (darker than editor)
        hl.NvimTreeNormal = { fg = c.fg_main, bg = mantle }
        hl.NvimTreeNormalNC = { fg = c.fg_main, bg = mantle }
        hl.NvimTreeEndOfBuffer = { fg = mantle, bg = mantle }
        hl.NvimTreeWinSeparator = { fg = c.bg_main, bg = c.bg_main }

        -- Floating windows (mini.clue, mini.pick, ...) on black
        hl.NormalFloat = { fg = c.fg_active, bg = c.bg_main }
    end,
})
vim.cmd.colorscheme("modus_vivendi")
