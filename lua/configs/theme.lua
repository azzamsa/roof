-- Theme entrypoint: each theme lives in `lua/configs/themes/<name>.lua`
-- and is self-contained (adds its own plugin, sets it up, applies it).
-- Available: modus, catppuccin, tokyonight, github.
-- Swap by changing `theme` below, or one-off: `NVIM_THEME=foo nvim`.
local theme = vim.env.NVIM_THEME or "github"

local ok, err = pcall(require, "configs.themes." .. theme)
if not ok then
    vim.notify(("theme %q failed: %s"):format(theme, err), vim.log.levels.ERROR)
    vim.cmd.colorscheme("default")
end
