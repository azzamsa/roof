local autocmd = vim.api.nvim_create_autocmd
local group = vim.api.nvim_create_augroup("roof", { clear = true })

-- Highlight yanked text (à la evil-goggles)
autocmd("TextYankPost", {
    group = group,
    callback = function()
        vim.hl.on_yank({ higroup = "Visual", timeout = 40 })
    end,
})

-- Equalize splits when Nvim is resized
autocmd("VimResized", {
    group = group,
    callback = function()
        local tab = vim.fn.tabpagenr()
        vim.cmd("tabdo wincmd =")
        vim.cmd("tabnext " .. tab)
    end,
})

-- Go to last location when opening a buffer (à la save-place)
autocmd("BufReadPost", {
    group = group,
    callback = function(ev)
        if vim.bo[ev.buf].filetype == "gitcommit" then
            return
        end
        local mark = vim.api.nvim_buf_get_mark(ev.buf, '"')
        if mark[1] > 0 and mark[1] <= vim.api.nvim_buf_line_count(ev.buf) then
            pcall(vim.api.nvim_win_set_cursor, 0, mark)
        end
    end,
})

-- Don't continue comments on new lines
autocmd("BufWinEnter", {
    group = group,
    callback = function()
        vim.opt_local.formatoptions:remove({ "c", "r", "o" })
    end,
})

-- Close some windows with `q` (man and checkhealth already have it built in)
autocmd("FileType", {
    group = group,
    pattern = { "help", "qf", "nvim-undotree" },
    callback = function(ev)
        vim.bo[ev.buf].buflisted = false
        vim.keymap.set("n", "q", "<cmd>close<cr>", { buffer = ev.buf, silent = true })
    end,
})

-- Wrap and spell check prose
autocmd("FileType", {
    group = group,
    pattern = { "gitcommit", "markdown" },
    callback = function()
        vim.opt_local.wrap = true
        vim.opt_local.spell = true
    end,
})

-- Create missing parent directories on save
autocmd("BufWritePre", {
    group = group,
    callback = function(ev)
        if ev.match:match("^%w%w+://") then
            return
        end
        local file = vim.uv.fs_realpath(ev.match) or ev.match
        vim.fn.mkdir(vim.fn.fnamemodify(file, ":p:h"), "p")
    end,
})
