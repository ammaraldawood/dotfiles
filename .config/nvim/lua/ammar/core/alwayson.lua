-- === [1] Runtime State & Socket Contract ===

local uv = vim.uv or vim.loop
if not uv or type(uv.new_pipe) ~= "function" then
  return
end

local sock_path = (vim.env.HOME or "") .. "/Library/Caches/AlwaysOn/mode.sock"
if sock_path == "/Library/Caches/AlwaysOn/mode.sock" then
  return
end

local pid = uv.os_getpid()
local rex_pane = vim.env.REX_BLOCK
if rex_pane == "" then
  rex_pane = nil
end

local state = {
  focused = true,
  exited = false,
  last_mode = nil,
  last_focused = nil,
}

-- === [2] Pure Mode Normalization ===

local function normalize_mode(raw)
  if type(raw) ~= "string" or raw == "" then
    return nil
  end
  local byte = string.byte(raw, 1)
  if byte == 22 or raw:sub(1, 2) == "^V" then
    return "visual-block"
  end
  local head = raw:sub(1, 1)
  if head == "i" or raw == "t" then
    return "insert"
  elseif head == "V" or head == "S" then
    return "visual-line"
  elseif head == "v" or head == "s" then
    return "visual"
  elseif byte == 19 then
    return "visual-block"
  elseif head == "R" then
    return "replace"
  elseif head == "c" or raw == "rm" or raw == "r?" then
    return "command"
  elseif head == "n" or head == "r" then
    return "normal"
  end
  return nil
end

-- === [3] Non-Blocking Socket Transport ===

local function has_interactive_ui()
  return #vim.api.nvim_list_uis() > 0 or vim.env.ALWAYSON_SEND_HEADLESS == "1"
end

local function send_payload(payload, flush_ms)
  if not has_interactive_ui() then
    return
  end
  if not uv.fs_stat(sock_path) then
    return
  end

  local ok, encoded = pcall(vim.json.encode, payload)
  if not ok or type(encoded) ~= "string" then
    return
  end

  local pipe = uv.new_pipe(false)
  if not pipe then
    return
  end

  local done = false
  local function close_pipe()
    done = true
    if not pipe:is_closing() then
      pipe:close()
    end
  end

  pipe:connect(sock_path, function(connect_err)
    if connect_err then
      close_pipe()
      return
    end
    pipe:write(encoded .. "\n", function(write_err)
      if write_err then
        close_pipe()
        return
      end
      pipe:shutdown(close_pipe)
    end)
  end)

  if flush_ms and flush_ms > 0 then
    vim.wait(flush_ms, function()
      return done
    end, 2, false)
  end
end

local function publish_state(raw_mode)
  if state.exited then
    return
  end

  local mode = normalize_mode(raw_mode or vim.api.nvim_get_mode().mode)
  if not mode then
    return
  end

  if state.last_mode == mode and state.last_focused == state.focused then
    return
  end

  state.last_mode = mode
  state.last_focused = state.focused

  send_payload({
    source = "neovim",
    pid = pid,
    pane = rex_pane,
    mode = mode,
    focused = state.focused,
  }, nil)
end

-- === [4] Neovim Lifecycle & Mode Autocmds ===

local group = vim.api.nvim_create_augroup("AlwaysOnModeBridge", { clear = true })

vim.api.nvim_create_autocmd("VimEnter", {
  group = group,
  callback = function()
    state.exited = false
    state.focused = true
    publish_state()
  end,
})

vim.api.nvim_create_autocmd("ModeChanged", {
  group = group,
  pattern = "*:*",
  callback = function()
    local next_mode = vim.v.event and vim.v.event.new_mode or nil
    publish_state(next_mode)
  end,
})

vim.api.nvim_create_autocmd("FocusGained", {
  group = group,
  callback = function()
    state.focused = true
    publish_state()
  end,
})

vim.api.nvim_create_autocmd("FocusLost", {
  group = group,
  callback = function()
    state.focused = false
    publish_state()
  end,
})

vim.api.nvim_create_autocmd("VimLeavePre", {
  group = group,
  callback = function()
    if state.exited then
      return
    end
    state.exited = true
    send_payload({
      source = "neovim",
      pid = pid,
      pane = rex_pane,
      exited = true,
    }, 30)
  end,
})
