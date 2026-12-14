-- Look and feel (Modus Mochandi)
-- I love Modus's WCAG AAA syntax colors, but its UI chrome feels dated.

-- Highly accessible themes for Neovim, conforming with the highest standard
-- for color contrast (WCAG AAA). A port of the Emacs Modus Themes.
vim.pack.add({ "https://github.com/miikanissi/modus-themes.nvim" }, { confirm = false })

require("modus-themes").setup({
    on_colors = function(c)
        -- Catppuccin Mocha statusline: mantle (active), crust (inactive)
        c.bg_status_line_active = crust
        c.bg_status_line_inactive = c.black
    end,
    on_highlights = function(hl, c)
        -- Line number gutter on the editor bg, split from text by a border
        -- (the │ itself is drawn by 'statuscolumn' in options.lua)
        hl.LineNr = { fg = c.fg_dim, bg = c.bg_main }
        hl.LineNrAbove = { fg = c.fg_dim, bg = c.bg_main }
        hl.LineNrBelow = { fg = c.fg_dim, bg = c.bg_main }
        hl.CursorLineNr = { fg = c.fg_active, bg = c.bg_main, bold = true }
        hl.LineNrSep = { fg = c.border, bg = c.bg_main }
        -- Sign column (left of line numbers) shares the same gutter bg
        hl.SignColumn = { fg = c.fg_dim, bg = c.bg_main }
        hl.MiniDiffSignAdd = { fg = c.fg_added_intense, bg = c.bg_main }
        hl.MiniDiffSignChange = { fg = c.fg_changed_intense, bg = c.bg_main }
        hl.MiniDiffSignDelete = { fg = c.fg_removed_intense, bg = c.bg_main }

        -- nvim-tree side panel on Catppuccin Mocha mantle (darker than editor)
        hl.NvimTreeNormal = { fg = c.fg_main, bg = c.bg_main }
        hl.NvimTreeNormalNC = { fg = c.fg_main, bg = c.bg_main }
        hl.NvimTreeEndOfBuffer = { fg = c.bg_main, bg = c.bg_main }
        hl.NvimTreeWinSeparator = { fg = c.bg_main, bg = c.bg_main }

        -- Floating windows (mini.clue, mini.pick, ...) on black
        hl.NormalFloat = { fg = c.fg_active, bg = c.bg_main }
    end,
})
vim.cmd.colorscheme("modus_vivendi")
