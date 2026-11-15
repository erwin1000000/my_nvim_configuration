local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not vim.uv.fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system(
  				{
					"git",
					"clone",
					"--filter=blob:none",
					"--branch=stable",
					lazyrepo,
					lazypath
				}
			)
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo(
    			{
      				{ "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      				{ out, "WarningMsg" },
      				{ "\nPress any key to exit..." },
    			},
			true,
			{}
		)
    vim.fn.getchar()
    os.exit(1)
  end
end

vim.opt.rtp.prepend(vim.opt.rtp, lazypath)

local import_entry = { import = "plugins" }
local spec_list    = { import_entry }
local install_opts = { colorscheme = { "habamax" } }
local checker_opts = { enabled = false }

local lazy_options = {
  			spec = spec_list,
  			install = install_opts,
  			checker = checker_opts,
		     }

require("lazy").setup(lazy_options)
