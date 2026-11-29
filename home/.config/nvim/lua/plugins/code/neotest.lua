-- Test runner under <leader>t* across Go, Rust, Python, and JS/TS.
-- neotest-golang v2 expects the nvim-treesitter `main` branch and gotestsum.
return {
  "nvim-neotest/neotest",
  dependencies = {
    "nvim-neotest/nvim-nio",
    "nvim-lua/plenary.nvim",
    "antoinemadec/FixCursorHold.nvim",
    { "fredrikaverpil/neotest-golang", version = "*" },
    "nvim-neotest/neotest-python",
    "nvim-neotest/neotest-jest",
    "marilari88/neotest-vitest",
  },
  keys = {
    { "<leader>tt", function() require("neotest").run.run() end, desc = "Test nearest" },
    { "<leader>tf", function() require("neotest").run.run(vim.fn.expand("%")) end, desc = "Test file" },
    { "<leader>ts", function() require("neotest").run.run({ suite = true }) end, desc = "Test package/suite" },
    { "<leader>tl", function() require("neotest").run.run_last() end, desc = "Re-run last test" },
    { "<leader>tS", function() require("neotest").run.stop() end, desc = "Stop test run" },
    { "<leader>to", function() require("neotest").output.open({ enter = true }) end, desc = "Test output" },
    { "<leader>tO", function() require("neotest").output_panel.toggle() end, desc = "Test output panel" },
    { "<leader>tv", function() require("neotest").summary.toggle() end, desc = "Test summary" },
    { "<leader>td", function() require("neotest").run.run({ strategy = "dap" }) end, desc = "Debug nearest test (dap)" },
  },
  config = function()
    require("neotest").setup({
      adapters = {
        require("neotest-golang")({
          runner = "gotestsum",
          dap_go_enabled = true, -- nvim-dap-go is set up in lua/plugins/code/dap.lua
        }),
        -- Rust discovery/commands come from rust-analyzer itself (do not add rouge8/neotest-rust)
        require("rustaceanvim.neotest"),
        require("neotest-python")({
          dap = { justMyCode = false },
        }),
        require("neotest-jest")({}),
        require("neotest-vitest"),
      },
    })
  end,
}