return {
  "CRAG666/code_runner.nvim",
  cmd = { "RunCode", "RunFile", "RunProject", "RunClose" },
  keys = {
    { "<leader>r", "<cmd>RunCode<cr>", desc = "Run current file" },
    { "<leader>rc", "<cmd>RunClose<cr>", desc = "Close runner" },
  },
  opts = {
    mode = "term", -- Opens output in a bottom terminal split (supports user input)
    focus = true,
    startinsert = true,
    term = {
      position = "bot",
      size = 12, -- Bottom panel height, like VS Code
    },
    filetype = {
      python = "python -u",
      javascript = "node",
      typescript = "ts-node",
      c = "cd $dir && gcc $fileName -o $fileNameWithoutExt && $dir/$fileNameWithoutExt",
      cpp = "cd $dir && g++ $fileName -o $fileNameWithoutExt && $dir/$fileNameWithoutExt",
    },
  },
}
