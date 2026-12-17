-- C/C++: mirror of VS Code clangd setup (MSVC LLVM clangd + exact arguments)
-- and clang-format as the cpp/c formatter (xaver.clang-format mirror)
return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        clangd = {
          cmd = {
            "C:/Program Files/Microsoft Visual Studio/2022/Professional/VC/Tools/Llvm/x64/bin/clangd.exe",
            "--background-index",
            "--clang-tidy",
            "--completion-style=detailed",
            "--pch-storage=memory",
            "--j=4",
          },
        },
      },
    },
  },
  {
    "stevearc/conform.nvim",
    optional = true,
    opts = {
      formatters_by_ft = {
        c = { "clang_format" },
        cpp = { "clang_format" },
      },
    },
  },
}