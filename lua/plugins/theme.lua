return {
  "mcchrish/zenbones.nvim",
  dependencies = {
    "rktjmp/lush.nvim" -- Required for zenbones
  },
  lazy = false,
  priority = 1000,
  config = function()
    -- Use pre-generated highlights (compat) to avoid Lush runtime cost.
    vim.g.tokyobones_compat = 1

    -- Set background dark before colorscheme
    vim.opt.background = "dark"
    -- Apply tokyobones
    vim.cmd("colorscheme tokyobones")

    -- Brighter accents, keeping solid backgrounds for smoother rendering
    local hl = vim.api.nvim_set_hl
    hl(0, "FloatBorder", { fg = "#719cab" })
    hl(0, "NormalFloat", { bg = "#1A1B26" })
    hl(0, "TelescopeBorder", { fg = "#719cab" })
    hl(0, "TelescopePromptBorder", { fg = "#0db9d7" })
    hl(0, "CursorLineNr", { fg = "#FF8800", bold = true })
    hl(0, "LineNr", { fg = "#444b6a" })

    -- Flash.nvim highlights (smooth, non-pixelated feel)
    hl(0, "FlashLabel", { fg = "#0db9d7", bg = "NONE", bold = true })
    hl(0, "FlashMatch", { fg = "NONE", bg = "#2b2f45" })
    hl(0, "FlashCurrent", { fg = "NONE", bg = "#2b2f45" })
    hl(0, "FlashBackdrop", { fg = "#444b6a" })
  end,
}
