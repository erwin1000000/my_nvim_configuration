local M = {}

local path = vim.fn.stdpath("state") .. "/colorscheme.txt"

function M.load()
  if vim.fn.filereadable(path) == 0 then
    return nil
  end
  return vim.fn.readfile(path)[1]
end

function M.save(key)
  vim.fn.writefile({ key }, path)
end

return M
