return {
  "nvim-treesitter/nvim-treesitter",
  build = ":TSUpdate",
  lazy = false,
  config = function()
    local treesitter = require("nvim-treesitter")
    local languages = { "c", "lua", "python", "markdown" }

    -- adds the parser install directory to the runtimepath
    treesitter.setup()
    treesitter.install(languages)

    -- highlighting is not enabled automatically for every filetype
    vim.api.nvim_create_autocmd("FileType", {
      pattern = languages,
      callback = function()
        -- pcall: the parser may still be installing on the first start
        pcall(vim.treesitter.start)
      end,
    })
  end,
}
