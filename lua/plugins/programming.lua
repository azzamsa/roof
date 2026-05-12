return {
    -- Linter (no built-in equivalent)
    {
        "mfussenegger/nvim-lint",
        event = { "BufWritePost", "BufReadPost", "InsertLeave" },
        config = function()
            require("lint").linters_by_ft = {
                lua = { "selene" },
                yaml = { "actionlint" },
                markdown = { "vale" },
                bash = { "shellcheck" },
                sh = { "shellcheck" },
                ["*"] = { "typos" },
            }
        end,
    },
    -- Lua LSP enhancements for editing Neovim configs
    {
        "folke/lazydev.nvim",
        tag = "stable",
        ft = "lua",
        opts = {},
    },
    -- Auto-close HTML/JSX tags
    {
        "windwp/nvim-ts-autotag",
        event = { "BufReadPre", "BufNewFile" },
        opts = {},
    },
    -- Show symbols outline
    {
        "simrat39/symbols-outline.nvim",
        cmd = "SymbolsOutline",
        config = function()
            require("symbols-outline").setup()
        end,
        opts = {
            keymaps = {
                fold = "z",
                unfold = "Z",
            },
            lsp_blacklist = {},
            symbol_blacklist = {},
        },
    },
    -- Code-action lightbulb (no built-in sign equivalent)
    {
        "kosayoda/nvim-lightbulb",
        config = function()
            require("nvim-lightbulb").setup({ autocmd = { enabled = true } })
        end,
    },
}
