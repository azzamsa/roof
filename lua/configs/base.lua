-- Auto save (à la super-save): "It is the 21st century, should I save files manually?"
-- Saves on leaving a buffer or losing focus, and 1s after edits.
require("auto-save").setup({})

-- Git gutter (à la diff-hl)
require("mini.diff").setup()

-- Magit for Neovim
require("neogit").setup({
    mappings = {
        commit_editor = { ["<c-c><c-g>"] = "Abort", ["<c-c><c-k>"] = false },
        rebase_editor = { ["<c-c><c-g>"] = "Abort", ["<c-c><c-k>"] = false },
        status = { ["s"] = "Stage", ["S"] = "StageAll" },
    },
})

-- Step through a file's git revisions (à la git-timemachine)
require("tardis-nvim").setup({
    keymap = { next = "p", prev = "n", quit = "q", revision_message = "c", commit = "<C-c><C-c>" },
    settings = { show_commit_index = true },
})

-- Pickers (à la vertico + consult)
-- Full-width, short bar at the bottom so live previews stay visible above it
require("mini.pick").setup({
    window = {
        config = function()
            local height = math.min(8, math.floor(0.3 * vim.o.lines))
            return { anchor = "SW", row = vim.o.lines - vim.o.cmdheight, col = 0, width = vim.o.columns - 2, height = height }
        end,
    },
})
require("mini.extra").setup()

-- Icons for pickers and file browsers (à la nerd-icons)
local icons = require("mini.icons")
icons.setup()
icons.mock_nvim_web_devicons() -- icons for nvim-tree
-- Color previews (à la rainbow-mode): `#ff5f59`, and bare `"ff5f59"` too.
local hipatterns = require("mini.hipatterns")
hipatterns.setup({
    highlighters = {
        hex_color = hipatterns.gen_highlighter.hex_color(),
        bare_hex_color = {
            pattern = "[\"']()%x%x%x%x%x%x()[\"']",
            group = function(_, match)
                return hipatterns.compute_hex_color_group("#" .. match, "bg")
            end,
        },
    },
})

-- New built-in message & cmdline UI (replaces noice.nvim)
require("vim._core.ui2").enable({})

-- Side panel (à la neotree). Directories are opened by yazi instead.
require("nvim-tree").setup({
    hijack_netrw = false,
    hijack_directories = { enable = false },
})

-- File manager (à la dirvish)
vim.g.loaded_netrwPlugin = 1 -- let yazi open directories
require("yazi").setup({
    open_for_directories = true,
    keymaps = { show_help = "<F1>", replace_in_directory = false },
    integrations = {
        -- <C-s> inside yazi: search in the hovered directory
        grep_in_directory = function(dir)
            require("configs.utils").grep(dir)
        end,
    },
})

-- Formatters per language (à la apheleia)
local conform = require("conform")
for _, name in ipairs({ "prettier", "biome", "stylua", "dprint", "djlint" }) do
    -- Only run when the project has the formatter's config
    conform.formatters[name] = { require_cwd = true }
end
conform.setup({
    format_on_save = function()
        if vim.g.autoformat then
            return { timeout_ms = 3000, lsp_format = "fallback" }
        end
    end,
    formatters_by_ft = {
        lua = { "stylua" },
        python = { "black" },
        rust = { "rustfmt" },
        go = { "gofmt" },
        zig = { "zigfmt" },
        fish = { "fish_indent" },
        sh = { "shfmt" },
        just = { "just" },
        javascript = { "prettier", "biome" },
        typescript = { "prettier", "biome" },
        vue = { "prettier", "biome" },
        css = { "prettier", "biome" },
        scss = { "prettier", "biome" },
        html = { "prettier", "biome", "djlint" },
        htmldjango = { "djlint", "rustywind" },
        json = { "prettier", "biome", "dprint" },
        jsonc = { "prettier", "biome", "dprint" },
        graphql = { "prettier", "biome" },
        yaml = { "prettier", "biome" },
        markdown = { "dprint" },
        dockerfile = { "dprint" },
        toml = { "dprint" },
        ["*"] = { "trim_whitespace" },
    },
})

-- à la which-key
local clue = require("mini.clue")
clue.setup({
    triggers = {
        { mode = "n", keys = "<Leader>" },
        { mode = "x", keys = "<Leader>" },
        { mode = "n", keys = "<LocalLeader>" },
        { mode = "n", keys = "g" },
        { mode = "x", keys = "g" },
        { mode = "n", keys = "'" },
        { mode = "n", keys = "`" },
        { mode = "n", keys = '"' },
        { mode = "i", keys = "<C-r>" },
        { mode = "c", keys = "<C-r>" },
        { mode = "n", keys = "<C-w>" },
        { mode = "n", keys = "z" },
    },
    clues = {
        { mode = "n", keys = "<Leader>b", desc = "+buffer" },
        { mode = "n", keys = "<Leader>c", desc = "+code" },
        { mode = "n", keys = "<Leader>f", desc = "+file" },
        { mode = "n", keys = "<Leader>g", desc = "+git" },
        { mode = "n", keys = "<Leader>h", desc = "+help" },
        { mode = "n", keys = "<Leader>i", desc = "+insert" },
        { mode = "n", keys = "<Leader>o", desc = "+open" },
        { mode = "n", keys = "<Leader>p", desc = "+project" },
        { mode = "n", keys = "<Leader>q", desc = "+quit" },
        { mode = "n", keys = "<Leader>s", desc = "+search" },
        { mode = "n", keys = "<Leader>t", desc = "+toggle" },
        { mode = "n", keys = "<Leader>w", desc = "+window" },
        clue.gen_clues.builtin_completion(),
        clue.gen_clues.g(),
        clue.gen_clues.marks(),
        clue.gen_clues.registers(),
        clue.gen_clues.windows(),
        clue.gen_clues.z(),
    },
    window = { delay = 500 },
})
