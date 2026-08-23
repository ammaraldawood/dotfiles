return {
	"nvim-mini/mini.base16",
	version = false,
	config = function()
		-- Grayscale / UI Colors
		local bg = "#141414"
		local bg_light = "#1f1f1f"
		local selection = "#333333"
		local comment = "#5c5c5c"
		local fg_dark = "#a6a6a6"
		local fg = "#e6e6e6"
		local fg_light = "#f0f0f0"
		local fg_white = "#ffffff"

		-- Equidistant Technical Syntax Colors
		local red = "#ff3333"
		local orange = "#ff8800"
		local yellow = "#ffff33"
		local green = "#33ff33"
		local cyan = "#33ffff"
		local blue = "#3377ff"
		local magenta = "#cc33ff"
		local pink = "#ff00aa"

		require("mini.base16").setup({
			palette = {
				base00 = bg, -- Background
				base01 = bg_light, -- Lighter Background (status bars, line numbers)
				base02 = selection, -- Selection Background
				base03 = comment, -- Comments, Invisibles
				base04 = fg_dark, -- Dark Foreground (punctuation, delimiters)
				base05 = fg, -- Default Foreground (standard text, standard variables)
				base06 = fg_light, -- Light Foreground
				base07 = fg_white, -- Lightest Foreground
				base08 = red, -- Variables, XML Tags, Errors
				base09 = orange, -- Integers, Booleans, Constants
				base0A = yellow, -- Classes, Structs, Types
				base0B = green, -- Strings, Inherited Classes, Markup Code
				base0C = cyan, -- Support, Regex, Escape Characters, Built-ins
				base0D = blue, -- Functions, Methods, Headings
				base0E = magenta, -- Keywords, Operators, Storage, Selectors
				base0F = pink, -- Deprecated, Exceptions, Embedded Tags
			},
		})
	end,
}
