require("ammar.core")
require("ammar.lazy")
require("ammar.core.rexplain")

local py = vim.fn.exepath("python3")
if py ~= "" then
	vim.g.python3_host_prog = py
end
