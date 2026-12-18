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
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "c", "cpp" },
  callback = function()
    vim.opt_local.cindent = true
  end,
})
vim.opt.autoindent = true
vim.opt.smartindent = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.expandtab = true

vim.cmd("filetype plugin indent on")
