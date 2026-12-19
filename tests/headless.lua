vim.opt.rtp:prepend(vim.fn.getcwd())
vim.o.termguicolors = true

local names = { "paralux", "patina", "penumbra", "petrichor" }
local palette_anchors = {
  paralux = { bg = "#f2f5f8", fg = "#1e2b3b", keyword = "#6d5c94", func = "#2f6688", string = "#2f7164", type = "#286e80", number = "#805d24", muted = "#4e5e72" },
  patina = { bg = "#20211d", fg = "#e2decf", keyword = "#c49a78", func = "#a5b18c", string = "#86a99b", type = "#89aaa5", number = "#c5ac79", muted = "#a09d89" },
  penumbra = { bg = "#191a20", fg = "#e0dfe7", keyword = "#b1a0c1", func = "#9aa8c5", string = "#9ead9b", type = "#91a9b3", number = "#c19a9f", muted = "#a09eaa" },
  petrichor = { bg = "#1b2021", fg = "#e0e7e3", keyword = "#a4b39a", func = "#91aeb5", string = "#9bb69c", type = "#8eafab", number = "#c0a18a", muted = "#9aa8a3" },
}
local required = {
  "Normal", "Cursor", "CursorLine", "Comment", "Function", "luaFunc", "String", "Keyword", "@function", "@variable",
  "@type", "DiagnosticError", "DiagnosticUnderlineWarn", "LspReferenceText",
  "TelescopeSelection", "BlinkCmpMenu", "NeoTreeNormal", "NeoTreeTitleBar", "NeoTreeTabActive",
  "SnacksPicker", "NvimTreeNormal", "WhichKey", "lualine_insert_a",
}

local function luminance(rgb)
  local function channel(value)
    value = value / 255
    return value <= 0.04045 and value / 12.92 or ((value + 0.055) / 1.055) ^ 2.4
  end
  local red = math.floor(rgb / 65536) % 256
  local green = math.floor(rgb / 256) % 256
  local blue = rgb % 256
  return 0.2126 * channel(red) + 0.7152 * channel(green) + 0.0722 * channel(blue)
end

local function contrast(a, b)
  local light, dark = math.max(luminance(a), luminance(b)), math.min(luminance(a), luminance(b))
  return (light + 0.05) / (dark + 0.05)
end

for _, name in ipairs(names) do
  vim.cmd.colorscheme(name)
  assert(vim.g.colors_name == name, "colorscheme name not set: " .. name)
  local expected_background = name == "paralux" and "light" or "dark"
  assert(vim.o.background == expected_background, "incorrect background mode: " .. name)
  assert(vim.g.terminal_color_0 == require("paralichthys").get_palette(name).bg, "terminal palette missing: " .. name)
  for _, group in ipairs(required) do
    local spec = vim.api.nvim_get_hl(0, { name = group, link = false })
    assert(next(spec) ~= nil, ("empty highlight group %s in %s"):format(group, name))
  end
  local normal = vim.api.nvim_get_hl(0, { name = "Normal", link = false })
  assert(normal.fg and normal.bg, "Normal requires foreground and background: " .. name)
  local palette = require("paralichthys").get_palette(name)
  for role, expected in pairs(palette_anchors[name]) do
    assert(palette[role] == expected, ("%s.%s should match the design palette"):format(name, role))
  end
  assert(contrast(normal.fg, normal.bg) >= 12, "Normal contrast is too low: " .. name)
  local muted = tonumber(palette.muted:sub(2), 16)
  assert(contrast(muted, normal.bg) >= 5.5, "comment contrast is too low: " .. name)
  for _, role in ipairs({ "keyword", "func", "string", "type", "number" }) do
    assert(contrast(tonumber(palette[role]:sub(2), 16), normal.bg) >= 5, role .. " contrast is too low: " .. name)
  end
  local syntax_palette = palette.syntax or palette
  for group, role in pairs({ Keyword = "keyword", Function = "func", String = "string", Number = "number", Type = "type" }) do
    local spec = vim.api.nvim_get_hl(0, { name = group, link = false })
    assert(spec.fg == tonumber(syntax_palette[role]:sub(2), 16), group .. " syntax role mismatch: " .. name)
    assert(contrast(spec.fg, normal.bg) >= 5, group .. " syntax contrast is too low: " .. name)
  end
  local cursor = vim.api.nvim_get_hl(0, { name = "Cursor", link = false })
  assert(cursor.bg == tonumber(palette.cursor:sub(2), 16), "cursor color missing: " .. name)
  assert(cursor.fg == tonumber(palette.cursor_text:sub(2), 16), "cursor text color missing: " .. name)
  for _, group in ipairs({ "NeoTreeNormal", "NvimTreeNormal", "SnacksPicker" }) do
    local explorer = vim.api.nvim_get_hl(0, { name = group, link = false })
    assert(explorer.bg == tonumber(palette.bg_alt:sub(2), 16), group .. " background mismatch: " .. name)
  end
  local neo_tree_title = vim.api.nvim_get_hl(0, { name = "NeoTreeTitleBar", link = false })
  assert(neo_tree_title.bg == tonumber(palette.bg_alt:sub(2), 16), "Neo-tree title surface mismatch: " .. name)
