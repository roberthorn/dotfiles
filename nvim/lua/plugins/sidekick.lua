return {
  {
    "folke/sidekick.nvim",
    lazy = false,
    config = function(_, opts)
      require("rh.sidekick-rex").setup()
      require("sidekick").setup(opts)
    end,
    opts = {
      cli = {
        mux = {
          enabled = true,
          backend = vim.env.REX_BLOCK and not vim.env.TMUX and "rex" or "tmux",
          create = "split",
          split = { size = 0.4 },
        },
        picker = "telescope",
        tools = {
          pi = {
            cmd = { "pi" },
            is_proc = "\\<pi\\>",
            url = "https://github.com/earendil-works/pi",
            resume = { "--resume" },
            continue = { "--continue" },
            native_scroll = false,
          },
        },
      },
    },
    keys = {
      {
        "<leader>aa",
        function()
          require("sidekick.cli").toggle { name = "pi" }
        end,
        desc = "Sidekick Toggle CLI",
      },
      {
        "<c-.>",
        function()
          local mux = require("sidekick.config").cli.mux
          if mux.enabled and mux.backend == "rex" then
            require("rh.sidekick-rex").focus()
          else
            require("sidekick.cli").focus { filter = { attached = true } }
          end
        end,
        desc = "Sidekick Focus Attached Agent",
        mode = { "n", "t", "i", "x" },
      },
      {
        "<leader>ad",
        function()
          require("sidekick.cli").close { name = "pi" }
        end,
        desc = "Detach a CLI Session",
      },
      {
        "<leader>at",
        function()
          require("sidekick.cli").send { name = "pi", msg = "{this}" }
        end,
        mode = { "x", "n" },
        desc = "Send This",
      },
      {
        "<leader>af",
        function()
          require("sidekick.cli").send { name = "pi", msg = "{file}" }
        end,
        desc = "Send File",
      },
      {
        "<leader>av",
        function()
          require("sidekick.cli").send { name = "pi", msg = "{selection}" }
        end,
        mode = { "x" },
        desc = "Send Visual Selection",
      },
      {
        "<leader>ap",
        function()
          require("sidekick.cli").prompt { name = "pi" }
        end,
        mode = { "n", "x" },
        desc = "Sidekick Select Prompt",
      },
    },
  },
}
