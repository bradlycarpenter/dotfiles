---@meta rex

---@alias rex.Result table|nil
---@alias rex.Origin "key"|"palette"|"cli"|"api"|"script"|"timer"
---@alias rex.LogLevel "debug"|"info"|"warn"|"error"
---@alias rex.Signal "SIGTERM"|"SIGINT"|"SIGKILL"|"SIGHUP"|"SIGQUIT"|string|integer

---@class rex.Context
---@field session_id? string
---@field block_id? string
---@field client_id? string
---@field origin? rex.Origin
---@field server? string

---@class rex.KeyEvent
---@field keybinding string
---@field prefix? string[]

---@class rex.Binding
---@field key string
---@field mode? string
---@field action? string
---@field fn? fun(ctx: rex.Context, ev: rex.KeyEvent): boolean?
---@field args? table
---@field source string

---@class rex.BindingFilter
---@field key? string
---@field mode? string
---@field action? string

---@class rex.Mode
---@field name string
---@field exclusive boolean
---@field source string

---@class rex.ModeOptions
---@field exclusive? boolean

---@class rex.ActionSpec
---@field name string
---@field title string
---@field run fun(ctx: rex.Context, args: table): any
---@field description? string
---@field category? string
---@field keywords? string
---@field args? table<string, "string"|"number"|"integer"|"boolean"|"object"|"array"|"any"|"string?"|"number?"|"integer?"|"boolean?"|"object?"|"array?"|"any?">|table
---@field repeats? boolean

---@class rex.HostSpec
---@field label string
---@field endpoints? string[]
---@field endpoint? string
---@field id? string
---@field icon? string

---@class rex.TerminalOptions
---@field command? string[]
---@field shell? string|"none"
---@field cwd? string
---@field initial_input? string
---@field exit? { on_completion?: boolean }

---@class rex.BlockSpec
---@field flavor string|"com.superlogical.terminal.shell"
---@field label? string
---@field options? rex.TerminalOptions|table

---@class rex.LayoutNode
---@field block? rex.BlockSpec
---@field split? { direction: "horizontal"|"vertical", ratio?: number, before: rex.LayoutNode, after: rex.LayoutNode }

---@class rex.layout
local rex_layout = {}

---@param spec rex.BlockSpec
---@return rex.LayoutNode
function rex_layout.block(spec) end

---@param ratio number
---@param a rex.LayoutNode
---@param b rex.LayoutNode
---@return rex.LayoutNode
function rex_layout.horizontal(ratio, a, b) end

---@param ratio number
---@param a rex.LayoutNode
---@param b rex.LayoutNode
---@return rex.LayoutNode
function rex_layout.vertical(ratio, a, b) end

---@class rex.NewWindowArgs
---@field session_id? string
---@field layout rex.LayoutNode
---@field label? string
---@field focus? boolean

---@class rex.NewSplitArgs
---@field session_id? string
---@field anchor_id? string
---@field window_id? string
---@field direction "horizontal"|"vertical"
---@field side "before"|"after"
---@field layout rex.LayoutNode
---@field ratio? number
---@field focus? boolean

---@class rex.NewWindowResult
---@field window_id string
---@field block_ids string[]
---@field revision integer

---@class rex.NewSplitResult
---@field anchor_id string
---@field block_ids string[]
---@field split_ids string[]
---@field revision integer

---@class rex.session
local rex_session = {}

---@param args? table
---@return table|nil result, string? err
function rex_session.view(args) end

---@param args? table
---@return table|nil result, string? err
function rex_session.list_blocks(args) end

---@param args? table
---@return table|nil result, string? err
function rex_session.list_clients(args) end

---@param args { block_id: string, session_id?: string }
---@return table|nil result, string? err
function rex_session.describe_block(args) end

---@param args rex.NewWindowArgs
---@return rex.NewWindowResult|nil result, string? err
function rex_session.new_window(args) end

