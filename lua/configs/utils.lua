-- Small helpers used by keymaps.
local M = {}

local root_markers = { ".git", ".jj" }

-- Directory of the current buffer (cwd for special buffers)
function M.buf_dir()
    local name = vim.api.nvim_buf_get_name(0)
    if name == "" or vim.bo.buftype ~= "" then
        return vim.fn.getcwd()
    end
    return vim.fs.dirname(name)
end

-- Project root of `path` (default: current buffer), or `path` itself
function M.root(path)
    path = path or M.buf_dir()
    return vim.fs.root(path, root_markers) or path
end

--
-- Pickers
--
function M.files(cwd)
    -- `--hidden` shows dotfiles; .gitignore is still respected
    local command = { "rg", "--files", "--hidden", "--color=never", "--glob", "!.git" }
    local show = function(buf_id, items, query) MiniPick.default_show(buf_id, items, query, { show_icons = true }) end
    MiniPick.builtin.cli({ command = command }, { source = { name = "Files", cwd = cwd, show = show } })
end

-- Live preview (à la consult): show the current match in the target window
-- while moving through the picker; restore the original view on abort.
local function live_preview(source)
    local win = vim.api.nvim_get_current_win()
    local orig_buf, orig_view = vim.api.nvim_win_get_buf(win), vim.fn.winsaveview()
    local preview_buf, last_item

    local function preview()
        if not MiniPick.is_picker_active() or not vim.api.nvim_win_is_valid(win) then return end
        local item = (MiniPick.get_picker_matches() or {}).current
        if item == nil or item == last_item then return end
        last_item = item
        preview_buf = vim.api.nvim_create_buf(false, true)
        vim.bo[preview_buf].bufhidden = "wipe"
        vim.api.nvim_win_set_buf(win, preview_buf)
        MiniPick.default_preview(preview_buf, item, { line_position = "center" })
    end

    -- `show` runs on every redraw: query change, cursor move, new results
    local show = source.show or MiniPick.default_show
    source.show = function(buf_id, items, query, ...)
        show(buf_id, items, query, ...)
        vim.schedule(preview)
    end

    vim.api.nvim_create_autocmd("User", {
        pattern = "MiniPickStop",
        once = true,
        callback = function()
            -- Still showing the preview => nothing was chosen
            if vim.api.nvim_win_is_valid(win) and vim.api.nvim_win_get_buf(win) == preview_buf then
                vim.api.nvim_win_set_buf(win, orig_buf)
                vim.api.nvim_win_call(win, function() vim.fn.winrestview(orig_view) end)
            end
        end,
    })
    return source
end

function M.grep(cwd)
    MiniPick.builtin.grep_live(nil, { source = live_preview({ cwd = cwd }) })
end

-- Imenu: LSP symbols, else tree-sitter nodes
function M.symbols()
    if #vim.lsp.get_clients({ bufnr = 0, method = "textDocument/documentSymbol" }) > 0 then
        MiniExtra.pickers.lsp({ scope = "document_symbol" })
    else
        MiniExtra.pickers.treesitter()
    end
end

-- Known projects = roots of recently opened files (à la project-switch-project)
function M.projects()
    local seen, items = {}, {}
    for _, file in ipairs(vim.v.oldfiles) do
        local root = vim.uv.fs_stat(file) and vim.fs.root(file, root_markers)
        if root and not seen[root] then
            seen[root] = true
            table.insert(items, root)
        end
    end
    MiniPick.start({
        source = {
            name = "Projects",
            items = items,
            choose = function(dir)
                vim.schedule(function()
                    M.files(dir)
                end)
            end,
        },
    })
end

--
-- Files
--
-- Toggle the side panel rooted at `path`, revealing the current file
function M.file_browser(path)
    local tree = require("nvim-tree.api").tree
    if tree.is_visible() then
        tree.close()
    else
        tree.open({ path = path, find_file = true })
    end
end

function M.yank_path(relative)
    local path = vim.api.nvim_buf_get_name(0)
    if path == "" then
        return vim.notify("Buffer has no file", vim.log.levels.WARN)
    end
    if relative then
        path = vim.fs.relpath(M.root(), path) or path
    end
    vim.fn.setreg("+", path)
    vim.notify("Copied: " .. path)
end

function M.delete_file()
    local path = vim.api.nvim_buf_get_name(0)
    if path ~= "" and vim.fn.confirm("Delete " .. path .. "?", "&Yes\n&No", 2) == 1 then
        vim.cmd("bdelete!") -- first, so auto-save can't write it back
        vim.fs.rm(path)
    end
end

--
-- Buffers
--
local function delete_buffers(keep)
    vim.cmd("silent! wall")
    for _, buf in ipairs(vim.api.nvim_list_bufs()) do
        if vim.bo[buf].buflisted and not keep(buf) then
            pcall(vim.api.nvim_buf_delete, buf, {})
        end
    end
end

function M.kill_other_buffers()
    local cur = vim.api.nvim_get_current_buf()
    delete_buffers(function(b)
        return b == cur
    end)
end

function M.kill_all_buffers()
    delete_buffers(function()
        return false
    end)
end

function M.kill_project_buffers()
    local root = M.root()
    delete_buffers(function(b)
        return not vim.startswith(vim.api.nvim_buf_get_name(b), root .. "/")
    end)
end

-- Toggle a persistent scratch file in a split
local scratch_file = vim.fn.expand("~/.local/share/meta/scratch.md")
function M.scratch()
    local win = vim.fn.bufwinid(scratch_file)
    if win == vim.api.nvim_get_current_win() then
        vim.api.nvim_win_close(win, false)
    elseif win ~= -1 then
        vim.api.nvim_set_current_win(win)
    else
        vim.cmd.split(vim.fn.fnameescape(scratch_file))
    end
end

--
-- Terminal popup (à la vterm-toggle): one shell per project, kept alive when hidden
--
local terms = {} -- project root -> terminal buffer
local term_win = nil

function M.terminal()
    if term_win and vim.api.nvim_win_is_valid(term_win) then
        vim.api.nvim_win_close(term_win, false)
        term_win = nil
        return
    end
    local root = M.root()
    local buf = terms[root]
    local new = not (buf and vim.api.nvim_buf_is_valid(buf))
    if new then
        buf = vim.api.nvim_create_buf(false, true)
        terms[root] = buf
    end
    local width = math.floor(vim.o.columns * 0.8)
    local height = math.floor(vim.o.lines * 0.8)
    term_win = vim.api.nvim_open_win(buf, true, {
        relative = "editor",
        width = width,
        height = height,
        col = math.floor((vim.o.columns - width) / 2),
        row = math.floor((vim.o.lines - height) / 2),
        border = "rounded",
        title = " " .. vim.fn.fnamemodify(root, ":~") .. " ",
        title_pos = "center",
    })
    if new then
        vim.fn.jobstart({ vim.o.shell }, {
            term = true,
            cwd = root,
            on_exit = function()
                terms[root] = nil
            end,
        })
    end
    vim.cmd.startinsert()
end

--
-- Toggles
--
function M.toggle(name, get, set)
    return function()
        local on = not get()
        set(on)
        vim.notify(name .. (on and " enabled" or " disabled"))
    end
end

return M
