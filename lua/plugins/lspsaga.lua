return {
  "nvimdev/lspsaga.nvim",
  dependencies = {
    'nvim-treesitter/nvim-treesitter',
    'nvim-tree/nvim-web-devicons',
  },
  branch = "main",
  lazy = true,
  event = "LspAttach", -- Solo carga cuando LSP se conecta
  config = function()
    require("lspsaga").setup({
      border = "rounded",
      lightbulb = { enable = false }, -- Ya desactivado, bien
      signature = { enable = true },
      definition = {
        edit = "<C-c>o",
        vsplit = "<C-c>v",
        split = "<C-c>s",
        tabe = "<C-c>t",
      },
      symbol_in_winbar = {
        enable = false, -- Avoid E539 with templates containing '%' tokens (e.g. Jinja/Django)
        show_file = true,
        color_mode = true,
      }
    })
    vim.keymap.set("n", "gh", "<cmd>Lspsaga hover_doc<CR>", { silent = true })
    vim.keymap.set("n", "gp", function() vim.cmd("belowright vsplit") vim.lsp.buf.definition() end, { silent = true })
    vim.keymap.set("n", "<leader>sl", "<cmd>Lspsaga show_line_diagnostics<CR>", { silent = true })
  end,
}
