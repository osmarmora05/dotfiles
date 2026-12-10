return {
  -- {
  --   "rebelot/kanagawa.nvim",
  --   config = function()
  --     -- Default options:
  --     require("kanagawa").setup({
  --       compile = false, -- enable compiling the colorscheme
  --       undercurl = true, -- enable undercurls
  --       commentStyle = { italic = true },
  --       functionStyle = {},
  --       keywordStyle = { italic = true },
  --       statementStyle = { bold = true },
  --       typeStyle = {},
  --       transparent = true, -- do not set background color
  --       dimInactive = false, -- dim inactive window `:h hl-NormalNC`
  --       terminalColors = true, -- define vim.g.terminal_color_{0,17}
  --       colors = { -- add/modify theme and palette colors
  --         palette = {},
  --         theme = { wave = {}, lotus = {}, dragon = {}, all = {} },
  --       },
  --       overrides = function(colors) -- add/modify highlights
  --         return {}
  --       end,
  --       theme = "wave", -- Load "wave" theme when 'background' option is not set
  --       background = { -- map the value of 'background' option to a theme
  --         dark = "wave", -- try "dragon" !
  --         light = "lotus",
  --       },
  --     })
  --   end,
  -- },
  -- {
  --   "Mofiqul/adwaita.nvim",
  --   config = function()
  --     vim.g.adwaita_transparent = true
  --   end,
  -- },
  -- {
  --   "navarasu/onedark.nvim",
  --   config = function()
  --     require("onedark").setup({
  --       style = "darker",
  --       transparent = true,
  --     })
  --   end,
  -- },
  -- {
  --   "Everblush/nvim",
  --   config = function()
  --     require("everblush").setup({
  --       transparent_background = true,
  --     })
  --   end,
  -- },
  --
  -- {
  --   "yorumicolors/yorumi.nvim",
  -- },

  {

    "malick-tammal/chroma.nvim",
    lazy = false,
    priority = 1000,
    dependencies = {
      "nvim-telescope/telescope.nvim",
    },

    config = function()
      require("chroma").setup({
        theme = "monokai-fusion",
        transparency = true,
      })
    end,
  },
  -- {
  --   "LazyVim/LazyVim",
  --   opts = {
  --     colorscheme = "chroma",
  --   },
  -- },
}
