.PHONY: test preview

test:
	nvim --headless -u NONE -i NONE -c 'luafile tests/headless.lua' -c 'qa!'

preview:
	nvim -u NONE --cmd 'set rtp^=.' -c 'colorscheme penumbra' -c 'lua require("paralichthys.preview").open()'
