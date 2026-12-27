-- Loaded after require("ammar.lazy") from the root init.lua.
local adapter_path = vim.fn.expand("~/github/rexplain/adapters/nvim")

if vim.fn.isdirectory(adapter_path) ~= 1 then
  vim.notify("Rexplain Neovim adapter not found: " .. adapter_path, vim.log.levels.ERROR)
  return
end

vim.opt.runtimepath:append(adapter_path)

require("rexplain").setup({
  command = { vim.fn.expand("~/.local/bin/rexplain") },
  keymap = "<F13>",
})
