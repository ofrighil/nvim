vim.api.nvim_create_autocmd({ "BufReadPre", "BufNewFile" }, {
  group = vim.api.nvim_create_augroup("user-lean", { clear = true }),
  pattern = "*.lean",
  once = true,
  callback = function()
    vim.g.lean_config = { mappings = true }
    vim.pack.add({ "https://github.com/julian/lean.nvim" })
  end,
})
