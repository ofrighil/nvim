vim.api.nvim_create_autocmd("User", {
  group = vim.api.nvim_create_augroup("user-treesitter-parsers", { clear = true }),
  pattern = "TSUpdate",
  callback = function()
    require("nvim-treesitter.parsers").dafny = {
      install_info = {
        url = "https://github.com/hath995/tree-sitter-dafny",
        queries = "queries",
      },
    }
  end,
})

vim.pack.add({
  { src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },
  { src = "https://github.com/nvim-treesitter/nvim-treesitter-textobjects", version = "main" },
})

require("nvim-treesitter").setup({})
require("nvim-treesitter-textobjects").setup({
  select = { lookahead = true },
})

vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("user-treesitter", { clear = true }),
  callback = function(args)
    pcall(vim.treesitter.start, args.buf)
  end,
})
