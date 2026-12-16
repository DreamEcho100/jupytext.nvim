local M = {}

local language_extensions = {
  python = "py",
  julia = "jl",
  r = "r",
  R = "r",
  bash = "sh",
}

local language_names = {
  python3 = "python",
}

-- Metadata used when a notebook has no kernelspec, for example a brand-new
-- empty file created by a file manager or `:e new.ipynb`.
local default_language = "python"

M.get_ipynb_metadata = function(filename)
  local file = io.open(filename, "r")
  local content = file and file:read "a" or ""
  if file then
    file:close()
  end

  -- A 0-byte or whitespace-only file is an empty notebook, not an error.
  local ok, notebook = pcall(vim.json.decode, content)
  if not ok or type(notebook) ~= "table" then
    notebook = {}
  end

  local kernelspec = (notebook.metadata or {}).kernelspec or {}
  local language = kernelspec.language
  if language == nil then
    language = language_names[kernelspec.name]
  end
  if language == nil then
    language = default_language
  end
  local extension = language_extensions[language]

  return { language = language, extension = extension }
end

--- True when the file has any non-whitespace content.
M.has_content = function(filename)
  local file = io.open(filename, "r")
  if not file then
    return false
  end
  local content = file:read "a"
  file:close()
  return content:match "%S" ~= nil
end

M.get_jupytext_file = function(filename, extension)
  local fileroot = vim.fn.fnamemodify(filename, ":r")
  return fileroot .. "." .. extension
end

M.check_key = function(tbl, key)
  for tbl_key, _ in pairs(tbl) do
    if tbl_key == key then
      return true
    end
  end

  return false
end

return M
