return {
  {
    "milanglacier/minuet-ai.nvim",
    lazy = false,
  
    opts = {
      provider = "openai_fim_compatible",

      n_completions = 1,
      context_window = 8192,
      request_timeout = 10,
      throttle = 750,
      debounce = 350,

      virtualtext = {
        auto_trigger_ft = { "*" },

        keymap = {
          accept = "<A-a>",
          accept_line = "<A-e>",
          accept_word = "<A-w>",
          accept_n_lines = "<A-z>",
          prev = "<A-[>",
          next = "<A-]>",
          dismiss = "<A-d>",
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
            temperature = 0.05,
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

    config = function(_, opts)
      require("minuet").setup(opts)

      -- AI-generated Git commit messages
      vim.api.nvim_create_user_command("Sage", function()
        local diff = vim.fn.system({
          "git",
          "diff",
          "--cached",
          "--no-color",
        })

        if vim.v.shell_error ~= 0 or diff:gsub("%s", "") == "" then
          return vim.notify(
            "Sage: no staged changes",
            vim.log.levels.WARN
          )
        end

        if #diff > 20000 then
          diff = diff:sub(1, 20000)
        end

        local author = vim.fn.system({
          "git",
          "config",
          "user.name",
        }):gsub("%s+$", "")

        local recent = ""

        if author ~= "" then
          recent = vim.fn.system({
            "git",
            "log",
            "--author=" .. author,
            "-5",
            "--pretty=%s",
          })
        end

        local prompt = table.concat({
          "You are a commit message generator.",
          "Recent commits by this author (for style):",
          recent,
          "Staged diff:",
          diff,
          "Write a single commit message for the staged changes.",
          "Output only the commit message: no quotes, no explanations, no markdown.",
        }, "\n")

        local body = vim.fn.json_encode({
          model = "qwen3.5:9b",
          messages = {
            {
              role = "user",
              content = prompt,
            },
          },
          stream = false,
          think = false,
        })

        vim.notify(
          "Sage: generating commit message...",
          vim.log.levels.INFO
        )

        vim.system({
          "curl",
          "-s",
          "-X",
          "POST",
          "http://127.0.0.1:11434/api/chat",
          "-H",
          "Content-Type: application/json",
          "-d",
          body,
        }, {
          text = true,
        }, function(out)
          vim.schedule(function()
            local ok, res = pcall(
              vim.fn.json_decode,
              out.stdout or ""
            )

            local msg = ok
              and res
              and res.message
              and res.message.content

            if not msg or msg == "" then
              return vim.notify(
                "Sage: Ollama request failed",
                vim.log.levels.ERROR
              )
            end

            msg = msg:gsub("^%s+", ""):gsub("%s+$", "")

            vim.cmd("belowright 10split | enew")

            local buf = vim.api.nvim_get_current_buf()

            vim.api.nvim_buf_set_lines(
              buf,
              0,
              -1,
              false,
              vim.split(msg, "\n")
            )

            vim.bo[buf].buftype = "nofile"
            vim.bo[buf].bufhidden = "wipe"
            vim.bo[buf].filetype = "gitcommit"

            vim.keymap.set("n", "q", "<cmd>close<cr>", {
              buffer = buf,
              desc = "Close",
            })

            vim.keymap.set("n", "y", function()
              vim.fn.setreg("+", msg)

              vim.notify(
                "Sage: copied to clipboard",
                vim.log.levels.INFO
              )
            end, {
              buffer = buf,
              desc = "Yank message",
            })
          end)
        end)
      end, {
        desc = "Generate commit message from staged diff (Ollama)",
      })
    end,
  },

  -- Blink completion integration
  {
    "saghen/blink.cmp",
    optional = true,

    opts = function(_, opts)
      opts.sources = opts.sources or {}

      opts.sources.default = opts.sources.default or {
        "lsp",
        "path",
        "buffer",
        "snippets",
      }

      if not vim.tbl_contains(opts.sources.default, "minuet") then
        table.insert(opts.sources.default, "minuet")
      end

      opts.sources.providers = opts.sources.providers or {}

      opts.sources.providers.minuet = {
        name = "minuet",
        module = "minuet.blink",
        async = true,
        timeout_ms = 3000,
        score_offset = 50,
      }

      opts.completion = opts.completion or {}
      opts.completion.trigger = opts.completion.trigger or {}
      opts.completion.trigger.prefetch_on_insert = false

      return opts
    end,
  },
}
