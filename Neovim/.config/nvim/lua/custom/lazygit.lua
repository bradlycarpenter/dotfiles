local M = {}

local function layout()
  local width = math.floor(vim.o.columns * 0.9)
  local height = math.floor(vim.o.lines * 0.9)
  return {
    relative = 'editor',
    width = width,
    height = height,
    col = math.floor((vim.o.columns - width) / 2) - 1,
    row = math.max(0, math.floor((vim.o.lines - height) / 2) - 1),
  }
end

---@param args? string[]
---@param cwd? string
function M.open(args, cwd)
  local buf = vim.api.nvim_create_buf(false, true)
  vim.bo[buf].bufhidden = 'wipe'
  local win = vim.api.nvim_open_win(buf, true, vim.tbl_extend('error', layout(), { style = 'minimal', border = 'rounded' }))
  vim.wo[win].winhighlight = 'NormalFloat:Normal'

  local resize = vim.api.nvim_create_autocmd('VimResized', {
    callback = function()
      if vim.api.nvim_win_is_valid(win) then vim.api.nvim_win_set_config(win, layout()) end
    end,
  })

  -- lazygit uses <Esc> itself, so the global <Esc><Esc> map must neither delay nor swallow it.
  vim.keymap.set('t', '<Esc>', '<Esc>', { buf = buf, nowait = true })

  vim.fn.jobstart(vim.list_extend({ 'lazygit' }, args or {}), {
    term = true,
    cwd = cwd,
    on_exit = function(_, code)
      vim.api.nvim_del_autocmd(resize)
      if code ~= 0 then return end
      if vim.api.nvim_buf_is_valid(buf) then vim.api.nvim_buf_delete(buf, { force = true }) end
      vim.cmd.checktime()
      vim.cmd.redrawtabline()
    end,
  })
  vim.cmd.startinsert()
end

function M.file_history()
  local file = vim.api.nvim_buf_get_name(0)
  if vim.fn.filereadable(file) == 0 then
    vim.notify('No file in this buffer', vim.log.levels.WARN)
    return
  end
  M.open({ '-f', file }, vim.fs.dirname(file))
end

return M
