local state = { buf = nil, win = nil }

local function float_config()
  local width = math.floor(vim.o.columns * 0.8)
  local height = math.floor(vim.o.lines * 0.8)
  return {
    relative = "editor",
    width = width,
    height = height,
    col = math.floor((vim.o.columns - width) / 2),
    row = math.floor((vim.o.lines - height) / 2) - 1,  -- -1 leaves room for the cmdline
    style = "minimal",
    border = "rounded",
  }
end

local function open()
  if state.buf and vim.api.nvim_buf_is_valid(state.buf) then
    state.win = vim.api.nvim_open_win(state.buf, true, float_config())
  else
    local scratch = vim.api.nvim_create_buf(false, true)
    state.win = vim.api.nvim_open_win(scratch, true, float_config())
    vim.cmd("terminal")
    state.buf = vim.api.nvim_get_current_buf()
    vim.bo[state.buf].bufhidden = "hide"
    vim.bo[state.buf].buflisted = false
  end
  vim.cmd("startinsert")
end

local function toggle()
  if state.win and vim.api.nvim_win_is_valid(state.win) then
    vim.api.nvim_win_hide(state.win)
    state.win = nil
  else
    open()
  end
end

vim.keymap.set("n", "<leader>t", toggle, { desc = "Toggle terminal" })
vim.keymap.set("n", "<leader>t", toggle, { desc = "Toggle terminal" })
vim.keymap.set("t", "<Esc>", [[<C-\><C-n>]], { desc = "Terminal normal mode" })

