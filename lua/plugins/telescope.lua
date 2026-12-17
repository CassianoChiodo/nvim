return {
  {
    "nvim-telescope/telescope.nvim",
    opts = {
      defaults = {
        path_display = { "truncate" },
        file_ignore_patterns = {
          "AppData/",
          "node_modules/",
          "%.git/",
          "%.cache/",
          "%.venv/",
          "%.ollama/",
        },
      },
      pickers = {
        find_files = {
          find_command = {
            "fd",
            "--type", "f",
            "--hidden",
            "--exclude", ".git",
          },
        },
      },
    },
  },
}
