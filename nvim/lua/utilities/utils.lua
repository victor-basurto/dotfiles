local M = {}
local uv = vim.uv

--- Returns true if the current operating system is Windows.
--- Uses libuv's `os_uname` to read the system name and compares
--- it case-insensitively against "windows_nt".
---@return boolean
function M.is_windows()
  return uv.os_uname().sysname:lower() == "windows_nt"
end

--- Copies the absolute path of the current file to the system clipboard,
--- prefixed with "// " for use as a code comment. The home directory portion
--- of the path is replaced with "~" for brevity. Prints the result to the
--- command line. Does nothing if no file is currently open.
function M.copy_full_path()
  local filepath = vim.fn.expand("%:p")
  if filepath == "" then
    print("no file currently open")
    return
  end
  local home = vim.fn.expand("~")
  local display_path = filepath:gsub("^" .. home:gsub("([%(%)%.%+%-%*%?%[%]%^%$%%])", "%%%1"), "~")
  vim.fn.setreg("+", "// " .. display_path)
  print("Copied to clipboard: " .. display_path)
end

--- Copies the path of the current file relative to the working directory
--- to the system clipboard, prefixed with "// " for use as a code comment.
--- Prints the result to the command line. Does nothing if no file is open.
function M.copy_relative_path()
  local filepath = vim.fn.expand("%:.")
  if filepath == "" then
    print("no file currently open")
    return
  end
  vim.fn.setreg("+", "// " .. filepath)
  print("Copied to clipboard: " .. filepath)
end

--- Copies just the filename (no directory) of the current file to the system
--- clipboard, prefixed with "// " for use as a code comment. Prints the result
--- to the command line. Does nothing if no file is currently open.
function M.copy_file_name()
  local filepath = vim.fn.expand("%:t")
  if filepath == "" then
    print("no file currently open")
    return
  end
  vim.fn.setreg("+", "// " .. filepath)
  print("Copied to clipboard: " .. filepath)
end

--- Copies the current date formatted as MM-DD-YYYY to the system clipboard.
--- Prints the copied date string to the command line.
function M.copy_current_date()
  local date = os.date("%m-%d-%Y")
  vim.fn.setreg("+", date)
  print("Copied date: " .. date)
end

---Normalizes input into an array of lines.
---Accepts either a table of strings or a single newline-delimited string.
---@param data string[]|string
---@return string[]
local function to_lines(data)
  if type(data) == "table" then
    return data
  end
  local lines = {}
  for line in data:gmatch("([^\r\n]+)") do
    table.insert(lines, line)
  end
  return lines
end

---Checks if a line contains a literal substring (plain-text match, no regex magic characters).
---@param line string
---@param term string
---@param case_sensitive? boolean Defaults to false (case-insensitive).
---@return boolean
local function matches(line, term, case_sensitive)
  if case_sensitive then
    return line:find(term, 1, true) ~= nil
  end
  return line:lower():find(term:lower(), 1, true) ~= nil
end

---Gets the 0-indexed line range for the current operation.
---Returns the visual selection range if in Visual mode, or the entire buffer `(0, -1)` otherwise.
---@return integer start_line 0-indexed inclusive start line
---@return integer end_line 0-indexed exclusive end line (-1 for end of buffer)
local function get_line_range()
  local mode = vim.fn.mode()
  if mode:find("[vV\22]") then
    -- Exit visual mode first so '< and '> marks are updated
    vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<Esc>", true, false, true), "nx", false)
    local start_line = vim.fn.line("'<") - 1
    local end_line = vim.fn.line("'>")
    return start_line, end_line
  end
  return 0, -1
end

---Keeps ONLY lines containing `term` (equivalent to `:g!/term/d`).
---@param data string[]|string List of lines or newline-delimited string.
---@param term string Substring to match.
---@param case_sensitive? boolean Defaults to false.
---@return string[]
function M.keep_matching(data, term, case_sensitive)
  local result = {}
  for _, line in ipairs(to_lines(data)) do
    if matches(line, term, case_sensitive) then
      table.insert(result, line)
    end
  end
  return result
end

---Keeps everything EXCEPT lines containing `term` (equivalent to `:g/term/d`).
---@param data string[]|string List of lines or newline-delimited string.
---@param term string Substring to exclude.
---@param case_sensitive? boolean Defaults to false.
---@return string[]
function M.exclude_matching(data, term, case_sensitive)
  local result = {}
  for _, line in ipairs(to_lines(data)) do
    if not matches(line, term, case_sensitive) then
      table.insert(result, line)
    end
  end
  return result
end

---Keeps lines containing ANY of the substrings in `terms`.
---@param data string[]|string List of lines or newline-delimited string.
---@param terms string[] List of substrings to match.
---@param case_sensitive? boolean Defaults to false.
---@return string[]
function M.keep_any(data, terms, case_sensitive)
  local result = {}
  for _, line in ipairs(to_lines(data)) do
    for _, term in ipairs(terms) do
      if matches(line, term, case_sensitive) then
        table.insert(result, line)
        break -- Avoid duplicate lines if multiple terms match
      end
    end
  end
  return result
end

---Prompts for a substring and filters the current buffer (or visual selection) to keep only matching lines.
function M.buf_keep_matching()
  local start_line, end_line = get_line_range()
  vim.ui.input({ prompt = "Keep lines matching: " }, function(input)
    if not input or input == "" then
      return
    end
    local lines = vim.api.nvim_buf_get_lines(0, start_line, end_line, false)
    vim.api.nvim_buf_set_lines(0, start_line, end_line, false, M.keep_matching(lines, input))
  end)
end

---Prompts for a substring and removes matching lines from the current buffer (or visual selection).
function M.buf_exclude_matching()
  local start_line, end_line = get_line_range()
  vim.ui.input({ prompt = "Exclude lines matching: " }, function(input)
    if not input or input == "" then
      return
    end
    local lines = vim.api.nvim_buf_get_lines(0, start_line, end_line, false)
    vim.api.nvim_buf_set_lines(0, start_line, end_line, false, M.exclude_matching(lines, input))
  end)
end

---Prompts for comma-separated substrings and keeps lines matching at least one term in the buffer (or visual selection).
function M.buf_keep_any()
  local start_line, end_line = get_line_range()
  vim.ui.input({ prompt = "Keep any (comma-separated, e.g. Common, Color, Hero): " }, function(input)
    if not input or input == "" then
      return
    end
    local terms = {}
    for term in input:gmatch("[^,]+") do
      local trimmed = vim.trim(term)
      if trimmed ~= "" then
        table.insert(terms, trimmed)
      end
    end
    local lines = vim.api.nvim_buf_get_lines(0, start_line, end_line, false)
    vim.api.nvim_buf_set_lines(0, start_line, end_line, false, M.keep_any(lines, terms))
  end)
end
return M
