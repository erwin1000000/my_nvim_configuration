local function clean()
  local bg = vim.api.nvim_get_hl(0, { name = "Normal", link = false }).bg

  for _, name in ipairs(vim.fn.getcompletion("BufferLine", "highlight")) do
    local hl = vim.api.nvim_get_hl(0, { name = name, link = false })
    hl.bg = bg -- change only the background, keep color and underline
    vim.api.nvim_set_hl(0, name, hl)
  end
end

vim.api.nvim_create_autocmd({ "VimEnter", "ColorScheme", "BufEnter" }, {
  callback = function()
    vim.defer_fn(clean, 20) -- wait until the bar has been drawn
  end,
})
