local opt = vim.opt

-- Same as my Emacs: SPC leader, `,` local leader.
vim.g.mapleader = " "
vim.g.maplocalleader = ","

-- Format on save (toggle with `SPC t f`)
vim.g.autoformat = true

opt.clipboard = "unnamedplus"
opt.confirm = true
opt.cursorline = true
opt.expandtab = true
opt.shiftwidth = 2
opt.tabstop = 2
opt.shiftround = true
opt.smartindent = true
opt.grepprg = "rg --vimgrep"
opt.grepformat = "%f:%l:%c:%m"
opt.ignorecase = true
opt.smartcase = true
opt.inccommand = "nosplit"
opt.laststatus = 3
opt.list = true
opt.mouse = "a"
opt.number = true
opt.relativenumber = true
opt.scrolloff = 4
opt.sidescrolloff = 8
opt.shell = "fish"
opt.shortmess:append({ W = true, I = true, c = true, C = true })
opt.showmode = false
opt.signcolumn = "yes"
opt.spelllang = { "en" }
opt.splitbelow = true
opt.splitright = true
opt.splitkeep = "screen"
opt.termguicolors = true
opt.timeoutlen = 300
opt.undofile = true
opt.undolevels = 10000
opt.updatetime = 200
opt.virtualedit = "block"
opt.wildmode = "longest:full,full"
opt.winminwidth = 5
opt.wrap = true
opt.smoothscroll = true
opt.fillchars = { diff = "╱", eob = " " }

-- Completion as you type (à la Corfu). LSP is added per buffer in `lsp.lua`.
opt.autocomplete = true
opt.complete = ".,w,b,u"
opt.completeopt = "menuone,noselect,popup,fuzzy"
opt.pumheight = 10

if vim.g.neovide then
    opt.guifont = "Maple Mono NF,Noto Color Emoji:h19"
    vim.g.neovide_cursor_vfx_mode = "torpedo"

    local map = vim.keymap.set
    map({ "c", "i" }, "<C-y>", "<C-r>+", { desc = "Paste" })
    map({ "n", "x" }, "<C-y>", '"+p', { desc = "Paste" })
    map("t", "<C-y>", '<C-\\><C-o>"+p', { desc = "Paste" })
    local function scale(d)
        return function()
            vim.g.neovide_scale_factor = d and vim.g.neovide_scale_factor + d or 1
        end
    end
    map("n", "<C-+>", scale(0.1))
    map("n", "<C-->", scale(-0.1))
    map("n", "<C-0>", scale())
end