---@param args rex.NewSplitArgs
---@return rex.NewSplitResult|nil result, string? err
function rex_session.new_split(args) end

---@param args table
---@return table|nil result, string? err
function rex_session.new_block(args) end

---@param args table
---@return table|nil result, string? err
function rex_session.new_layer(args) end

---@param args { window_id: string, session_id?: string }
---@return table|nil result, string? err
function rex_session.close_window(args) end

---@param args table
---@return table|nil result, string? err
function rex_session.close_layer(args) end

---@param args table
---@return table|nil result, string? err
function rex_session.move_block(args) end

---@param args table
---@return table|nil result, string? err
function rex_session.swap_blocks(args) end

---@param args table
---@return table|nil result, string? err
function rex_session.detach_block(args) end

---@param args table
---@return table|nil result, string? err
function rex_session.float_block(args) end

---@param args table
---@return table|nil result, string? err
function rex_session.zoom_block(args) end

---@param args table
---@return table|nil result, string? err
function rex_session.resize_pane(args) end

---@param args table
---@return table|nil result, string? err
function rex_session.resize_layer(args) end

---@param args table
---@return table|nil result, string? err
function rex_session.raise_layer(args) end

---@param args table
---@return table|nil result, string? err
function rex_session.lower_layer(args) end

---@param args table
---@return table|nil result, string? err
function rex_session.move_window(args) end

---@param args { block_id: string, session_id?: string }
---@return table|nil result, string? err
function rex_session.focus_block(args) end

---@param args { window_id: string, session_id?: string }
---@return table|nil result, string? err
function rex_session.focus_window(args) end

---@param args { direction: "left"|"right"|"up"|"down", session_id?: string }
---@return table|nil result, string? err
function rex_session.focus_direction(args) end

---@param args? table
---@return table|nil result, string? err
function rex_session.focus_next_pane(args) end

---@param args? table
---@return table|nil result, string? err
function rex_session.focus_previous_pane(args) end

---@param args? table
---@return table|nil result, string? err
function rex_session.focus_next_window(args) end

---@param args? table
---@return table|nil result, string? err
function rex_session.focus_previous_window(args) end

---@param args { label: string, session_id?: string }
---@return table|nil result, string? err
function rex_session.set_label(args) end

---@param args { window_id: string, label: string, session_id?: string }
---@return table|nil result, string? err
function rex_session.set_window_label(args) end

---@param args { block_id: string, label: string, session_id?: string }
---@return table|nil result, string? err
function rex_session.set_block_label(args) end

---@param args? table
---@return table|nil result, string? err
function rex_session.attach(args) end

---@param args? table
---@return table|nil result, string? err
function rex_session.detach(args) end

---@param args? table
---@return table|nil result, string? err
function rex_session.help(args) end

---@alias rex.TerminalMethod "format"|"process"|"pwd"|"title"|"size"|"write"|"reset"|"resize"|"set_theme"|"program_status"|"list_dir"

---@class rex.block
local rex_block = {}

---@param creator string|"com.superlogical.terminal"
---@param method rex.TerminalMethod|string
---@param args? table
---@return table|nil result, string? err
function rex_block.call(creator, method, args) end

---@class rex.client
local rex_client = {}

---@param name string
---@param args? table
function rex_client.queue(name, args) end

---@class rex.ExecOptions
---@field cwd? string
---@field env? table<string, string|false>
---@field clear_env? boolean
---@field stdin? string
---@field timeout? number
---@field stdout? false
---@field stderr? false
---@field text? boolean

---@class rex.ExecStartOptions
---@field cwd? string
---@field env? table<string, string|false>
---@field clear_env? boolean
---@field stdin? string|boolean
---@field timeout? number
---@field stdout? false|fun(chunk: string)
---@field stderr? false|fun(chunk: string)
---@field text? boolean
---@field detach? boolean

---@class rex.ExecResult
---@field code integer
---@field signal? string
---@field stdout string
---@field stderr string
---@field timed_out boolean
---@field ok boolean

