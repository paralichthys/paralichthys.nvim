local M = {}
local names = { paralux = true, patina = true, penumbra = true, petrichor = true }

function M.load(name)
  name = name or "penumbra"
  assert(names[name], "unknown paralichthys theme: " .. tostring(name))
  local config = M.config or {}
  local source = require("paralichthys.palettes." .. name)
  local palette = {}
  for role, color in pairs(source) do palette[role] = color end
  local highlights = require("paralichthys.highlights")
  if config.on_colors then config.on_colors(palette) end
  highlights.apply(palette, config.overrides and config.overrides[name], config.terminal)
  vim.g.colors_name = name
  vim.o.background = config.background or "dark"
end

function M.setup(options)
  M.config = options or {}
  if M.config.theme then M.load(M.config.theme) end
end

function M.get_palette(name)
  assert(names[name], "unknown paralichthys theme: " .. tostring(name))
  return require("paralichthys.palettes." .. name)
end

return M
