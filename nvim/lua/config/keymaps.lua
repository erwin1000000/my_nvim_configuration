local themes = require("config.themes")

local function map(lhs, fn, desc)
  vim.keymap.set("n", lhs, fn, { desc = desc })
end

map("<leader>cn", themes.next, "Next colorscheme variant")
map("<leader>cp", themes.prev, "Previous colorscheme variant")
map("<leader>cf", function() themes.step_family(1) end, "Next colorscheme family")
map("<leader>cF", function() themes.step_family(-1) end, "Previous colorscheme family")
map("<leader>cc", themes.pick, "Pick colorscheme")
map("<leader>h", function()
  vim.diagnostic.enable(not vim.diagnostic.is_enabled())
end, "Toggle diagnostics")

map("<leader>H", function()
  local value = vim.go.colorcolumn == "" and "80" or ""
  vim.go.colorcolumn = value
  for _, win in ipairs(vim.api.nvim_list_wins()) do
    vim.wo[win].colorcolumn = value
  end
end, "Toggle flake8 line")

vim.api.nvim_create_autocmd("BufWinEnter", {
  callback = function()
    vim.wo.colorcolumn = vim.go.colorcolumn
  end,
})

map("<Tab>", "<cmd>BufferLineCycleNext<cr>", "Next buffer")
map("<S-Tab>", "<cmd>BufferLineCyclePrev<cr>", "Previous buffer")


