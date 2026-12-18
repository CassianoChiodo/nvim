return {
  {
    "nvim-tree/nvim-tree.lua",
    opts = {
      filesystem_watchers = {
        enable = true,
        debounce_delay = 100,
        ignore_dirs = {
          "node_modules",
          ".git",
          ".cache",
          "AppData",
          "Temp",
          "Intermediate",
          "DerivedDataCache",
          "Saved",
          "Binaries",
        },
      },
    },
  },
}
