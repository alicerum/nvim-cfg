-- gayfox colorscheme for Neovim
-- A pastel orange-pink theme inspired by foxes and lesbian pride colors
-- Warm charcoal background with sunset-inspired highlights

local M = {}

-- Color palette
local colors = {
  -- Background (warm charcoal with brown undertones)
  bg0 = "#1A1614",
  bg1 = "#221D1A",
  bg2 = "#2D2622",
  bg3 = "#3A322C",
  bg4 = "#4A4139",

  -- Foreground (soft creams)
  fg0 = "#F5E6D3",
  fg1 = "#E8D5C4",
  fg2 = "#D4C4B5",

  -- Orange family (primary accents)
  orange0 = "#FFD4A3",
  orange1 = "#FF9E7D",
  orange2 = "#FF7F7F",
  orange3 = "#E87A5D",
  orange4 = "#C96A54",

  -- Pink family (secondary highlights)
  pink0 = "#FFC0CB",
  pink1 = "#FFB6C1",
  pink2 = "#FF69B4",
  pink3 = "#DB7093",
  pink4 = "#B76E79",

  -- Additional useful colors
  yellow = "#F4D03F",
  green = "#82E0AA",
  cyan = "#85C1E9",
  purple = "#D7BDE2",
  red = "#F1948A",
}

