return {
  {
    "coffebar/neovim-project",

    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-telescope/telescope.nvim",
      "Shatur/neovim-session-manager",
    },

    lazy = false,
    priority = 100,

    opts = {
      projects = {
        "~/Documents/UnrealProjects/*",
        "~/Documents/GitHub/*",
        "~/Documents/Projects/*",
        "~/AppData/Local/nvim",
      },

      picker = {
        type = "telescope",
      },
    },

    keys = {
      {
        "<leader>pp",
        "<cmd>NeovimProjectDiscover<cr>",
        desc = "Discover projects",
      },
      {
        "<leader>ph",
        "<cmd>NeovimProjectHistory<cr>",
        desc = "Project history",
      },
      {
        "<leader>pl",
        "<cmd>NeovimProjectLoadRecent<cr>",
        desc = "Load recent project",
      },
    },
  },
}
