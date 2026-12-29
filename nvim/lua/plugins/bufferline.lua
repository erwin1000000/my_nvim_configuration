-- "basedpyright.lua" -> "base...ght"
local function short_name(buf)
  local name = buf.name:match("^(%.?[^.]+)") or buf.name -- cut the extension
  local head, tail = 4, 3
  local len = vim.fn.strchars(name)
  if len <= head + tail + 3 then
    return name
  end
  return vim.fn.strcharpart(name, 0, head) .. "..." .. vim.fn.strcharpart(name, len - tail)
end

return {
  "akinsho/bufferline.nvim",
  version = "*",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  lazy = false,
  opts = function()
    local bg     = { attribute = "bg", highlight = "Normal" }
    local dim    = { attribute = "fg", highlight = "Comment" }
    local text   = { attribute = "fg", highlight = "Normal" }
    local accent = { attribute = "fg", highlight = "Function" }

    local highlights = {}
    local function paint(style, groups)
      for _, group in ipairs(groups) do
        highlights[group] = style
      end
    end

    -- empty space and separators
    paint({ fg = bg, bg = bg }, {
      "fill", "separator", "separator_visible", "offset_separator",
      "indicator_visible", "tab_separator", "tab_separator_selected",
    })
    -- other files
    paint({ fg = dim, bg = bg }, {
      "background", "buffer_visible", "duplicate", "duplicate_visible",
      "modified", "modified_visible", "trunc_marker", "tab",
    })
    -- current file
    paint({ fg = text, bg = bg, sp = accent, bold = true, italic = false }, {
      "buffer_selected", "duplicate_selected", "tab_selected",
    })
    paint({ fg = accent, bg = bg, sp = accent }, {
      "indicator_selected", "modified_selected", "separator_selected",
    })

    return {
      options = {
        name_formatter = short_name,
	get_element_icon = function(element)
		local file = vim.fn.fnamemodify(element.path, ":t")
		local icon, hl = require("nvim-web-devicons").get_icon(file, element.extension, { default = true })
		return icon .. " ", hl -- the added " " is the gap
	end,
        show_buffer_close_icons = false,
        show_close_icon = false,
        separator_style = { "", "" },
        indicator = { style = "underline" },
        modified_icon = "●",
        tab_size = 12,
        offsets = {
          { filetype = "NvimTree", text = "" },
        },
      },
      highlights = highlights,
    }
  end,
}
