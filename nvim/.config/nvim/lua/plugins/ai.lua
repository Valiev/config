return {
  {
    "yetone/avante.nvim",
    event = "VeryLazy",
    version = false, -- Set this to "*" to always pull the latest release version, or set it to false to update to the latest code changes.
    opts = {
      -- Default to the coding model; switch with :AvanteProvider
      provider = "lmstudio_coder",
      providers = {
        -- Coding: Qwen2.5-Coder-32B — best local code model (FIM, 128K ctx)
        lmstudio_coder = {
          __inherited_from = "openai",
          api_key_name = "cmd:echo lm-studio",
          endpoint = "http://localhost:1234/v1",
          model = "qwen2.5-coder-32b-instruct",
          timeout = 60000,
          extra_request_body = {
            temperature = 0,
            max_tokens = 8192,
          },
        },
        -- Math / reasoning: DeepSeek-R1-Distill-32B — chain-of-thought
        lmstudio_reasoning = {
          __inherited_from = "openai",
          api_key_name = "cmd:echo lm-studio",
          endpoint = "http://localhost:1234/v1",
          model = "deepseek-r1-distill-qwen-32b",
          timeout = 120000, -- reasoning models take longer
          extra_request_body = {
            temperature = 0,
            max_tokens = 16384,
          },
        },
        -- Agents / general / text: Qwen3-32B — tool calling, long context
        lmstudio_general = {
          __inherited_from = "openai",
          api_key_name = "cmd:echo lm-studio",
          endpoint = "http://localhost:1234/v1",
          model = "qwen3-32b",
          timeout = 60000,
          extra_request_body = {
            temperature = 0,
            max_tokens = 8192,
          },
        },
        -- Fast everyday tasks: Qwen3.5-9B — ~40+ tok/s, always snappy
        lmstudio_fast = {
          __inherited_from = "openai",
          api_key_name = "cmd:echo lm-studio",
          endpoint = "http://localhost:1234/v1",
          model = "qwen3.5-9b",
          timeout = 30000,
          extra_request_body = {
            temperature = 0,
            max_tokens = 4096,
          },
        },
      },
    },
    -- if you want to build from source then do `make BUILD_FROM_SOURCE=true`
    build = "make",
    -- build = "powershell -ExecutionPolicy Bypass -File Build.ps1 -BuildFromSource false" -- for windows
    dependencies = {
      "nvim-treesitter/nvim-treesitter",
      "stevearc/dressing.nvim",
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
      --- The below dependencies are optional,
      "echasnovski/mini.pick", -- for file_selector provider mini.pick
      "nvim-telescope/telescope.nvim", -- for file_selector provider telescope
      "hrsh7th/nvim-cmp", -- autocompletion for avante commands and mentions
      "ibhagwan/fzf-lua", -- for file_selector provider fzf
      "nvim-tree/nvim-web-devicons", -- or echasnovski/mini.icons
      "zbirenbaum/copilot.lua", -- for providers='copilot'
      {
        -- support for image pasting
        "HakonHarnes/img-clip.nvim",
        event = "VeryLazy",
        opts = {
          -- recommended settings
          default = {
            embed_image_as_base64 = false,
            prompt_for_file_name = false,
            drag_and_drop = {
              insert_mode = true,
            },
            -- required for Windows users
            use_absolute_path = true,
          },
        },
      },
    },
  },
}
