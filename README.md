# paralichthys.nvim

A collection of carefully crafted colorschemes for comfortable long-term coding.

`paralichthys.nvim` includes one low-saturation light theme and three distinct dark themes. They share consistent syntax roles and a native Neovim highlight engine, while each keeps its own palette and atmosphere.

| Theme | Character | Palette direction |
| --- | --- | --- |
| **paralux** | Modern, refined, luminous | Mist white, midnight-blue text, lavender, muted cyan |
| **patina** | Warm, organic, timeless | Dark olive, aged copper, sage, verdigris |
| **penumbra** | Minimal, atmospheric, restrained | Charcoal, dusty violet, muted blue, ash |
| **petrichor** | Natural, calm, refreshing | Rainy slate, moss, earth, misty blue-gray |

Paralux is the light theme; patina, penumbra, and petrichor are dark themes. All provide editor UI, classic syntax, Treesitter captures, LSP semantic tokens, diagnostics, terminal colors, and highlights for Telescope, Blink.cmp, Snacks Explorer, Neo-tree, NvimTree, Lualine, and Which-key. Optional plugin highlight names are harmless when those plugins are absent.

## Theme colors

The swatches show each theme's background, foreground, and main syntax colors. Petrichor's code colors use its syntax-specific palette.

![Color swatches for paralux, patina, penumbra, and petrichor](assets/theme-palettes.svg)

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
