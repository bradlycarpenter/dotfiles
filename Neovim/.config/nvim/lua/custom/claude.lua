local M = {}

local PORT_BASE, PORT_COUNT = 20000, 20000

local function is_free(port)
  local tcp = assert(vim.uv.new_tcp())
  local ok = tcp:bind('127.0.0.1', port) and tcp:listen(1, function() end)
  tcp:close()
  return ok ~= nil and ok ~= false
end

-- A running Claude reconnects by itself only if Neovim returns on the same port.
function M.port_range()
  local offset = tonumber(vim.fn.sha256(vim.fn.getcwd()):sub(1, 8), 16)
  for i = 0, 9 do
    local port = PORT_BASE + (offset + i) % PORT_COUNT
    if is_free(port) then return { min = port, max = port } end
  end
  return { min = 10000, max = 65535 }
end

local function run(argv)
  local ok, job = pcall(vim.system, argv, { text = true })
  if not ok then return '' end
  local result = job:wait(2000)
  return result.code == 0 and result.stdout or ''
end

---@type table<string, string|false>
local blocks = {}

---The Rex block that a connected Claude runs in, read from its REX_BLOCK.
local function block_of(client)
  if blocks[client.id] == nil then
    blocks[client.id] = false
    local peer = client.tcp_handle:getpeername()
    local pids = peer and run { 'lsof', '-nP', '-a', '-iTCP:' .. peer.port, '-sTCP:ESTABLISHED', '-Fp' } or ''
    for pid in pids:gmatch 'p(%d+)' do
      if tonumber(pid) ~= vim.fn.getpid() then blocks[client.id] = run({ 'ps', 'eww', '-o', 'command=', '-p', pid }):match '%sREX_BLOCK=(%S+)' or false end
    end
  end
  return blocks[client.id]
end

local function is_placed(block)
  local ok, result = pcall(vim.json.decode, run { 'rex', '--autostart=false', 'block', 'inspect', '-s', block, block, '--json' })
  return ok and result.block.placement == 'placed'
end

---The Claude that takes @ mentions: the pane while it is on screen, else the last one that connected from a tab.
---@return table? client
---@return string? tab_block nil when the pane is the target
local function target()
  local server = require('claudecode.server.init').state.server
  local pane = (_G.claudecode_pane_handles or {}).rex
  local pane_client, tab_client
  for _, client in pairs(server and server.clients or {}) do
    if client.state == 'connected' and client.handshake_complete then
      local block = block_of(client)
      if pane and block == pane then
        pane_client = client
      elseif block and (not tab_client or client.connected_at > tab_client.connected_at) then
        tab_client = client
      end
    end
  end
  if tab_client and not (pane and is_placed(pane)) then return tab_client, block_of(tab_client) end
  return pane_client
end

function M.provider()
  local rex = require 'claudecode.terminal.rex'
  if not rex.is_available() then return 'auto' end

  local provider = setmetatable({}, { __index = rex })

  function provider.open(cmd, env, config, focus)
    local _, tab = target()
    if not tab then return rex.open(cmd, env, config, focus) end
    if focus ~= false then run { 'rex', '--autostart=false', 'focus', '-s', tab, tab } end
  end

  provider.focus_toggle = provider.open

  return provider
end

function M.route_mentions()
  local server = require 'claudecode.server.init'
  local broadcast = server.broadcast
  ---@diagnostic disable-next-line: duplicate-set-field
  function server.broadcast(method, params, on_written)
    local client = method == 'at_mentioned' and target()
    if not client then return broadcast(method, params, on_written) end
    local message = vim.json.encode { jsonrpc = '2.0', method = method, params = params }
    require('claudecode.server.client').send_message(client, message, function(err)
      if on_written then on_written(err and 0 or 1) end
    end)
    return true
  end
end

return M
