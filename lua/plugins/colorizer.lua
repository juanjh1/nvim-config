return {
  "NvChad/nvim-colorizer.lua",
  lazy = true,
  ft = {
    "css",
    "html",
    "javascript",
    "typescript",
    "json",
    "lua",
    "markdown",
  },
  config = function()
    require("colorizer").setup({
      filetypes = {
        "css",
        "html",
        "javascript",
        "typescript",
        "json",
        "lua",
        "markdown",
      },
      user_default_options = {
        RGB = true,
        RRGGBB = true,
        names = false,
        RRGGBBAA = true,
        AARRGGBB = false,
        rgb_fn = true,
        hsl_fn = true,
        css = false,
        css_fn = false,
        mode = "background",
        always_update = false, -- Don't continuously update (performance)
        tailwind = false, -- Disable Tailwind parsing for speed
        sass = { enable = true, parsers = { "css" } },
      },
    })
  end
}
