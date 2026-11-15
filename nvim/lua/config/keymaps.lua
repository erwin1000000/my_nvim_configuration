local themes = require("config.themes")

local function map(lhs, fn, desc)
  vim.keymap.set("n", lhs, fn, { desc = desc })
end

map("<leader>tn", themes.next, "Next colorscheme variant")
map("<leader>tp", themes.prev, "Previous colorscheme variant")
map("<leader>tf", function() themes.step_family(1) end, "Next colorscheme family")
map("<leader>tF", function() themes.step_family(-1) end, "Previous colorscheme family")
map("<leader>tc", themes.pick, "Pick colorscheme")
