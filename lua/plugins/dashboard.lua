return {
  'nvimdev/dashboard-nvim',
  event = 'VimEnter',
  config = function()
    require('dashboard').setup {
      config = {
        header = {
[[███████╗██╗   ██╗██████╗ ██╗     ██╗███╗   ███╗███████╗████████╗███████╗██╗  ██╗████████╗]],
[[██╔════╝██║   ██║██╔══██╗██║     ██║████╗ ████║██╔════╝╚══██╔══╝██╔════╝╚██╗██╔╝╚══██╔══╝]],
[[███████╗██║   ██║██████╔╝██║     ██║██╔████╔██║█████╗     ██║   █████╗   ╚███╔╝    ██║   ]],
[[╚════██║██║   ██║██╔══██╗██║     ██║██║╚██╔╝██║██╔══╝     ██║   ██╔══╝   ██╔██╗    ██║   ]],
[[███████║╚██████╔╝██████╔╝███████╗██║██║ ╚═╝ ██║███████╗   ██║   ███████╗██╔╝ ██╗   ██║   ]],
[[╚══════╝ ╚═════╝ ╚═════╝ ╚══════╝╚═╝╚═╝     ╚═╝╚══════╝   ╚═╝   ╚══════╝╚═╝  ╚═╝   ╚═╝   ]],
          "───────────────────────────────────────────────────",
          "Happy Coding with NeoSublimeTxt!",
        },
        week_header = {
          concat
        },
        shortcut = {
          { desc = '󰊳 init.lua', 
            group = '@property', 
            action = 'edit ~/.config/nvim/init.lua', 
            key = 'e' 
          },
          {
            icon = ' ',
            icon_hl = '@variable',
            desc = 'Files',
            group = 'Label',
            action = 'Telescope find_files',
            key = 'f',
          },
          {
            desc = ' Projects',
            group = 'DiagnosticHint',
            action = 'Telescope projects',
            key = 'p',
          },
          {
            desc = ' Oldfiles',
            group = 'Number',
            action = 'Telescope oldfiles',
            key = 'o',
          },
        },
        footer = {
          os.date("今天是 %Y年%m月%d日，%A"),
         "Neovim is ready! Happy coding!",
        },
      },
    }
  end,
  dependencies = { {'nvim-tree/nvim-web-devicons'}}
}
