-- Plugins that affect the user interface

return {

  -- Treesitter
  {
    'nvim-treesitter/nvim-treesitter',
    branch = 'main',
    lazy = false,
    build = ':TSUpdate',
    config = function()
      vim.api.nvim_create_autocmd('FileType', {
        group = vim.api.nvim_create_augroup('dotfiles_treesitter', { clear = true }),
        callback = function(event)
          -- Filetypes without an installed parser can use regular syntax.
          pcall(vim.treesitter.start, event.buf)
        end,
      })
    end,
  },

  -- colorscheme
  {
    "olimorris/onedarkpro.nvim",
    lazy=false,
    priority=1000,
    opts = {
      colors = {
        dark_yellow = "require('onedarkpro.helpers').darken('yellow', 10, 'onedark')"
      },
      highlights = {
        -- Highlighting every variable is far far too colourful
        ["@variable"] = { },
        -- Dark mode search is hard to see
        Search = { fg = '${black}', bg = '${dark_yellow}' },
      },
    },
  },

  -- Markdown prettifier
  {
      'MeanderingProgrammer/markdown.nvim',
      dependencies = { 'nvim-treesitter/nvim-treesitter' },
      opts = {},
  },

  -- Status line
  {
    'nvim-lualine/lualine.nvim',
    opts = {
      options = {
        icons_enabled = true,
        component_separators = '|',
        section_separators = '',
      },
      sections = {
        lualine_a = {'mode'},
        lualine_b = {'branch', 'diff', 'diagnostics'},
        lualine_c = {'filename'},
        lualine_x = {'copilot', 'filetype'},
        lualine_y = {'progress'},
        lualine_z = {'location'}
      },
    },
    requires = { 'nvim-tree/nvim-web-devicons', opt = true },
  },

  -- Smooth scrolling
  {
    'karb94/neoscroll.nvim',
    lazy = false,
    opts = {} ;
  },
}
