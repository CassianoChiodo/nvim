return {
  {
    "mfussenegger/nvim-dap",

    dependencies = {
      "rcarriga/nvim-dap-ui",
      "nvim-neotest/nvim-nio",
      "theHamsta/nvim-dap-virtual-text",
    },

    keys = {
      {
        "<F5>",
        function() require("dap").continue() end,
        desc = "Debug: Start/Continue",
      },
      {
        "<F10>",
        function() require("dap").step_over() end,
        desc = "Debug: Step Over",
      },
      {
        "<F11>",
        function() require("dap").step_into() end,
        desc = "Debug: Step Into",
      },
      {
        "<F12>",
        function() require("dap").step_out() end,
        desc = "Debug: Step Out",
      },
      {
        "<leader>db",
        function() require("dap").toggle_breakpoint() end,
        desc = "Debug: Toggle Breakpoint",
      },
      {
        "<leader>dc",
        function()
          require("dap").set_breakpoint(
            vim.fn.input("Breakpoint condition: ")
          )
        end,
        desc = "Debug: Conditional Breakpoint",
      },
      {
        "<leader>du",
        function() require("dapui").toggle() end,
        desc = "Debug: Toggle UI",
      },
      {
        "<leader>dt",
        function() require("dap").terminate() end,
        desc = "Debug: Terminate",
      },
    },

    config = function()
      local dap = require("dap")
      local dapui = require("dapui")

      dapui.setup()
      require("nvim-dap-virtual-text").setup()

      -- Automatically open the debugging interface
      dap.listeners.after.event_initialized["dapui"] = function()
        dapui.open()
      end

      -- Automatically close the debugging interface
      dap.listeners.before.event_terminated["dapui"] = function()
        dapui.close()
      end

      dap.listeners.before.event_exited["dapui"] = function()
        dapui.close()
      end
    end,
  },
}
