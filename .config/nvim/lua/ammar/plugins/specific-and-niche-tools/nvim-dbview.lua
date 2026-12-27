local venv_python = vim.fn.stdpath("data") .. "/dbview-venv/bin/python"

return {
	"Spelis/nvim-dbview",
	main = "dbview",
	build = function()
		local root = vim.fn.stdpath("data") .. "/dbview-venv"
		local python = root .. "/bin/python"
		if vim.fn.executable(python) ~= 1 then
			vim.fn.system({ "uv", "venv", root })
		end
		vim.fn.system({ "uv", "pip", "install", "--python", python, "sqlalchemy" })
	end,
	opts = {
		python_path = venv_python,
		exec_key = "<C-x>",
	},
	config = function(_, opts)
		local dbview = require("dbview")
		dbview.setup(opts)

		-- BufReadPost lets Neovim load the SQLite bytes into the buffer first.
		-- That read is the gibberish. BufReadCmd skips it and opens the SQL view.
		vim.api.nvim_create_autocmd("BufReadCmd", {
			pattern = "*.db",
			callback = function(args)
				dbview.open(args.file, false)
				vim.api.nvim_buf_set_lines(0, 0, -1, false, { ".tables" })
				local ok, err = pcall(dbview.exec)
				if not ok then
					vim.notify("dbview: " .. tostring(err), vim.log.levels.ERROR)
				end
			end,
		})
	end,
}
