local M = {}

local function groups(p)
  local h = {}
  local code = setmetatable(p.syntax or {}, { __index = p })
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
  add("Cursor", p.cursor_text or p.bg, p.cursor or p.accent)
  add("lCursor", p.cursor_text or p.bg, p.cursor or p.accent)
  add("CursorIM", p.cursor_text or p.bg, p.cursor or p.accent)
  add("TermCursor", p.cursor_text or p.bg, p.cursor or p.accent)
  add("TermCursorNC", p.cursor_text or p.bg, p.muted)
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
  add("Comment", code.muted, nil, { italic = true }); add("Constant", code.constant); add("String", code.string)
  add("Character", code.string); add("Number", code.number); add("Boolean", code.constant); add("Float", code.number)
  add("Identifier", code.variable); add("Function", code.func); add("Statement", code.keyword)
  add("Conditional", code.keyword); add("Repeat", code.keyword); add("Label", code.accent_alt)
  add("Operator", code.operator); add("Keyword", code.keyword); add("Exception", p.error)
  add("PreProc", code.accent_alt); add("Include", code.accent_alt); add("Define", code.accent_alt)
  add("Macro", code.accent_alt); add("PreCondit", code.accent_alt); add("Type", code.type)
  add("StorageClass", code.keyword); add("Structure", code.type); add("Typedef", code.type)
  add("Special", code.accent_alt); add("SpecialChar", code.regex); add("Tag", code.tag)
  add("Delimiter", code.punctuation); add("SpecialComment", code.muted, nil, { italic = true }); add("Debug", p.warning)
  add("Underlined", p.info, nil, { underline = true }); add("Ignore", code.subtle)
  add("Todo", p.warning, p.bg_alt, { bold = true })

  -- Vim's built-in Lua syntax uses luaFunc for calls; without this mapping it
  -- falls back to Identifier and looks like an ordinary variable.
  add("luaStatement", code.keyword); add("luaFunction", code.func); add("luaFunc", code.func)
  add("luaRepeat", code.keyword); add("luaCond", code.keyword); add("luaOperator", code.operator)
  add("luaConstant", code.constant); add("luaNumber", code.number); add("luaFloat", code.number)
  add("luaString", code.string); add("luaString2", code.string); add("luaStringDelimiter", code.string)
  add("luaCharacter", code.string); add("luaSpecial", code.regex); add("luaTable", code.type)
  add("luaBraces", code.punctuation); add("luaParen", code.punctuation); add("luaError", p.error)
  add("luaComment", code.muted, nil, { italic = true }); add("luaTodo", p.warning, p.bg_alt, { bold = true })

  -- Treesitter captures (including current and legacy capture spellings)
  add("@comment", code.muted, nil, { italic = true }); add("@comment.todo", p.warning, p.bg_alt, { bold = true })
  add("@string", code.string); add("@string.documentation", code.string, nil, { italic = true })
  add("@string.escape", code.regex); add("@string.special", code.regex); add("@character", code.string)
  add("@number", code.number); add("@boolean", code.constant); add("@float", code.number)
  add("@constant", code.constant); add("@constant.builtin", code.constant, nil, { italic = true })
  add("@function", code.func); add("@function.call", code.func); add("@function.builtin", code.func, nil, { italic = true })
  add("@function.method", code.func); add("@function.method.call", code.func); add("@constructor", code.type)
  add("@method", code.func); add("@parameter", code.parameter); add("@variable", code.variable)
  add("@variable.builtin", code.accent_alt, nil, { italic = true }); add("@property", code.property)
  add("@field", code.property); add("@attribute", code.accent_alt); add("@type", code.type)
  add("@type.builtin", code.type, nil, { italic = true }); add("@module", code.type)
  add("@namespace", code.type); add("@keyword", code.keyword); add("@keyword.function", code.keyword)
  add("@keyword.return", code.keyword); add("@keyword.operator", code.operator); add("@operator", code.operator)
  add("@punctuation.delimiter", code.punctuation); add("@punctuation.bracket", code.punctuation)
  add("@punctuation.special", code.accent_alt); add("@tag", code.tag); add("@tag.attribute", code.property)
  add("@tag.delimiter", code.punctuation); add("@markup.heading", code.accent, nil, { bold = true })
  add("@markup.strong", code.fg, nil, { bold = true }); add("@markup.italic", code.fg_dim, nil, { italic = true })
  add("@markup.link", p.info, nil, { underline = true }); add("@markup.raw", code.string)
  add("@diff.plus", p.success); add("@diff.minus", p.error); add("@diff.delta", p.warning)

  -- LSP semantic tokens and diagnostics
  add("@lsp.type.class", code.type); add("@lsp.type.enum", code.type); add("@lsp.type.interface", code.type)
  add("@lsp.type.struct", code.type); add("@lsp.type.type", code.type); add("@lsp.type.typeParameter", code.type)
  add("@lsp.type.function", code.func); add("@lsp.type.method", code.func); add("@lsp.type.macro", code.accent_alt)
  add("@lsp.type.parameter", code.parameter); add("@lsp.type.property", code.property); add("@lsp.type.variable", code.variable)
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
  add("NeoTreeCursorLine", p.fg, p.selection); add("NeoTreeWinSeparator", p.border, p.bg_alt)
  add("NeoTreeCursor", p.fg, p.selection); add("NeoTreeCursorLineSign", p.success, p.selection)
  add("NeoTreeSignColumn", p.fg, p.bg_alt); add("NeoTreeStatusLine", p.fg, p.bg_alt)
  add("NeoTreeEndOfBuffer", p.subtle, p.bg_alt); add("NeoTreeDimText", p.muted, p.bg_alt)
  add("NeoTreeRootName", p.accent, p.bg_alt, { bold = true })
  add("NeoTreeDirectoryIcon", p.info); add("NeoTreeDirectoryName", p.type)
  add("NeoTreeFileName", p.fg); add("NeoTreeFileNameOpened", p.func, nil, { bold = true })
  add("NeoTreeFileIcon", p.fg_dim); add("NeoTreeFileExecutable", p.success); add("NeoTreeIndentMarker", p.border)
  add("NeoTreeExpander", p.muted); add("NeoTreeSymbolicLink", p.info)
  add("NeoTreeSymbolicLinkTarget", p.info); add("NeoTreeModified", p.warning)
  add("NeoTreeGitAdded", p.success); add("NeoTreeGitModified", p.warning)
  add("NeoTreeGitDeleted", p.error); add("NeoTreeGitConflict", p.error, nil, { bold = true })
  add("NeoTreeGitIgnored", p.muted); add("NeoTreeGitUntracked", p.muted); add("NeoTreeGitUnstaged", p.warning)
  add("NeoTreeTitleBar", p.fg, p.bg_alt, { bold = true })
  add("NeoTreeTabActive", p.fg, p.selection, { bold = true }); add("NeoTreeTabInactive", p.muted, p.bg_alt)
  add("NeoTreeTabSeparatorActive", p.border, p.selection); add("NeoTreeTabSeparatorInactive", p.border, p.bg_alt)
  add("NeoTreeFloatBorder", p.border, p.surface); add("NeoTreeFloatTitle", p.accent, p.surface, { bold = true })

  -- Snacks Explorer is rendered by Snacks Picker windows in current LazyVim setups.
  add("SnacksPicker", p.fg, p.bg_alt); add("SnacksPickerNormal", p.fg, p.bg_alt)
  add("SnacksPickerBorder", p.border, p.bg_alt); add("SnacksPickerTitle", p.accent, p.bg_alt, { bold = true })
  add("SnacksPickerFooter", p.accent, p.bg_alt); add("SnacksPickerTotals", p.muted, p.bg_alt)
  add("SnacksPickerInput", p.fg, p.bg_alt); add("SnacksPickerList", p.fg, p.bg_alt)
  add("SnacksPickerPreview", p.fg, p.bg_alt); add("SnacksPickerInputBorder", p.border, p.bg_alt)
  add("SnacksPickerListBorder", p.border, p.bg_alt); add("SnacksPickerPreviewBorder", p.border, p.bg_alt)
  add("SnacksPickerInputTitle", p.accent, p.bg_alt, { bold = true })
  add("SnacksPickerListTitle", p.accent, p.bg_alt, { bold = true })
  add("SnacksPickerPreviewTitle", p.accent, p.bg_alt, { bold = true })
  add("SnacksPickerInputCursorLine", nil, p.line); add("SnacksPickerListCursorLine", p.fg, p.selection)
  add("SnacksPickerMatch", p.accent, nil, { bold = true }); add("SnacksPickerSelected", p.info)
  add("SnacksPickerPrompt", p.accent_alt); add("SnacksPickerDir", p.type)
  add("SnacksPickerFile", p.fg); add("SnacksPickerPathHidden", p.muted)
  add("SnacksPickerPathIgnored", p.muted); add("SnacksPickerBufFlags", p.muted)
  add("SnacksPickerToggle", p.accent, p.line); add("SnacksPickerKeymapRhs", p.fg_dim)

  -- NvimTree is used by some LazyVim configurations as the Explorer provider.
  add("NvimTreeNormal", p.fg, p.bg_alt); add("NvimTreeNormalNC", p.fg_dim, p.bg_alt)
  add("NvimTreeEndOfBuffer", p.subtle, p.bg_alt); add("NvimTreeWinSeparator", p.border, p.bg_alt)
  add("NvimTreeCursorLine", p.fg, p.selection); add("NvimTreeCursorLineSign", p.success, p.selection)
  add("NvimTreeSignColumn", p.fg, p.bg_alt); add("NvimTreeStatusLine", p.fg, p.bg_alt)
  add("NvimTreeNormalFloat", p.fg, p.surface); add("NvimTreePopup", p.fg, p.surface)
  add("NvimTreePopupBorder", p.border, p.surface)
  add("NvimTreeRootFolder", p.accent, p.bg_alt, { bold = true }); add("NvimTreeFolderName", p.type, p.bg_alt)
  add("NvimTreeOpenedFolderName", p.func, p.bg_alt, { bold = true }); add("NvimTreeFolderIcon", p.info, p.bg_alt)
  add("NvimTreeIndentMarker", p.border); add("NvimTreeGitNew", p.success); add("NvimTreeGitDirty", p.warning)
  add("NvimTreeGitDeleted", p.error); add("NvimTreeGitStaged", p.success)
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
