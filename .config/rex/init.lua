-- === [1] Rexplain Integration ===

-- Rexplain: one physical shortcut, routed by the focused terminal process.
local rexplain_root = (os.getenv("HOME") or "") .. "/github/rexplain"
package.path = package.path .. ";" .. rexplain_root .. "/adapters/rex/?.lua"
require("rexplain")

-- === [2] Context-Aware Scrollback & Copy Mode Policy ===

local TERMINAL = "com.superlogical.terminal"

local CTRL_U_PASSTHROUGH = {
  nvim = true,
  vim = true,
  vi = true,
  view = true,
  vimdiff = true,
  nvimdiff = true,
  tmux = true,
  screen = true,
  atuin = true,
  fzf = true,
  less = true,
  more = true,
  man = true,
  lazygit = true,
  yazi = true,
  -- Preserve zsh's vi-mode backward-kill-line on primary screen; Shift+Cmd+Space enters Copy Mode.
  zsh = true,
}

local function normalize_proc_name(proc)
  if type(proc) ~= "table" then return nil end
  local raw = proc.name or proc.executable or proc.command or proc.path or proc.argv0
  if type(raw) ~= "string" then return nil end
  local trimmed = raw:gsub("^%s+", ""):gsub("%s+$", "")
  local head = trimmed:match("^([^%s]+)") or trimmed
  if head == "" then return nil end
  return (head:match("([^/]+)$") or head):lower()
end

local function should_forward_ctrl_u(modes, snapshot)
  if type(modes) ~= "table" then return true end
  if modes.screen == "alternate" then return true end
  if type(snapshot) ~= "table" then return false end

  local procs = { snapshot.foreground, snapshot.child }
  if type(snapshot.ancestors) == "table" then
    for _, anc in ipairs(snapshot.ancestors) do
      procs[#procs + 1] = anc
    end
  end

  for _, proc in ipairs(procs) do
    local name = normalize_proc_name(proc)
    if name and CTRL_U_PASSTHROUGH[name] then
      return true
    end
  end
  return false
end

-- === [3] Rex Actions & Key Bindings ===

rex.action{
  name = "smart_scroll_up",
  title = "Smart Scroll Up (Copy Mode or Forward Ctrl+U)",
  description = "Forward Ctrl+U to editors/TUIs on alternate screen, or enter Rex Copy Mode and scroll half-page up over shell/agent history.",
  category = "Pane",
  keywords = "scroll copy mode vim ctrl+u history",
  run = function()
    local modes_ok, modes = pcall(rex.block.call, TERMINAL, "modes", {})
    if not modes_ok or type(modes) ~= "table" then
      rex.client.queue("pane.send_key", { key = "ctrl+u" })
      return true
    end

    local snapshot = nil
    if modes.screen ~= "alternate" then
      local proc_ok, proc_res = pcall(rex.block.call, TERMINAL, "process", {})
      if proc_ok and type(proc_res) == "table" then
        snapshot = proc_res
      end
    end

    if should_forward_ctrl_u(modes, snapshot) then
      rex.client.queue("pane.send_key", { key = "ctrl+u" })
    else
      rex.client.queue("pane.copy_mode.enter")
      rex.client.queue("pane.copy_mode.move", { to = "half_page_up" })
    end
    return true
  end,
}

rex.bind("ctrl+u", "smart_scroll_up")
rex.bind("shift+cmd+space", "pane.copy_mode.enter")
