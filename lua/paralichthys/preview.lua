local M = {}

function M.open()
  local examples = {
    { "java", {
      "// Java · semantic roles", "public final class Weather {",
      "  private static final double HUMIDITY = 0.82;",
      "  public String forecast(String place) {",
      '    return "Rain over " + place; // comments stay quiet', "  }", "}",
    } },
    { "python", {
      "# Python · semantic roles", "class Garden:",
      "    def __init__(self, name: str) -> None:",
      '        self.name = name or "Moss"',
      "    def freshen(self, amount: float = 1.0) -> float:",
      '        return round(amount * 0.75, 2)  # calls and numbers',
    } },
    { "javascript", {
      "// JavaScript · semantic roles", "const forecast = (place = 'garden') => {",
      '  const rain = { amount: 0.75, kind: "soft" };',
      '  return `${place}: ${rain.kind} rain`; // template strings',
      "};", "console.log(forecast());",
    } },
    { "typescript", {
      "// TypeScript · semantic roles", "interface Forecast {",
      "  place: string; amount: number;", "}",
      "const describe = (forecast: Forecast): string =>",
      '  `${forecast.place}: ${forecast.amount}`;',
    } },
    { "lua", {
      "-- Lua · semantic roles", "local M = {}", "local function greet(name)",
      '  local message = string.format("hello, %s", name or "rain")',
      "  return message, { fresh = true, amount = 0.75 }", "end", "return M",
    } },
    { "go", {
      "// Go · semantic roles", "package garden", "import \"fmt\"", "",
      "type Forecast struct {", "    Place string", "    Amount float64", "}",
      'func (f Forecast) String() string {',
      '    return fmt.Sprintf("%s: %.2f", f.Place, f.Amount)', "}",
    } },
    { "rust", {
      "// Rust · semantic roles", "struct Forecast {", "    place: String,", "    amount: f64,", "}",
      "impl Forecast {", "    fn describe(&self) -> String {",
      '        format!("{}: {:.2}", self.place, self.amount)', "    }", "}",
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
