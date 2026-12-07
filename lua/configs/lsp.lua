vim.diagnostic.config({
    virtual_text = false,
    underline = true,
    severity_sort = true,
    float = { border = "rounded", source = true, header = "", prefix = "" },
})

-- Completion as you type from the LSP server (à la corfu + eglot)
vim.api.nvim_create_autocmd("LspAttach", {
    group = vim.api.nvim_create_augroup("roof.lsp", { clear = true }),
    callback = function(ev)
        local client = assert(vim.lsp.get_client_by_id(ev.data.client_id))
        if client:supports_method("textDocument/completion") then
            -- Handles snippets and auto-imports when an item is accepted
            vim.lsp.completion.enable(true, client.id, ev.buf)
            -- Feed LSP items to 'autocomplete' (ftplugins may set their own omnifunc)
            vim.bo[ev.buf].omnifunc = "v:lua.vim.lsp.omnifunc"
            vim.bo[ev.buf].complete = "o,.,w,b"
        end
    end,
})

-- Lua
vim.lsp.config["lua_ls"] = {
    cmd = { "lua-language-server" },
    filetypes = { "lua" },
    root_markers = { ".luarc.json", ".luarc.jsonc", ".git" },
    settings = {
        Lua = {
            -- Nvim runtime awareness (replaces lazydev.nvim)
            runtime = { version = "LuaJIT" },
            workspace = { checkThirdParty = false, library = { vim.env.VIMRUNTIME } },
            completion = { callSnippet = "Replace" },
        },
    },
}

-- Rust
vim.lsp.config["rust_analyzer"] = {
    cmd = { "rust-analyzer" },
    filetypes = { "rust" },
    root_markers = { "Cargo.toml", ".git" },
}

-- Yaml
vim.lsp.config["yamlls"] = {
    cmd = { "yaml-language-server", "--stdio" },
    filetypes = { "yaml", "yaml.docker-compose" },
    root_markers = { ".git" },
}

-- Markdown
vim.lsp.config["marksman"] = {
    cmd = { "marksman", "server" },
    filetypes = { "markdown", "markdown.mdx" },
    root_markers = { ".marksman.toml", ".git" },
}

-- Shell
vim.lsp.config["bashls"] = {
    cmd = { "bash-language-server", "start" },
    filetypes = { "bash", "sh" },
    root_markers = { ".git" },
}

-- HTML (includes htmldjango)
vim.lsp.config["html"] = {
    cmd = { "vscode-html-language-server", "--stdio" },
    filetypes = { "html", "htmldjango" },
    root_markers = { "package.json", ".git" },
}

-- CSS
vim.lsp.config["cssls"] = {
    cmd = { "vscode-css-language-server", "--stdio" },
    filetypes = { "css", "scss", "less" },
    root_markers = { "package.json", ".git" },
}

-- JSON
vim.lsp.config["jsonls"] = {
    cmd = { "vscode-json-language-server", "--stdio" },
    filetypes = { "json", "jsonc" },
    root_markers = { ".git" },
}

-- Tailwind
vim.lsp.config["tailwindcss"] = {
    cmd = { "tailwindcss-language-server", "--stdio" },
    filetypes = {
        "html",
        "css",
        "scss",
        "svelte",
        "javascript",
        "javascriptreact",
        "typescript",
        "typescriptreact",
    },
    root_markers = {
        "tailwind.config.js",
        "tailwind.config.ts",
        "tailwind.config.cjs",
        "package.json",
        ".git",
    },
}

-- Svelte
vim.lsp.config["svelte"] = {
    cmd = { "svelteserver", "--stdio" },
    filetypes = { "svelte" },
    root_markers = { "svelte.config.js", "svelte.config.ts", "package.json", ".git" },
}

-- Python
vim.lsp.config["pyright"] = {
    cmd = { "pyright-langserver", "--stdio" },
    filetypes = { "python" },
    root_markers = { "pyproject.toml", "setup.py", "setup.cfg", "pyrightconfig.json", ".git" },
}

-- TypeScript / JavaScript
vim.lsp.config["ts_ls"] = {
    cmd = { "typescript-language-server", "--stdio" },
    filetypes = {
        "javascript",
        "javascriptreact",
        "typescript",
        "typescriptreact",
    },
    root_markers = { "tsconfig.json", "jsconfig.json", "package.json", ".git" },
}

-- Go
vim.lsp.config["gopls"] = {
    cmd = { "gopls" },
    filetypes = { "go", "gomod", "gowork", "gotmpl" },
    root_markers = { "go.mod", "go.work", ".git" },
}

-- Zig
vim.lsp.config["zls"] = {
    cmd = { "zls" },
    filetypes = { "zig", "zir" },
    root_markers = { "build.zig", "build.zig.zon", ".git" },
}

vim.lsp.enable({
    "lua_ls",
    "rust_analyzer",
    "yamlls",
    "marksman",
    "bashls",
    "html",
    "cssls",
    "jsonls",
    "tailwindcss",
    "svelte",
    "pyright",
    "ts_ls",
    "gopls",
    "zls",
})
