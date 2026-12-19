local M = {}

function M.open()
  local examples = {
    { "java", {
      "// Java · semantic roles", "public final class Weather {",
      "  private static final double HUMIDITY = 0.82;",
      "  public String forecast(String place) {",
      '    return "Rain over " + place; // comment stays quiet', "  }", "}",
    } },
    { "python", {
      "# Python · semantic roles", "class Garden:",
      "    def __init__(self, name: str) -> None:",
      '        self.name = name or "Moss"',
      "    def freshen(self, amount: float = 1.0) -> float:", "        return amount * 0.75",
    } },
    { "lua", {
      "-- Lua · semantic roles", "local M = {}", "local function greet(name)",
      '  return string.format("hello, %s", name or "rain")', "end", "return M",
    } },
  }
  vim.cmd("syntax on")
  for _, example in ipairs(examples) do
    vim.cmd("tabnew")
    local buf = vim.api.nvim_get_current_buf()
    vim.api.nvim_buf_set_name(buf, "paralichthys-" .. example[1])
    vim.api.nvim_buf_set_lines(buf, 0, -1, false, example[2])
    vim.bo[buf].buftype = "nofile"
    vim.bo[buf].bufhidden = "wipe"
    vim.bo[buf].swapfile = false
    vim.bo[buf].filetype = example[1]
    vim.api.nvim_win_set_cursor(0, { 1, 0 })
  end
end

return M
