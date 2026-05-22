return {
  "goolord/alpha-nvim",
  lazy = true,
  cond = function()
    return vim.fn.argc() == 0
  end,
  dependencies = {
    'nvim-tree/nvim-web-devicons',
  },
  config = function()
    local dashboard = require("alpha.themes.dashboard")
    dashboard.section.buttons.val = {
      dashboard.button("e", "  Open File Manager", "<cmd>Oil<cr>"),
    }
    dashboard.section.header.val = {
      "      Don't fear          ;::::;                 ",
      "                        ;::::; :;                ",
      "                      ;:::::'   :;               ",
      "                     ;:::::;     ;.",
      "                    ,:::::'       ;           OOO\\        I hate you,",
      "                    ::::::;       ;          OOOOO\\       You hate me,",
      "                    ;:::::;       ;         OOOOOOOO      We're a disfunctional",
      "                   ,;::::::;     ;'         / OOOOOOO     Family",
      "                 ;:::::::::`. ,,,;.        /  / DOOOOOO",
      "               .';:::::::::::::::::;,     /  /     DOOOO",
      "              ,::::::;::::::;;;;::::;,   /  /        DOOO",
      "             ;`::::::`'::::::;;;::::: ,#/  /          DOOO",
      "             :`:::::::`;::::::;;::: ;::#  /            DOOO",
      "             ::`:::::::`;:::::::: ;::::# /              DOO",
      "             `:`:::::::`;:::::: ;::::::#/               DOO    Politically",
      "              :::`:::::::`;; ;:::::::::##                OO        Incorrect",
      "              ::::`:::::::`;::::::::;:::#                OO",
      "              `:::::`::::::::::::;'`:;::#                O",
      "               `:::::`::::::::;' /  / `:#                     Rated R",
      "                ::::::`:::::;'  /  /   `#",
    }
    require("alpha").setup(dashboard.config)
  end
}
