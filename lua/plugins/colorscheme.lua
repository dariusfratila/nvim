return {
  {
    'rose-pine/neovim',
    name = 'rose-pine',
    lazy = false,
    priority = 1000,
    config = function()
      require('rose-pine').setup {
        transparent_background = true,
        extend_background_behind_borders = true,
        styles = {
          italic = false,
          transparency = true,
        },
        palette = {
          main = {
            _nc         = '#16141f',
            leaf        = '#95b1ac',
            text        = '#ffffff',
            gold        = '#d4b7a6',
            pine        = '#8b8f87',
            foam        = '#c6d3cc',
            iris        = '#706a73',
            rose        = '#d9b9b9',
            love        = '#b77782',
            base        = '#030b16',
            overlay     = '#222222',
            highlight_low    = '#000000',
            highlight_high   = '#2b2b2b',
            muted       = '#6d696c',
            highlight_medium = '#2b2b2b',
            surface     = '#2b2b2b',
            subtle      = '#95939c',
            none        = 'NONE',
          },
        },
        highlight_groups = {
          Comment = { italic = true },
        },
      }

      vim.cmd 'colorscheme rose-pine'
    end,
  },
}
