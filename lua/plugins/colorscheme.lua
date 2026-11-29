-- Use Everforest with the dark, hard-contrast palette instead of LazyVim's
-- default Tokyo Night.
return {
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "everforest",
    },
  },
  {
    "neanias/everforest-nvim",
    -- The repo is named everforest-nvim, but its Lua module is `everforest`.
    main = "everforest",
    lazy = false,
    priority = 1000,
    init = function()
      vim.o.background = "dark"
    end,
    opts = {
      background = "hard",
    },
  },
}
