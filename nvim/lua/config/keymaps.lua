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
