return {
  {
    "jay-babu/mason-nvim-dap.nvim",

    dependencies = {
      "mason-org/mason.nvim",
      "mfussenegger/nvim-dap",
    },

    event = "VeryLazy",

    opts = {
      ensure_installed = {
        "codelldb",
        "python",
        "coreclr",
        "js",
      },

      automatic_installation = true,

      handlers = {},
    },

    config = function(_, opts)
      require("mason-nvim-dap").setup(opts)
    end,
  },
}
