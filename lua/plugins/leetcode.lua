return {
  "kawre/leetcode.nvim",
  build = ":TSUpdate html",
  lazy = true,
  cmd = "Leet", -- Solo carga cuando uses :Leet (más optimizado)
  dependencies = {
    "nvim-lua/plenary.nvim",
    "MunifTanjim/nui.nvim",
  },
  opts = {
    lang = "python3",
  },
}