---@class rex.ExecHandle
---@field pid integer
local ExecHandle = {}

---@param seconds? number
---@return rex.ExecResult|nil result, string? err
function ExecHandle:wait(seconds) end

---@param data string
---@return true|nil ok, string? err
function ExecHandle:write(data) end

function ExecHandle:close_stdin() end

---@param signal? rex.Signal
function ExecHandle:kill(signal) end

---@return boolean
function ExecHandle:running() end

---@class rex.exec
---@overload fun(argv: string[], opts?: rex.ExecOptions): rex.ExecResult|nil, string?
local rex_exec = {}

---@param argv string[]
---@param opts? rex.ExecStartOptions
---@return rex.ExecHandle|nil handle, string? err
function rex_exec.start(argv, opts) end

---@class rex.Timer
local Timer = {}

function Timer:cancel() end

---@return boolean
function Timer:active() end

---@class rex.json
local rex_json = {}

---@param value any
---@param opts? { indent?: boolean }
---@return string|nil text, string? err
function rex_json.encode(value, opts) end

---@param text string
---@return any value, string? err
function rex_json.decode(text) end

---@class rex.MatchOptions
---@field prefix? string

---@class rex.Matcher

---@class rex.match
---@field uuid rex.Matcher|fun(opts?: rex.MatchOptions): rex.Matcher
---@field id rex.Matcher|fun(opts?: rex.MatchOptions): rex.Matcher
---@field name rex.Matcher|fun(opts?: rex.MatchOptions): rex.Matcher
---@field any rex.Matcher
local rex_match = {}

---@param dir string
---@return rex.Matcher
function rex_match.under(dir) end

---@class rex.Server
---@field session rex.session
---@field block rex.block
---@field call fun(method: string, args?: table): table|nil, string?

---@class rex
---@field layout rex.layout
---@field session rex.session
---@field block rex.block
---@field client rex.client
---@field exec rex.exec
---@field json rex.json
---@field match rex.match
---@field args table
---@field session_id string
---@field block_id? string
rex = {}

---@param key string
---@param action string|fun(ctx: rex.Context, ev: rex.KeyEvent): boolean?
---@param args? table
function rex.bind(key, action, args) end

---@param key string|rex.Binding|{ mode: string }
---@param target? string|function
---@return integer
function rex.unbind(key, target) end

---@param name string
---@param options? rex.ModeOptions
function rex.mode(name, options) end

---@param filter? rex.BindingFilter
---@return rex.Binding[]
function rex.bindings(filter) end

---@return rex.Mode[]
function rex.modes() end

---@param spec rex.ActionSpec
function rex.action(spec) end

---@param name string
---@param args? table
---@return any result, string? err
function rex.invoke(name, args) end

---@param method string
---@param args? table
---@return table|nil result, string? err
function rex.call(method, args) end

---@param event string
---@param fn fun(ctx: rex.Context, ev: table)
function rex.on(event, fn) end

---@param event string
---@param filter? table|fun(ev: table, ctx: rex.Context): boolean
---@param timeout? number
---@return table|nil ev, rex.Context|string ctx_or_err
function rex.wait(event, filter, timeout) end

---@param seconds number
function rex.sleep(seconds) end

---@param code? integer
function rex.stop(code) end

---@param spec rex.HostSpec
function rex.host(spec) end

---@return string[]
function rex.servers() end

---@param label string
---@return rex.Server
function rex.server(label) end

---@param key string
---@param value boolean|number|string|table
function rex.set(key, value) end

---@param seconds number
---@param fn fun(ctx: rex.Context)
---@return rex.Timer
function rex.after(seconds, fn) end

---@param seconds number
---@param fn fun(ctx: rex.Context)
---@return rex.Timer
function rex.every(seconds, fn) end

---@param level rex.LogLevel|string
---@param message? string
function rex.log(level, message) end