end

-- Repeated application and theme switching must replace previous colors cleanly.
vim.cmd.colorscheme("paralux")
local paralux_bg = vim.api.nvim_get_hl(0, { name = "Normal", link = false }).bg
vim.cmd.colorscheme("penumbra")
vim.cmd.colorscheme("paralux")
assert(vim.api.nvim_get_hl(0, { name = "Normal", link = false }).bg == paralux_bg)

-- A user override is applied after generated defaults.
require("paralichthys").setup({ overrides = { patina = { Normal = { fg = "#eeeeee", bg = "#111111" } } } })
vim.cmd.colorscheme("patina")
local overridden = vim.api.nvim_get_hl(0, { name = "Normal", link = false })
assert(overridden.fg == 0xeeeeee and overridden.bg == 0x111111, "theme override was not applied")

-- Palette callbacks operate on a fresh palette copy for every load.
require("paralichthys").setup({ on_colors = function(palette) palette.bg = "#010203" end })
vim.cmd.colorscheme("patina")
assert(vim.api.nvim_get_hl(0, { name = "Normal", link = false }).bg == 0x010203)
require("paralichthys").setup()
vim.cmd.colorscheme("patina")
assert(vim.api.nvim_get_hl(0, { name = "Normal", link = false }).bg ~= 0x010203, "palette callback leaked into cached palette")

local old_terminal_bg = vim.g.terminal_color_0
require("paralichthys").setup({ terminal = false })
vim.cmd.colorscheme("penumbra")
assert(vim.g.terminal_color_0 == old_terminal_bg, "terminal=false should preserve terminal colors")
require("paralichthys").setup()

-- Verify built-in syntax recognition is available for all validation languages.
vim.cmd("syntax on")
for filetype, fixture in pairs({
  java = { lines = { "public class Weather {", "  private String forecast = \"rain\";", "}" }, column = 1 },
  python = { lines = { "class Garden:", "    def freshen(self, amount=1):", "        return amount" }, column = 1 },
  lua = { lines = { "local function freshen(amount)", "  return string.format(amount or 1)", "end" }, column = 1 },
}) do
  vim.cmd("enew")
  vim.api.nvim_buf_set_lines(0, 0, -1, false, fixture.lines)
  vim.bo.filetype = filetype
  assert(vim.bo.filetype == filetype, "filetype fixture failed: " .. filetype)
  local syntax_group = vim.fn.synIDattr(vim.fn.synID(1, fixture.column, 1), "name")
  assert(syntax_group ~= "", "built-in syntax did not recognize " .. filetype)
  if filetype == "lua" then
    local call_group = vim.fn.synIDattr(vim.fn.synID(2, 10, 1), "name")
    assert(call_group == "luaFunc", "Lua function call should use luaFunc syntax group")
    local call_hl = vim.api.nvim_get_hl(0, { name = call_group, link = false })
    local palette = require("paralichthys").get_palette(vim.g.colors_name)
    assert(call_hl.fg == tonumber(palette.func:sub(2), 16), "Lua function calls should use the semantic function color")
  end
end

local tabs_before = #vim.api.nvim_list_tabpages()
require("paralichthys.preview").open()
local preview_types = {}
for _, tab in ipairs(vim.api.nvim_list_tabpages()) do
  local win = vim.api.nvim_tabpage_get_win(tab)
  local buf = vim.api.nvim_win_get_buf(win)
  local name = vim.api.nvim_buf_get_name(buf)
  if name:match("paralichthys%-") then preview_types[vim.bo[buf].filetype] = true end
end
local preview_filetypes = { "java", "python", "javascript", "typescript", "lua", "go", "rust" }
assert(#vim.api.nvim_list_tabpages() == tabs_before + #preview_filetypes, "preview should open one tab per language")
for _, filetype in ipairs(preview_filetypes) do
  assert(preview_types[filetype], "preview missing " .. filetype .. " tab")
end

print("paralichthys headless checks passed")
