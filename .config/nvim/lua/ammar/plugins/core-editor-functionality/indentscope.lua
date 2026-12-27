return {
	"nvim-mini/mini.indentscope",
	version = false,
	event = { "BufReadPre", "BufNewFile" },
	opts = function()
		local indentscope = require("mini.indentscope")

		return {
			symbol = "⡳",

			options = {
				try_as_border = true,
				indent_at_cursor = true,
			},

			animation = indentscope.gen_animation.quadratic({
				easing = "out",
				duration = 3000,
				unit = "total",
			}),

			mappings = {
				object_scope = "ii",
				object_scope_with_border = "ai",

				goto_top = "[i",
				goto_bottom = "]i",
			},
		}
	end,
	config = function(_, opts)
		require("mini.indentscope").setup(opts)

		local function set_highlight()
			vim.api.nvim_set_hl(0, "MiniIndentscopeSymbol", {
				fg = "#ffffff",
				bold = true,
				nocombine = true,
			})
			vim.api.nvim_set_hl(0, "MiniIndentscopeSymbolOff", {
				fg = "#000000",
				bold = true,
				nocombine = true,
			})
		end

		set_highlight()

		local group = vim.api.nvim_create_augroup("MiniIndentscopeOverrides", { clear = true })

		vim.api.nvim_create_autocmd("ColorScheme", {
			group = group,
			callback = set_highlight,
		})

		vim.api.nvim_create_autocmd("FileType", {
			group = group,
			pattern = {
				"alpha",
				"dashboard",
				"oil",
				"lazy",
				"mason",
				"help",
				"trouble",
				"telescope",
				"TelescopePrompt",
				"noice",
				"notify",
				"lspinfo",
				"toggleterm",
			},
			callback = function()
				vim.b.miniindentscope_disable = true
			end,
		})
	end,
}
