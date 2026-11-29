-- Python IDE tooling: virtualenv switcher (uv/venv/poetry/conda) and
-- pytest/unittest debugging via debugpy. Buffer-local <leader>l* keys live in
-- after/ftplugin/python.lua.
return {
  {
    "linux-cultist/venv-selector.nvim",
    branch = "main",
    ft = "python",
    cmd = "VenvSelect",
    opts = {
      options = {
        picker = "snacks",
      },
    },
  },
  {
    "mfussenegger/nvim-dap-python",
    ft = "python",
    dependencies = { "mfussenegger/nvim-dap" },
    config = function()
      local mason_py = vim.fn.stdpath("data") .. "/mason/packages/debugpy/venv/bin/python"
      local python_bin = vim.uv.fs_stat(mason_py) and mason_py or "python3"
      require("dap-python").setup(python_bin)
    end,
  },
}