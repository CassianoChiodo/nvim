require "nvchad.options"

-- add yours here!

vim.g.clipboard = {
  name = "win32yank",
  copy = {
    ["+"] = "C:/ProgramData/chocolatey/lib/win32yank/tools/win32yank.exe -i --crlf",
    ["*"] = "C:/ProgramData/chocolatey/lib/win32yank/tools/win32yank.exe -i --crlf",
  },
  paste = {
    ["+"] = "C:/ProgramData/chocolatey/lib/win32yank/tools/win32yank.exe -o --lf",
    ["*"] = "C:/ProgramData/chocolatey/lib/win32yank/tools/win32yank.exe -o --lf",
  },
  cache_enabled = 0,
}
-- local o = vim.o
-- o.cursorlineopt ='both' -- to enable cursorline!
