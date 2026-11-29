-- Debugging for every language in the stack:
--   go            -> leoluz/nvim-dap-go      (delve)
--   python        -> mfussenegger/nvim-dap-python (debugpy, configured in languages/python.lua)
--   c/cpp/rust    -> jay-babu/mason-nvim-dap (codelldb)
--   js/ts         -> pwa-node                (js-debug-adapter)
-- Loaded at startup (no lazy trigger) so neotest's `strategy = "dap"` and the
-- <leader>td mapping always have adapters available.
local function map(mode, lhs, rhs, desc)
  vim.keymap.set(mode, lhs, rhs, { desc = desc })
end

return {
  "mfussenegger/nvim-dap",
  dependencies = {
    "rcarriga/nvim-dap-ui",
    "nvim-neotest/nvim-nio",
    "theHamsta/nvim-dap-virtual-text",
    "leoluz/nvim-dap-go",
    { "jay-babu/mason-nvim-dap.nvim", dependencies = { "williamboman/mason.nvim" } },
  },
  config = function()
    local dap = require("dap")
    local dapui = require("dapui")

    -- Gutter indicators for breakpoints and stopped execution line
    vim.fn.sign_define("DapBreakpoint", { text = "●", texthl = "DiagnosticError" })
    vim.fn.sign_define("DapBreakpointCondition", { text = "◆", texthl = "DiagnosticWarn" })
    vim.fn.sign_define("DapLogPoint", { text = "◉", texthl = "DiagnosticInfo" })
    vim.fn.sign_define("DapStopped", { text = "→", texthl = "DiagnosticOk", linehl = "Visual" })

    -- codelldb (rust/c/cpp) uses mason-nvim-dap default handler;
    -- python is handled by nvim-dap-python (languages/python.lua), go by nvim-dap-go.
    require("mason-nvim-dap").setup({
      ensure_installed = { "python", "codelldb" },
      automatic_installation = true,
      handlers = {
        function(config)
          require("mason-nvim-dap").default_setup(config)
        end,
        python = function() end,
      },
    })
    require("dap-go").setup()

    -- javascript/typescript via js-debug-adapter (mason-nvim-dap has no
    -- built-in pwa-node configuration, so it is declared explicitly here).
    dap.adapters["pwa-node"] = {
      type = "server",
      host = "localhost",
      port = "${port}",
      executable = { command = "js-debug-adapter", args = { "${port}" } },
    }
    for _, ft in ipairs({ "javascript", "typescript", "javascriptreact", "typescriptreact" }) do
      dap.configurations[ft] = {
        {
          type = "pwa-node",
          request = "launch",
          name = "Launch file",
          program = "${file}",
          cwd = "${workspaceFolder}",
        },
        {
          type = "pwa-node",
          request = "attach",
          name = "Attach to process",
          processId = require("dap.utils").pick_process,
          cwd = "${workspaceFolder}",
        },
      }
    end

    dapui.setup()
    require("nvim-dap-virtual-text").setup()

    -- Open/close debug UI automatically with session lifecycle
    dap.listeners.after.event_initialized["dapui"] = function() dapui.open() end
    dap.listeners.before.event_terminated["dapui"] = function() dapui.close() end
    dap.listeners.before.event_exited["dapui"] = function() dapui.close() end

    -- Debug controls under <leader>d*
    map("n", "<leader>db", dap.toggle_breakpoint, "Toggle breakpoint")
    map("n", "<leader>dB", function()
      dap.set_breakpoint(vim.fn.input("Breakpoint condition: "))
    end, "Conditional breakpoint")
    map("n", "<leader>dL", function()
      dap.set_breakpoint(nil, nil, vim.fn.input("Log point message: "))
    end, "Logpoint")
    map("n", "<leader>dX", dap.clear_breakpoints, "Clear all breakpoints")
    map("n", "<leader>dx", function()
      dap.list_breakpoints()
      vim.cmd("Trouble qflist toggle")
    end, "List breakpoints")
    map("n", "<leader>dc", dap.continue, "Continue / start")
    map("n", "<leader>dC", dap.run_to_cursor, "Run to cursor")
    map("n", "<leader>dn", dap.step_over, "Step over")
    map("n", "<leader>di", dap.step_into, "Step into")
    map("n", "<leader>do", dap.step_out, "Step out")
    map("n", "<leader>dr", dap.repl.toggle, "Toggle REPL")
    map("n", "<leader>du", dapui.toggle, "Toggle debug UI")
    map({ "n", "x" }, "<leader>de", function() dapui.eval() end, "Evaluate expression")
    map("n", "<leader>dt", dap.terminate, "Terminate session")
    map("n", "<leader>dl", dap.run_last, "Run last config")
  end,
}