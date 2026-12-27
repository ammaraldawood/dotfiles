return {
	"nvim-lualine/lualine.nvim",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	config = function()
		local lualine = require("lualine")
		local lazy_status = require("lazy.status") -- to configure lazy pending updates count

		-- Technical Equidistant Palette
		local colors = {
			bg = "#141414",
			bg_light = "#1f1f1f",
			bg_mid = "#333333",
			comment = "#5c5c5c",
			fg = "#e6e6e6",
			white = "#ffffff",

			red = "#ff3333",
			orange = "#ff8800",
			yellow = "#ffff33",
			green = "#33ff33",
			cyan = "#33ffff",
			blue = "#3377ff",
			magenta = "#cc33ff",
		}

		local function visual_mode_color()
			local mode = vim.fn.mode(1)
			local byte = string.byte(mode, 1)
			local head = mode:sub(1, 1)
			if byte == 22 or byte == 19 then
				return { bg = colors.cyan, fg = colors.bg, gui = "bold" }
			elseif head == "V" or head == "S" then
				return { bg = colors.orange, fg = colors.bg, gui = "bold" }
			end
			return { bg = colors.magenta, fg = colors.bg, gui = "bold" }
		end

		local my_lualine_theme = {
			normal = {
				a = { bg = colors.blue, fg = colors.bg, gui = "bold" },
				b = { bg = colors.bg_mid, fg = colors.fg },
				c = { bg = colors.bg_light, fg = colors.fg },
			},
			insert = {
				a = { bg = colors.green, fg = colors.bg, gui = "bold" },
				b = { bg = colors.bg_mid, fg = colors.fg },
				c = { bg = colors.bg_light, fg = colors.fg },
			},
			visual = {
				a = visual_mode_color,
				b = { bg = colors.bg_mid, fg = colors.fg },
				c = { bg = colors.bg_light, fg = colors.fg },
			},
			command = {
				a = { bg = colors.yellow, fg = colors.bg, gui = "bold" },
				b = { bg = colors.bg_mid, fg = colors.fg },
				c = { bg = colors.bg_light, fg = colors.fg },
			},
			replace = {
				a = { bg = colors.red, fg = colors.bg, gui = "bold" },
				b = { bg = colors.bg_mid, fg = colors.fg },
				c = { bg = colors.bg_light, fg = colors.fg },
			},
			inactive = {
				a = { bg = colors.bg_light, fg = colors.comment, gui = "bold" },
				b = { bg = colors.bg_light, fg = colors.comment },
				c = { bg = colors.bg, fg = colors.comment },
			},
		}

		-- configure lualine with modified theme
		lualine.setup({
			options = {
				theme = my_lualine_theme,
			},
			sections = {
				lualine_x = {
					{
						lazy_status.updates,
						cond = lazy_status.has_updates,
						color = { fg = colors.orange }, -- Makes pending updates pop
					},
					{ "encoding" },
					{ "fileformat", symbols = { unix = "" } },
					{ "filetype" },
				},
			},
		})
	end,
}