-- Helper function to set highlight groups
local function highlight(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

function M.setup()
  -- Reset colors
  vim.cmd("highlight clear")
  if vim.fn.exists("syntax_on") then
    vim.cmd("syntax reset")
  end

  vim.g.colors_name = "gayfox"
  vim.opt.termguicolors = true

  -- Editor highlight groups
  highlight("Normal", { fg = colors.fg0, bg = colors.bg0 })
  highlight("NormalFloat", { fg = colors.fg0, bg = colors.bg1 })
  highlight("NormalNC", { fg = colors.fg1, bg = colors.bg0 })

  -- Cursor
  highlight("Cursor", { fg = colors.bg0, bg = colors.orange1 })
  highlight("CursorLine", { bg = colors.bg1 })
  highlight("CursorColumn", { bg = colors.bg1 })
  highlight("CursorLineNr", { fg = colors.orange1, bg = colors.bg1, bold = true })
  highlight("LineNr", { fg = colors.fg2, bg = colors.bg0 })

  -- Selection
  highlight("Visual", { bg = colors.bg2 })
  highlight("VisualNOS", { bg = colors.bg2 })
  highlight("Search", { fg = colors.bg0, bg = colors.pink2 })
  highlight("IncSearch", { fg = colors.bg0, bg = colors.orange1 })
  highlight("CurSearch", { fg = colors.bg0, bg = colors.pink2 })
  highlight("MatchParen", { fg = colors.orange2, bg = colors.bg2, bold = true })

  -- UI Elements
  highlight("StatusLine", { fg = colors.fg0, bg = colors.bg2 })
  highlight("StatusLineNC", { fg = colors.fg1, bg = colors.bg1 })
  highlight("WinBar", { fg = colors.fg0, bg = colors.bg1 })
  highlight("WinBarNC", { fg = colors.fg1, bg = colors.bg0 })
  highlight("TabLine", { fg = colors.fg1, bg = colors.bg1 })
  highlight("TabLineFill", { bg = colors.bg0 })
  highlight("TabLineSel", { fg = colors.bg0, bg = colors.orange1, bold = true })
  highlight("WinSeparator", { fg = colors.bg3 })
  highlight("VertSplit", { fg = colors.bg3 })
  highlight("FloatBorder", { fg = colors.orange3, bg = colors.bg1 })
  highlight("FloatTitle", { fg = colors.orange0, bg = colors.bg1, bold = true })

  -- Signs and columns
  highlight("SignColumn", { bg = colors.bg0 })
  highlight("FoldColumn", { fg = colors.fg2, bg = colors.bg0 })
  highlight("Folded", { fg = colors.fg2, bg = colors.bg1 })
  highlight("ColorColumn", { bg = colors.bg1 })

  -- Syntax highlighting
  highlight("Comment", { fg = colors.fg2, italic = true })
  highlight("String", { fg = colors.orange0 })
  highlight("Character", { fg = colors.orange0 })
  highlight("Number", { fg = colors.orange3 })
  highlight("Boolean", { fg = colors.orange3 })
  highlight("Float", { fg = colors.orange3 })

  highlight("Identifier", { fg = colors.fg0 })
  highlight("Function", { fg = colors.orange1 })

  highlight("Statement", { fg = colors.pink0 })
  highlight("Conditional", { fg = colors.pink0 })
  highlight("Repeat", { fg = colors.pink0 })
  highlight("Label", { fg = colors.pink0 })
  highlight("Operator", { fg = colors.pink1 })
  highlight("Keyword", { fg = colors.pink0 })
  highlight("Exception", { fg = colors.pink2 })

  highlight("PreProc", { fg = colors.pink3 })
  highlight("Include", { fg = colors.pink3 })
  highlight("Define", { fg = colors.pink3 })
  highlight("Macro", { fg = colors.pink3 })
  highlight("PreCondit", { fg = colors.pink3 })

  highlight("Type", { fg = colors.orange2 })
  highlight("StorageClass", { fg = colors.orange2 })
  highlight("Structure", { fg = colors.orange2 })
  highlight("Typedef", { fg = colors.orange2 })

  highlight("Special", { fg = colors.pink2 })
  highlight("SpecialChar", { fg = colors.pink2 })
  highlight("Tag", { fg = colors.orange1 })
  highlight("Delimiter", { fg = colors.pink1 })
  highlight("SpecialComment", { fg = colors.orange3, italic = true })
  highlight("Debug", { fg = colors.red })
  highlight("Underlined", { fg = colors.cyan, underline = true })
  highlight("Ignore", { fg = colors.fg2 })
  highlight("Error", { fg = colors.red, bold = true })
  highlight("Todo", { fg = colors.bg0, bg = colors.orange1, bold = true })

  -- Diagnostics
  highlight("DiagnosticError", { fg = colors.red })
  highlight("DiagnosticWarn", { fg = colors.orange2 })
  highlight("DiagnosticInfo", { fg = colors.cyan })
  highlight("DiagnosticHint", { fg = colors.purple })
  highlight("DiagnosticOk", { fg = colors.green })

  highlight("DiagnosticVirtualTextError", { fg = colors.red, bg = colors.bg1 })
  highlight("DiagnosticVirtualTextWarn", { fg = colors.orange2, bg = colors.bg1 })
  highlight("DiagnosticVirtualTextInfo", { fg = colors.cyan, bg = colors.bg1 })
  highlight("DiagnosticVirtualTextHint", { fg = colors.purple, bg = colors.bg1 })

  highlight("DiagnosticUnderlineError", { sp = colors.red, undercurl = true })
  highlight("DiagnosticUnderlineWarn", { sp = colors.orange2, undercurl = true })
  highlight("DiagnosticUnderlineInfo", { sp = colors.cyan, undercurl = true })
  highlight("DiagnosticUnderlineHint", { sp = colors.purple, undercurl = true })

  highlight("DiagnosticSignError", { fg = colors.red, bg = colors.bg0 })
  highlight("DiagnosticSignWarn", { fg = colors.orange2, bg = colors.bg0 })
  highlight("DiagnosticSignInfo", { fg = colors.cyan, bg = colors.bg0 })
  highlight("DiagnosticSignHint", { fg = colors.purple, bg = colors.bg0 })

  -- LSP
  highlight("LspReferenceText", { bg = colors.bg2 })
  highlight("LspReferenceRead", { bg = colors.bg2 })
  highlight("LspReferenceWrite", { bg = colors.bg2 })

  -- Treesitter (modern syntax highlighting)
  highlight("@variable", { fg = colors.fg0 })
  highlight("@variable.builtin", { fg = colors.orange2 })
  highlight("@variable.parameter", { fg = colors.fg0 })
  highlight("@variable.member", { fg = colors.fg0 })

  highlight("@constant", { fg = colors.orange3 })
  highlight("@constant.builtin", { fg = colors.orange3 })
  highlight("@constant.macro", { fg = colors.orange3 })

  highlight("@module", { fg = colors.orange2 })
  highlight("@module.builtin", { fg = colors.orange2 })

  highlight("@label", { fg = colors.pink0 })
  highlight("@string", { fg = colors.orange0 })
  highlight("@string.documentation", { fg = colors.orange0, italic = true })
  highlight("@string.regexp", { fg = colors.pink2 })
  highlight("@string.escape", { fg = colors.pink2 })
  highlight("@string.special", { fg = colors.pink2 })
  highlight("@string.special.symbol", { fg = colors.pink2 })
  highlight("@string.special.url", { fg = colors.cyan, underline = true })

  highlight("@character", { fg = colors.orange0 })
  highlight("@character.special", { fg = colors.pink2 })

  highlight("@boolean", { fg = colors.orange3 })
  highlight("@number", { fg = colors.orange3 })
  highlight("@number.float", { fg = colors.orange3 })

  highlight("@type", { fg = colors.orange2 })
  highlight("@type.builtin", { fg = colors.orange2 })
  highlight("@type.definition", { fg = colors.orange2 })

  highlight("@attribute", { fg = colors.pink3 })
  highlight("@attribute.builtin", { fg = colors.pink3 })
  highlight("@property", { fg = colors.fg0 })

  highlight("@function", { fg = colors.orange1 })
  highlight("@function.builtin", { fg = colors.orange1 })
  highlight("@function.call", { fg = colors.orange1 })
  highlight("@function.macro", { fg = colors.orange1 })
  highlight("@function.method", { fg = colors.orange1 })
  highlight("@function.method.call", { fg = colors.orange1 })

  highlight("@constructor", { fg = colors.orange2 })
  highlight("@operator", { fg = colors.pink1 })

  highlight("@keyword", { fg = colors.pink0 })
  highlight("@keyword.coroutine", { fg = colors.pink0 })
  highlight("@keyword.function", { fg = colors.pink0 })
  highlight("@keyword.operator", { fg = colors.pink0 })
  highlight("@keyword.import", { fg = colors.pink3 })
  highlight("@keyword.type", { fg = colors.pink0 })
  highlight("@keyword.modifier", { fg = colors.pink0 })
  highlight("@keyword.repeat", { fg = colors.pink0 })
  highlight("@keyword.return", { fg = colors.pink0 })
  highlight("@keyword.debug", { fg = colors.pink2 })
  highlight("@keyword.exception", { fg = colors.pink2 })
  highlight("@keyword.conditional", { fg = colors.pink0 })
  highlight("@keyword.conditional.ternary", { fg = colors.pink0 })
  highlight("@keyword.directive", { fg = colors.pink3 })
  highlight("@keyword.directive.define", { fg = colors.pink3 })

  highlight("@punctuation", { fg = colors.pink1 })
  highlight("@punctuation.delimiter", { fg = colors.pink1 })
  highlight("@punctuation.bracket", { fg = colors.pink1 })
  highlight("@punctuation.special", { fg = colors.pink2 })

  highlight("@comment", { fg = colors.fg2, italic = true })
  highlight("@comment.documentation", { fg = colors.orange3, italic = true })

  highlight("@tag", { fg = colors.orange1 })
  highlight("@tag.attribute", { fg = colors.orange0 })
  highlight("@tag.delimiter", { fg = colors.pink1 })

  -- Diff highlighting
  highlight("DiffAdd", { fg = colors.green, bg = colors.bg0 })
  highlight("DiffChange", { fg = colors.yellow, bg = colors.bg0 })
  highlight("DiffDelete", { fg = colors.red, bg = colors.bg0 })
  highlight("DiffText", { fg = colors.cyan, bg = colors.bg0, bold = true })

  highlight("Added", { fg = colors.green })
  highlight("Removed", { fg = colors.red })
  highlight("Changed", { fg = colors.yellow })

  -- Git signs
  highlight("GitSignsAdd", { fg = colors.green, bg = colors.bg0 })
  highlight("GitSignsChange", { fg = colors.yellow, bg = colors.bg0 })
  highlight("GitSignsDelete", { fg = colors.red, bg = colors.bg0 })
  highlight("GitSignsAddNr", { fg = colors.green, bg = colors.bg0 })
  highlight("GitSignsChangeNr", { fg = colors.yellow, bg = colors.bg0 })
  highlight("GitSignsDeleteNr", { fg = colors.red, bg = colors.bg0 })

  -- Telescope
  highlight("TelescopeNormal", { fg = colors.fg0, bg = colors.bg0 })
  highlight("TelescopeBorder", { fg = colors.orange3, bg = colors.bg0 })
  highlight("TelescopePromptBorder", { fg = colors.pink2, bg = colors.bg0 })
  highlight("TelescopeResultsBorder", { fg = colors.orange3, bg = colors.bg0 })
  highlight("TelescopePreviewBorder", { fg = colors.orange3, bg = colors.bg0 })
  highlight("TelescopeSelection", { fg = colors.bg0, bg = colors.orange1 })
  highlight("TelescopeSelectionCaret", { fg = colors.orange1, bg = colors.bg1 })
  highlight("TelescopeMultiSelection", { fg = colors.pink2 })
  highlight("TelescopePromptPrefix", { fg = colors.pink2 })
  highlight("TelescopeMatching", { fg = colors.pink2, bold = true })

  -- Which-key
  highlight("WhichKey", { fg = colors.orange1 })
  highlight("WhichKeyGroup", { fg = colors.pink0 })
  highlight("WhichKeySeparator", { fg = colors.fg2 })
  highlight("WhichKeyDesc", { fg = colors.fg0 })
  highlight("WhichKeyValue", { fg = colors.orange2 })

  -- Notify
  highlight("NotifyERRORBorder", { fg = colors.red })
  highlight("NotifyWARNBorder", { fg = colors.orange2 })
  highlight("NotifyINFOBorder", { fg = colors.cyan })
  highlight("NotifyDEBUGBorder", { fg = colors.fg2 })
  highlight("NotifyTRACEBorder", { fg = colors.purple })
  highlight("NotifyERRORIcon", { fg = colors.red })
  highlight("NotifyWARNIcon", { fg = colors.orange2 })
  highlight("NotifyINFOIcon", { fg = colors.cyan })
  highlight("NotifyDEBUGIcon", { fg = colors.fg2 })
  highlight("NotifyTRACEIcon", { fg = colors.purple })
  highlight("NotifyERRORTitle", { fg = colors.red })
  highlight("NotifyWARNTitle", { fg = colors.orange2 })
  highlight("NotifyINFOTitle", { fg = colors.cyan })
  highlight("NotifyDEBUGTitle", { fg = colors.fg2 })
  highlight("NotifyTRACETitle", { fg = colors.purple })

  -- Indent blankline
  highlight("IblIndent", { fg = colors.bg3 })
  highlight("IblScope", { fg = colors.orange3 })
  highlight("IblWhitespace", { fg = colors.bg3 })

  -- Cmp (completion)
  highlight("CmpItemAbbr", { fg = colors.fg0 })
  highlight("CmpItemAbbrDeprecated", { fg = colors.fg2, strikethrough = true })
  highlight("CmpItemAbbrMatch", { fg = colors.pink2, bold = true })
  highlight("CmpItemAbbrMatchFuzzy", { fg = colors.pink2, bold = true })
  highlight("CmpItemMenu", { fg = colors.fg2 })
  highlight("CmpItemKind", { fg = colors.orange2 })
  highlight("CmpItemKindText", { fg = colors.fg0 })
  highlight("CmpItemKindMethod", { fg = colors.orange1 })
  highlight("CmpItemKindFunction", { fg = colors.orange1 })
  highlight("CmpItemKindConstructor", { fg = colors.orange2 })
  highlight("CmpItemKindField", { fg = colors.fg0 })
  highlight("CmpItemKindVariable", { fg = colors.fg0 })
  highlight("CmpItemKindClass", { fg = colors.orange2 })
  highlight("CmpItemKindInterface", { fg = colors.orange2 })
  highlight("CmpItemKindModule", { fg = colors.orange2 })
  highlight("CmpItemKindProperty", { fg = colors.fg0 })
  highlight("CmpItemKindUnit", { fg = colors.orange3 })
  highlight("CmpItemKindValue", { fg = colors.orange3 })
  highlight("CmpItemKindEnum", { fg = colors.orange2 })
  highlight("CmpItemKindKeyword", { fg = colors.pink0 })
  highlight("CmpItemKindSnippet", { fg = colors.pink2 })
  highlight("CmpItemKindColor", { fg = colors.pink2 })
  highlight("CmpItemKindFile", { fg = colors.orange1 })
  highlight("CmpItemKindReference", { fg = colors.pink3 })
  highlight("CmpItemKindFolder", { fg = colors.orange1 })
  highlight("CmpItemKindEnumMember", { fg = colors.orange3 })
  highlight("CmpItemKindConstant", { fg = colors.orange3 })
  highlight("CmpItemKindStruct", { fg = colors.orange2 })
  highlight("CmpItemKindEvent", { fg = colors.pink2 })
  highlight("CmpItemKindOperator", { fg = colors.pink1 })
  highlight("CmpItemKindTypeParameter", { fg = colors.orange2 })

  -- Mason
  highlight("MasonNormal", { fg = colors.fg0, bg = colors.bg0 })
  highlight("MasonHeader", { fg = colors.bg0, bg = colors.orange1, bold = true })
  highlight("MasonHighlight", { fg = colors.pink2 })
  highlight("MasonHighlightBlock", { fg = colors.bg0, bg = colors.pink2 })
  highlight("MasonHighlightBlockBold", { fg = colors.bg0, bg = colors.pink2, bold = true })
  highlight("MasonMuted", { fg = colors.fg2 })
  highlight("MasonMutedBlock", { fg = colors.fg0, bg = colors.bg2 })

  -- Oil
  highlight("OilDir", { fg = colors.orange1 })
  highlight("OilDirIcon", { fg = colors.orange2 })
  highlight("OilFile", { fg = colors.fg0 })
  highlight("OilHidden", { fg = colors.fg2 })
  highlight("OilLink", { fg = colors.cyan })
  highlight("OilLinkTarget", { fg = colors.purple })
  highlight("OilSocket", { fg = colors.pink2 })
  highlight("OilCreate", { fg = colors.green })
  highlight("OilDelete", { fg = colors.red })
  highlight("OilMove", { fg = colors.yellow })
  highlight("OilCopy", { fg = colors.cyan })
  highlight("OilChange", { fg = colors.orange2 })
  highlight("OilPermissionNone", { fg = colors.fg2 })
  highlight("OilPermissionRead", { fg = colors.yellow })
  highlight("OilPermissionWrite", { fg = colors.red })
  highlight("OilPermissionExecute", { fg = colors.green })

  -- Pmenu (popup menu)
  highlight("Pmenu", { fg = colors.fg0, bg = colors.bg1 })
  highlight("PmenuSel", { fg = colors.bg0, bg = colors.orange1 })
  highlight("PmenuSbar", { bg = colors.bg2 })
  highlight("PmenuThumb", { bg = colors.orange3 })

  -- Wild menu
  highlight("WildMenu", { fg = colors.bg0, bg = colors.orange1 })

  -- Messages
  highlight("ErrorMsg", { fg = colors.red, bold = true })
  highlight("WarningMsg", { fg = colors.orange2, bold = true })
  highlight("ModeMsg", { fg = colors.fg0 })
  highlight("MoreMsg", { fg = colors.green })
  highlight("Question", { fg = colors.pink2 })

  -- Spelling
  highlight("SpellBad", { sp = colors.red, undercurl = true })
  highlight("SpellCap", { sp = colors.yellow, undercurl = true })
  highlight("SpellRare", { sp = colors.purple, undercurl = true })
  highlight("SpellLocal", { sp = colors.cyan, undercurl = true })

  -- Quickfix
  highlight("QuickFixLine", { bg = colors.bg2 })
  highlight("qfFileName", { fg = colors.orange1 })
  highlight("qfLineNr", { fg = colors.fg2 })

  -- Terminal colors (optional)
  vim.g.terminal_color_0 = colors.bg0
  vim.g.terminal_color_1 = colors.red
  vim.g.terminal_color_2 = colors.green
  vim.g.terminal_color_3 = colors.orange2
  vim.g.terminal_color_4 = colors.cyan
  vim.g.terminal_color_5 = colors.pink3
  vim.g.terminal_color_6 = colors.cyan
  vim.g.terminal_color_7 = colors.fg0
  vim.g.terminal_color_8 = colors.bg4
  vim.g.terminal_color_9 = colors.orange2
  vim.g.terminal_color_10 = colors.green
  vim.g.terminal_color_11 = colors.yellow
  vim.g.terminal_color_12 = colors.cyan
  vim.g.terminal_color_13 = colors.pink2
  vim.g.terminal_color_14 = colors.cyan
  vim.g.terminal_color_15 = colors.fg0
end

-- Auto-load when the file is sourced
M.setup()

return M
