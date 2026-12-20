# paralichthys.nvim

A collection of carefully crafted colorschemes for comfortable long-term coding.

`paralichthys.nvim` includes one low-saturation light theme and three distinct dark themes. They share consistent syntax roles and a native Neovim highlight engine, while each keeps its own palette and atmosphere.

| Theme | Character | Palette direction |
| --- | --- | --- |
| **paralux** | Modern, refined, luminous | `BG` $\boxed{\color{#f2f5f8}{\text{mist white}}}$ `#f2f5f8` · $\color{#1e2b3b}{\text{midnight blue}}$ `#1e2b3b` · $\color{#6d5c94}{\text{lavender}}$ `#6d5c94` · $\color{#2f6688}{\text{sky blue}}$ `#2f6688` · $\color{#2f7164}{\text{aqua}}$ `#2f7164` |
| **patina** | Warm, organic, timeless | $\color{#20211d}{\text{dark olive}}$ `#20211d` · $\color{#c49a78}{\text{copper}}$ `#c49a78` · $\color{#a5b18c}{\text{sage}}$ `#a5b18c` · $\color{#86a99b}{\text{verdigris}}$ `#86a99b` |
| **penumbra** | Minimal, atmospheric, restrained | $\color{#191a20}{\text{charcoal}}$ `#191a20` · $\color{#b1a0c1}{\text{dusty violet}}$ `#b1a0c1` · $\color{#9aa8c5}{\text{periwinkle}}$ `#9aa8c5` · $\color{#c19a9f}{\text{muted rose}}$ `#c19a9f` |
| **petrichor** | Natural, calm, refreshing | $\color{#1b2021}{\text{rainy slate}}$ `#1b2021` · $\color{#a4b39a}{\text{moss}}$ `#a4b39a` · $\color{#80aec2}{\text{rain blue}}$ `#80aec2` · $\color{#c29e7d}{\text{earth}}$ `#c29e7d` · $\color{#85aaae}{\text{misty teal}}$ `#85aaae` |

Paralux is the light theme; patina, penumbra, and petrichor are dark themes. All provide editor UI, classic syntax, Treesitter captures, LSP semantic tokens, diagnostics, terminal colors, and highlights for Telescope, Blink.cmp, Snacks Explorer, Neo-tree, NvimTree, Lualine, and Which-key. Optional plugin highlight names are harmless when those plugins are absent.

## Theme Previews

<table>
  <tr>
    <th width="50%">Paralux · Light</th>
    <th width="50%">Patina · Dark</th>
  </tr>
  <tr>
    <td><img src="assets/paralux.png" alt="Paralux colorscheme preview"></td>
    <td><img src="assets/patina.png" alt="Patina colorscheme preview"></td>
  </tr>
  <tr>
    <th>Penumbra · Dark</th>
    <th>Petrichor · Dark</th>
  </tr>
  <tr>
    <td><img src="assets/penumbra.png" alt="Penumbra colorscheme preview"></td>
    <td><img src="assets/petrichor.png" alt="Petrichor colorscheme preview"></td>
  </tr>
</table>

## Install

With `lazy.nvim`:

```lua
{
  "paralichthys/paralichthys.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    vim.cmd.colorscheme("penumbra") -- paralux, patina, penumbra, or petrichor
  end,
}
```

For LazyVim, add the spec above as a plugin and set the selected theme in your options:

```lua
vim.cmd.colorscheme("petrichor")
```

Neovim true color is recommended (`termguicolors`); the theme does not change your terminal settings.

## Customize

Set palette values before loading by editing a palette module, or apply highlight overrides through the Lua API:

```lua
require("paralichthys").setup({
  overrides = {
    penumbra = {
      Normal = { fg = "#e0dfe7", bg = "#191a20" },
    },
  },
})
vim.cmd.colorscheme("penumbra")
```

An optional `on_colors(palette)` callback can adjust a theme's semantic palette before highlights are generated. `setup({ theme = "patina" })` loads a theme immediately. Per-theme highlight overrides are applied last.

## Preview and validate

Open a true-color Neovim terminal, then run:

```vim
:set termguicolors
:colorscheme paralux
:lua require("paralichthys.preview").open()
```

The command opens tabs with correctly assigned Java, Python, JavaScript, TypeScript, Lua, Go, and Rust filetypes. Repeat with `patina`, `penumbra`, and `petrichor` to compare the examples in the same editor. The preview uses Neovim's built-in syntax; Treesitter captures are defined and will be used when a parser and Treesitter integration are installed.

Run the automated headless suite with `make test`. It checks all four themes, key highlight coverage, terminal palette assignment, repeat loading, switching, overrides, and Java/Python/Lua filetype setup.

## License

MIT. See [LICENSE](LICENSE).
