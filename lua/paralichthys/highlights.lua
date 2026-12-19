local M = {}

local function groups(p)
  local h = {}
  local function add(name, fg, bg, attrs)
    local spec = {}
    if fg then spec.fg = fg end
    if bg then spec.bg = bg end
    if attrs then for key, value in pairs(attrs) do spec[key] = value end end
    h[name] = spec
  end

  -- Editor and window chrome
  add("Normal", p.fg, p.bg); add("NormalFloat", p.fg, p.surface); add("FloatBorder", p.border, p.surface)
  add("NormalNC", p.fg_dim, p.bg); add("SignColumn", p.fg, p.bg); add("FoldColumn", p.muted, p.bg)
  add("EndOfBuffer", p.bg); add("NonText", p.subtle); add("Whitespace", p.subtle)
  add("LineNr", p.subtle); add("LineNrAbove", p.subtle); add("LineNrBelow", p.subtle)
  add("CursorLine", nil, p.line); add("CursorLineNr", p.accent, p.line, { bold = true })
  add("CursorColumn", nil, p.line); add("ColorColumn", nil, p.bg_alt)
  add("Visual", nil, p.selection); add("VisualNOS", nil, p.selection)
  add("Search", p.bg, p.warning); add("IncSearch", p.bg, p.accent); add("CurSearch", p.bg, p.accent, { bold = true })
  add("MatchParen", p.accent, p.overlay, { bold = true }); add("Pmenu", p.fg, p.surface)
  add("PmenuSel", p.fg, p.selection, { bold = true }); add("PmenuSbar", nil, p.surface); add("PmenuThumb", nil, p.muted)
  add("StatusLine", p.fg, p.surface); add("StatusLineNC", p.muted, p.bg_alt)
  add("WinSeparator", p.border); add("VertSplit", p.border); add("TabLine", p.muted, p.bg_alt)
  add("TabLineSel", p.fg, p.surface, { bold = true }); add("TabLineFill", nil, p.bg)
  add("Title", p.accent, nil, { bold = true }); add("Directory", p.info); add("Question", p.success)
  add("MoreMsg", p.success); add("ModeMsg", p.fg_dim); add("WarningMsg", p.warning); add("ErrorMsg", p.error, nil, { bold = true })
  add("SpellBad", p.error, nil, { undercurl = true }); add("SpellCap", p.warning, nil, { undercurl = true })
  add("SpellLocal", p.info, nil, { undercurl = true }); add("SpellRare", p.accent, nil, { undercurl = true })
  add("Folded", p.muted, p.bg_alt); add("Conceal", p.muted); add("WildMenu", p.fg, p.selection)

  -- Traditional syntax groups
  add("Comment", p.muted, nil, { italic = true }); add("Constant", p.constant); add("String", p.string)
  add("Character", p.string); add("Number", p.number); add("Boolean", p.constant); add("Float", p.number)
  add("Identifier", p.variable); add("Function", p.func); add("Statement", p.keyword)
  add("Conditional", p.keyword); add("Repeat", p.keyword); add("Label", p.accent_alt)
  add("Operator", p.operator); add("Keyword", p.keyword); add("Exception", p.error)
  add("PreProc", p.accent_alt); add("Include", p.accent_alt); add("Define", p.accent_alt)
  add("Macro", p.accent_alt); add("PreCondit", p.accent_alt); add("Type", p.type)
  add("StorageClass", p.keyword); add("Structure", p.type); add("Typedef", p.type)
  add("Special", p.accent_alt); add("SpecialChar", p.regex); add("Tag", p.tag)
  add("Delimiter", p.punctuation); add("SpecialComment", p.muted, nil, { italic = true }); add("Debug", p.warning)
  add("Underlined", p.info, nil, { underline = true }); add("Ignore", p.subtle)
  add("Todo", p.warning, p.bg_alt, { bold = true })

  -- Vim's built-in Lua syntax uses luaFunc for calls; without this mapping it
  -- falls back to Identifier and looks like an ordinary variable.
  add("luaStatement", p.keyword); add("luaFunction", p.func); add("luaFunc", p.func)
  add("luaRepeat", p.keyword); add("luaCond", p.keyword); add("luaOperator", p.operator)
  add("luaConstant", p.constant); add("luaNumber", p.number); add("luaFloat", p.number)
  add("luaString", p.string); add("luaString2", p.string); add("luaStringDelimiter", p.string)
  add("luaCharacter", p.string); add("luaSpecial", p.regex); add("luaTable", p.type)
  add("luaBraces", p.punctuation); add("luaParen", p.punctuation); add("luaError", p.error)
  add("luaComment", p.muted, nil, { italic = true }); add("luaTodo", p.warning, p.bg_alt, { bold = true })

  -- Treesitter captures (including current and legacy capture spellings)
  add("@comment", p.muted, nil, { italic = true }); add("@comment.todo", p.warning, p.bg_alt, { bold = true })
  add("@string", p.string); add("@string.documentation", p.string, nil, { italic = true })
  add("@string.escape", p.regex); add("@string.special", p.regex); add("@character", p.string)
  add("@number", p.number); add("@boolean", p.constant); add("@float", p.number)
  add("@constant", p.constant); add("@constant.builtin", p.constant, nil, { italic = true })
  add("@function", p.func); add("@function.call", p.func); add("@function.builtin", p.func, nil, { italic = true })
  add("@function.method", p.func); add("@function.method.call", p.func); add("@constructor", p.type)
  add("@method", p.func); add("@parameter", p.parameter); add("@variable", p.variable)
  add("@variable.builtin", p.accent_alt, nil, { italic = true }); add("@property", p.property)
  add("@field", p.property); add("@attribute", p.accent_alt); add("@type", p.type)
  add("@type.builtin", p.type, nil, { italic = true }); add("@module", p.type)
  add("@namespace", p.type); add("@keyword", p.keyword); add("@keyword.function", p.keyword)
  add("@keyword.return", p.keyword); add("@keyword.operator", p.operator); add("@operator", p.operator)
  add("@punctuation.delimiter", p.punctuation); add("@punctuation.bracket", p.punctuation)
  add("@punctuation.special", p.accent_alt); add("@tag", p.tag); add("@tag.attribute", p.property)
  add("@tag.delimiter", p.punctuation); add("@markup.heading", p.accent, nil, { bold = true })
  add("@markup.strong", p.fg, nil, { bold = true }); add("@markup.italic", p.fg_dim, nil, { italic = true })
  add("@markup.link", p.info, nil, { underline = true }); add("@markup.raw", p.string)
  add("@diff.plus", p.success); add("@diff.minus", p.error); add("@diff.delta", p.warning)

  -- LSP semantic tokens and diagnostics
  add("@lsp.type.class", p.type); add("@lsp.type.enum", p.type); add("@lsp.type.interface", p.type)
  add("@lsp.type.struct", p.type); add("@lsp.type.type", p.type); add("@lsp.type.typeParameter", p.type)
  add("@lsp.type.function", p.func); add("@lsp.type.method", p.func); add("@lsp.type.macro", p.accent_alt)
  add("@lsp.type.parameter", p.parameter); add("@lsp.type.property", p.property); add("@lsp.type.variable", p.variable)
  add("DiagnosticError", p.error); add("DiagnosticWarn", p.warning); add("DiagnosticInfo", p.info)
  add("DiagnosticHint", p.hint); add("DiagnosticOk", p.success)
  add("DiagnosticUnderlineError", p.error, nil, { undercurl = true })
  add("DiagnosticUnderlineWarn", p.warning, nil, { undercurl = true })
  add("DiagnosticUnderlineInfo", p.info, nil, { undercurl = true })
  add("DiagnosticUnderlineHint", p.hint, nil, { undercurl = true })
  add("DiagnosticVirtualTextError", p.error, p.diff_delete); add("DiagnosticVirtualTextWarn", p.warning, p.bg_alt)
  add("DiagnosticVirtualTextInfo", p.info, p.bg_alt); add("DiagnosticVirtualTextHint", p.hint, p.bg_alt)
  add("DiagnosticSignError", p.error, p.bg); add("DiagnosticSignWarn", p.warning, p.bg)
  add("DiagnosticSignInfo", p.info, p.bg); add("DiagnosticSignHint", p.hint, p.bg)
  add("LspReferenceText", nil, p.selection); add("LspReferenceRead", nil, p.selection)
  add("LspReferenceWrite", nil, p.selection, { underline = true }); add("LspCodeLens", p.muted)
  add("LspInlayHint", p.muted, p.bg_alt); add("LspInfoBorder", p.border)

  -- Diff, version control, and common plugin surfaces
  add("DiffAdd", p.success, p.diff_add); add("DiffChange", p.warning, p.diff_change)
  add("DiffDelete", p.error, p.diff_delete); add("DiffText", p.fg, p.diff_change, { bold = true })
  add("GitSignsAdd", p.success); add("GitSignsChange", p.warning); add("GitSignsDelete", p.error)
  add("TelescopeNormal", p.fg, p.bg_alt); add("TelescopeBorder", p.border, p.bg_alt)
  add("TelescopeSelection", p.fg, p.selection); add("TelescopeMatching", p.accent, nil, { bold = true })
  add("BlinkCmpMenu", p.fg, p.bg_alt); add("BlinkCmpMenuBorder", p.border, p.bg_alt)
  add("BlinkCmpMenuSelection", p.fg, p.selection); add("BlinkCmpLabelMatch", p.accent, nil, { bold = true })
  add("NeoTreeNormal", p.fg, p.bg_alt); add("NeoTreeNormalNC", p.fg_dim, p.bg_alt)
  add("NeoTreeDirectoryIcon", p.info); add("NeoTreeDirectoryName", p.type)
  add("WhichKey", p.accent); add("WhichKeyGroup", p.info); add("WhichKeyDesc", p.fg)
  add("WhichKeySeparator", p.muted); add("WhichKeyFloat", p.fg, p.bg_alt); add("WhichKeyBorder", p.border, p.bg_alt)
  for _, section in ipairs({ "normal", "insert", "visual", "replace", "command", "terminal" }) do
    local colors = { normal = p.info, insert = p.success, visual = p.accent, replace = p.error, command = p.warning, terminal = p.type }
    add("lualine_" .. section .. "_a", p.bg, colors[section], { bold = true })
    add("lualine_" .. section .. "_b", p.fg, p.surface); add("lualine_" .. section .. "_c", p.fg_dim, p.bg_alt)
  end
  return h
end

function M.apply(palette, overrides, terminal)
  local all = groups(palette)
  for name, spec in pairs(overrides or {}) do all[name] = spec end
  for name, spec in pairs(all) do vim.api.nvim_set_hl(0, name, spec) end
  local p = palette
  if terminal ~= false then
    vim.g.terminal_color_0 = p.bg; vim.g.terminal_color_1 = p.error
    vim.g.terminal_color_2 = p.success; vim.g.terminal_color_3 = p.warning
    vim.g.terminal_color_4 = p.info; vim.g.terminal_color_5 = p.accent
    vim.g.terminal_color_6 = p.accent_alt; vim.g.terminal_color_7 = p.fg_dim
    vim.g.terminal_color_8 = p.subtle; vim.g.terminal_color_9 = p.error
    vim.g.terminal_color_10 = p.success; vim.g.terminal_color_11 = p.warning
    vim.g.terminal_color_12 = p.info; vim.g.terminal_color_13 = p.accent
    vim.g.terminal_color_14 = p.accent_alt; vim.g.terminal_color_15 = p.fg
  end
end

M.groups = groups
return M
