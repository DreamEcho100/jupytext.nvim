local M = {}

-- vim.health.report_* were deprecated in Neovim 0.10 and removed in 0.12.
local health = vim.health
local start = health.start or health.report_start
local ok = health.ok or health.report_ok
local error = health.error or health.report_error

M.check = function()
  start "jupytext.nvim"
  vim.fn.system "jupytext --version"

  if vim.v.shell_error == 0 then
    ok "Jupytext is available"
  else
    error("Jupytext is not available", "Install jupytext via `pip install jupytext`")
  end
end

return M
