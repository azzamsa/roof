-- Keymaps mirroring my Emacs (evil + general.el) config.
local U = require("configs.utils")
local map = vim.keymap.set

local function leader(keys, rhs, desc, mode) map(mode or "n", "<Leader>" .. keys, rhs, { desc = desc }) end
local function cmd(c) return "<cmd>" .. c .. "<cr>" end

--
-- Editing
--

-- Better up/down on wrapped lines
map({ "n", "x" }, "j", "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })
map({ "n", "x" }, "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })

-- Clear search highlight
map({ "i", "n" }, "<Esc>", "<cmd>noh<cr><esc>")

-- Keep selection when indenting
map("x", "<", "<gv")
map("x", ">", ">gv")

-- Completion: <Tab> accepts the selected item, or the first one when none is
-- selected ('completeopt' has noselect). Otherwise jump in an active snippet
-- (keeping the built-in <Tab> snippet mapping), or insert a real tab.
map("i", "<Tab>", function()
    if vim.fn.pumvisible() == 1 then
        return vim.fn.complete_info({ "selected" }).selected == -1 and "<C-n><C-y>" or "<C-y>"
    elseif vim.snippet.active({ direction = 1 }) then
        return "<Cmd>lua vim.snippet.jump(1)<CR>"
    end
    return "<Tab>"
end, { expr = true, desc = "Accept completion" })

-- Drag lines/selection (drag-stuff / move-text): <M-hjkl> and <M-arrows>
require("mini.move").setup()
for key, dir in pairs({ Left = "left", Down = "down", Up = "up", Right = "right" }) do
    map("n", "<M-" .. key .. ">", function() MiniMove.move_line(dir) end, { desc = "Drag " .. dir })
    map("x", "<M-" .. key .. ">", function() MiniMove.move_selection(dir) end, { desc = "Drag " .. dir })
end

-- Avy (evil-avy)
map(
    { "n", "x", "o" },
    "gss",
    function() MiniJump2d.start(MiniJump2d.builtin_opts.single_character) end,
    { desc = "Jump to char" }
)
map(
    { "n", "x", "o" },
    "gs/",
    function() MiniJump2d.start(MiniJump2d.builtin_opts.query) end,
    { desc = "Jump to query" }
)

-- LSP (evil `gd`). Built-in: K, grn, gra, grr, gri, grt, gO
map("n", "gd", vim.lsp.buf.definition, { desc = "Goto definition" })
map("n", "gD", vim.lsp.buf.declaration, { desc = "Goto declaration" })

-- Side panel
map("n", "<F9>", function() U.file_browser(U.root()) end, { desc = "Side panel" })

-- Terminal popup in the project root. Terminals may send <C-/> as <C-_>.
map({ "n", "t" }, "<C-/>", U.terminal, { desc = "Toggle terminal" })
map({ "n", "t" }, "<C-_>", U.terminal, { desc = "Toggle terminal" })

--
-- Leader
--
leader(";", ":lua =", "Eval expression")
leader(":", function() MiniExtra.pickers.commands() end, "M-x")
leader(",", function() MiniPick.builtin.buffers() end, "Switch buffer")
leader(".", function() U.files(U.buf_dir()) end, "Find file")
leader("/", function() U.grep(U.root()) end, "Search project")
leader("<Space>", function() U.files(U.root()) end, "Find file in project")
leader("<CR>", function() MiniExtra.pickers.marks() end, "Jump to bookmark")
leader("x", U.scratch, "Pop up scratch buffer")
leader("'", function() MiniPick.builtin.resume() end, "Resume last search")
leader("`", cmd("buffer #"), "Switch to last buffer")

-- b: buffer
leader("bb", function() MiniPick.builtin.buffers() end, "Switch buffer")
leader("bB", function() MiniPick.builtin.buffers() end, "Switch buffer")
leader("bd", cmd("bdelete"), "Kill buffer")
leader("bk", cmd("bdelete"), "Kill buffer")
leader("bK", U.kill_all_buffers, "Kill all buffers")
leader("bO", U.kill_other_buffers, "Kill other buffers")
leader("br", cmd("edit!"), "Revert buffer")
leader("bs", cmd("write"), "Save buffer")
leader("bS", cmd("wall"), "Save all buffers")

-- c: code
leader("ca", vim.lsp.buf.code_action, "Code action", { "n", "x" })
leader("cd", vim.lsp.buf.definition, "Jump to definition")
leader("ce", vim.diagnostic.open_float, "Line diagnostics")
leader("cf", function() require("conform").format({ lsp_format = "fallback" }) end, "Format buffer")
leader("cj", function() MiniExtra.pickers.lsp({ scope = "workspace_symbol" }) end, "Jump to symbol in workspace")
leader("cr", vim.lsp.buf.rename, "Rename")
leader(
    "cw",
    function() require("conform").format({ formatters = { "trim_whitespace" } }) end,
    "Delete trailing whitespace"
)
leader("cx", function() MiniExtra.pickers.diagnostic() end, "Diagnostics")

-- f: file
leader("fd", "<cmd>Yazi<cr>", "Find directory")
leader("fD", U.delete_file, "Delete this file")
leader("ff", function() U.files(U.buf_dir()) end, "Find file")
leader("fe", function() U.files(vim.fn.stdpath("config")) end, "Find file in config")
leader("fE", function() U.file_browser(vim.fn.stdpath("config")) end, "Browse config")
leader("fr", function() MiniExtra.pickers.oldfiles() end, "Recent files")
leader("fs", cmd("write"), "Save buffer")
leader("fy", function() U.yank_path(false) end, "Yank file path")
leader("fY", function() U.yank_path(true) end, "Yank file path from project")

-- g: git
leader("gg", function() require("neogit").open({ cwd = U.root() }) end, "Git status")
leader("gt", cmd("Tardis git"), "Git time machine")

-- h: help
leader("he", cmd("messages"), "Messages")
leader("hf", function() MiniPick.builtin.help() end, "Describe function")
leader("hk", function() MiniExtra.pickers.keymaps() end, "Describe key")
leader("ho", function() MiniPick.builtin.help() end, "Describe anything")
leader("hv", function() MiniExtra.pickers.options() end, "Describe variable")

-- i: insert
leader("id", function() vim.api.nvim_put({ os.date("%A, %B %-d, %Y") }, "c", true, true) end, "Insert date")

-- o: open
leader("oo", function() vim.ui.open(U.buf_dir()) end, "Open file manager here")
leader("op", function() U.file_browser(U.root()) end, "Side panel")
leader("ov", cmd("Undotree"), "Visual undo")

-- p: project
leader("pb", function() MiniPick.builtin.buffers() end, "Switch to project buffer")
leader("pf", function() U.files(U.root()) end, "Find file in project")
leader("pk", U.kill_project_buffers, "Kill project buffers")
leader("pp", U.projects, "Switch project")

-- q: quit
leader("qq", cmd("wall | quitall"), "Quit")
leader("qQ", cmd("quitall!"), "Quit without saving")
leader("qr", cmd("restart"), "Restart")

-- s: search
leader("sb", function() MiniExtra.pickers.buf_lines({ scope = "current" }) end, "Search buffer")
leader("sd", function() U.grep(U.buf_dir()) end, "Search current directory")
leader("si", U.symbols, "Jump to symbol")
leader("sr", function() MiniExtra.pickers.marks() end, "Jump to mark")
leader("su", cmd("Undotree"), "Undo history")

-- t: toggle
leader(
    "tr",
    U.toggle("Read-only", function() return not vim.bo.modifiable end, function(on) vim.bo.modifiable = not on end),
    "Read-only mode"
)
leader(
    "tw",
    U.toggle("Wrap", function() return vim.wo.wrap end, function(on) vim.wo.wrap = on end),
    "Soft line wrapping"
)
leader("ts", U.toggle("Spell", function() return vim.wo.spell end, function(on) vim.wo.spell = on end), "Spelling")
leader(
    "tf",
    U.toggle("Autoformat", function() return vim.g.autoformat end, function(on) vim.g.autoformat = on end),
    "Autoformat"
)
leader("td", U.toggle("Diagnostics", vim.diagnostic.is_enabled, vim.diagnostic.enable), "Diagnostics")
leader("th", U.toggle("Inlay hints", vim.lsp.inlay_hint.is_enabled, vim.lsp.inlay_hint.enable), "Inlay hints")

-- w: window (hjkl => mnei)
leader("wd", "<C-w>c", "Delete window")
leader("wm", "<C-w>h", "Move to left window")
leader("wn", "<C-w>j", "Move to below window")
leader("we", "<C-w>k", "Move to above window")
leader("wi", "<C-w>l", "Move to right window")
leader("w<Left>", "<C-w>h", "Move to left window")
leader("w<Down>", "<C-w>j", "Move to below window")
leader("w<Up>", "<C-w>k", "Move to above window")
leader("w<Right>", "<C-w>l", "Move to right window")
leader("w=", "<C-w>=", "Balance windows")
leader("wh", "<C-w>_<C-w>|", "Maximize window")
leader("wo", "<C-w>o", "Delete other windows")
leader("w<C-o>", "<C-w>o", "Delete other windows")
leader("ws", "<C-w>s", "Horizontal split")
leader("wv", "<C-w>v", "Vertical split")

-- `<C-w>p` fails when there is no previous window; fall back to the next one
map("n", "<Leader>ww", "winnr('#') != 0 && winnr('#') != winnr() ? '<C-w>p' : '<C-w>w'", {
    expr = true,
    replace_keycodes = false,
    desc = "Other window",
})
