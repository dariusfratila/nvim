return {
  {
    'nvim-tree/nvim-tree.lua',
    lazy = false,
    dependencies = 'nvim-tree/nvim-web-devicons',
    config = function()
      -- kill netrw
      vim.g.loaded_netrw       = 1
      vim.g.loaded_netrwPlugin = 1

      require('nvim-tree').setup {
        git = { enable = true },
        renderer = {
          highlight_git = true,
          icons = {
            show = {
              file         = true,
              folder       = true,
              folder_arrow = true,
              git          = false, -- ascii git letters only (M, U…)
            },
            glyphs = {
              default = '-',       -- ascii file icon
              folder  = {          -- ascii folder arrows
                default       = '>',
                open          = 'v',
                arrow_closed = '>',
                arrow_open   = 'v',
              },
            },
          },
        },
      }
      pcall(function()
  require('nvim-web-devicons').set_icon({
    py = { icon = '*', color = '#112D5A', name = 'Py' },
  })
end)
    end,
  },
}
