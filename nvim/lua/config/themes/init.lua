local catalog = require("config.themes.catalog")
local state = require("config.themes.state")

local M = {}

M.default = "tokyonight/night"
M.fallback = "builtin/habamax"

M.items = {}
M.index_of = {}
M.families = {}

for family_index, family in ipairs(catalog) do
  local first = #M.items + 1
  for _, variant in ipairs(family.variants) do
    local item = {
      key = family.name .. "/" .. variant.id,
      family = family,
      family_index = family_index,
      variant = variant,
    }
    table.insert(M.items, item)
    M.index_of[item.key] = #M.items
  end
  table.insert(M.families, { name = family.name, first = first, last = #M.items })
end

local current

local function wrap(i, n)
  return (i - 1) % n + 1
end

local function load_item(item)
  local family, variant = item.family, item.variant

  if variant.bg and vim.o.background ~= variant.bg then
    vim.o.background = variant.bg
  end

  if variant.setup then
    local ok, plugin = pcall(require, family.module)
    if not ok then
      return false, "plugin '" .. family.name .. "' is not available (try :Lazy)"
    end
    local setup_ok, err = pcall(plugin.setup, variant.setup)
    if not setup_ok then
      return false, "setup failed for '" .. family.name .. "': " .. tostring(err)
    end
  end

  if not pcall(vim.cmd.colorscheme, variant.scheme) then
    return false, "colorscheme '" .. variant.scheme .. "' not found"
  end

  return true
end

function M.apply(index, opts)
  opts = opts or {}
  local item = M.items[index]
  if not item then
    return false
  end

  current = index
  local ok, err = load_item(item)

  if not ok then
    if not opts.quiet then
      vim.notify("themes: " .. err, vim.log.levels.WARN)
    end
    return false
  end

  if opts.save ~= false then
    state.save(item.key)
  end
  if not opts.quiet then
    vim.notify(string.format("%s  (%d/%d)", item.key, index, #M.items))
  end
  return true
end

function M.set(key)
  local index = M.index_of[key]
  if not index then
    vim.notify("themes: unknown colorscheme '" .. tostring(key) .. "'", vim.log.levels.ERROR)
    return false
  end
  return M.apply(index)
end

function M.step(delta)
  local from = current or M.index_of[state.load() or M.default] or 1
  M.apply(wrap(from + delta, #M.items))
end

function M.next()
  M.step(1)
end

function M.prev()
  M.step(-1)
end

function M.step_family(delta)
  local from = current or 1
  local family_index = M.items[from].family_index
  local target = wrap(family_index + delta, #M.families)
  M.apply(M.families[target].first)
end

function M.pick()
  local names = {}
  for _, family in ipairs(M.families) do
    table.insert(names, family.name)
  end

  vim.ui.select(names, { prompt = "Colorscheme family:" }, function(_, family_index)
    if not family_index then
      return
    end
    local family = M.families[family_index]
    local indexes = {}
    for i = family.first, family.last do
      table.insert(indexes, i)
    end

    vim.ui.select(indexes, {
      prompt = names[family_index] .. " variant:",
      format_item = function(i)
        return M.items[i].variant.id
      end,
    }, function(index)
      if index then
        M.apply(index)
      end
    end)
  end)
end

function M.start()
  for _, key in ipairs({ state.load() or "", M.default, M.fallback }) do
    local index = M.index_of[key]
    if index and M.apply(index, { quiet = true, save = false }) then
      return
    end
  end
end

function M.setup()
  vim.api.nvim_create_user_command("Theme", function(args)
    if args.args == "" then
      M.pick()
    else
      M.set(args.args)
    end
  end, {
    nargs = "?",
    desc = "Set or pick a colorscheme",
    complete = function(lead)
      local matches = {}
      for _, item in ipairs(M.items) do
        if vim.startswith(item.key, lead) then
          table.insert(matches, item.key)
        end
      end
      return matches
    end,
  })

  M.start()
end

return M
