return {
  {
    "milanglacier/minuet-ai.nvim",
    event = "InsertEnter",

    opts = {
      provider = "openai_fim_compatible",

      n_completions = 1,
      context_window = 4096,
      request_timeout = 5,
      throttle = 500,
      debounce = 200,

      virtualtext = {
        auto_trigger_ft = { "*" },

        keymap = {
          accept = "<A-e>",
          accept_line = "<A-a>",
          accept_word = "<A-w>",
          accept_n_lines = "<A-z>",
          prev = "<A-[>",
          next = "<A-]>",
          dismiss = "<A-e>",
        },
      },

      provider_options = {
        openai_fim_compatible = {
          name = "Ollama",
          api_key = function()
            return "ollama"
          end,
          end_point = "http://localhost:11434/v1/completions",
          model = "qwen2.5-coder:7b-base",

          stream = true,

          optional = {
            max_tokens = 128,
            temperature = 0.1,
            top_p = 0.9,
          },

          template = {
            prompt = function(before, after, _)
              return "<|fim_prefix|>"
                .. before
                .. "<|fim_suffix|>"
                .. after
                .. "<|fim_middle|>"
            end,

            suffix = false,
          },
        },
      },
    },
  },
}
