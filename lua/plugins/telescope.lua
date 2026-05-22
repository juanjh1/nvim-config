return {
  "nvim-telescope/telescope.nvim",
  dependencies = {
    "nvim-lua/plenary.nvim",
    { "nvim-telescope/telescope-fzf-native.nvim", build = "make" }
  },
  lazy = true,
  event = "VeryLazy",
  config = function()
    local telescope = require("telescope")
    local actions = require("telescope.actions")
    telescope.setup({
      defaults = {
        file_ignore_patterns = {
          "%.git/",
          "[/\\]%.git[/\\]",
          "^%.git/",
          "node_modules",
          "%.o",
          "%.a",
          "%.so"
        },
        vimgrep_arguments = {
          "rg",
          "--color=never",
          "--no-heading",
          "--with-filename",
          "--line-number",
          "--column",
          "--smart-case",
          "--hidden"
        },
        mappings = {
          i = {
            ["<C-j>"] = actions.move_selection_next,
            ["<C-k>"] = actions.move_selection_previous,
            ["<C-c>"] = actions.close,
            ["<Esc>"] = actions.close,
            ["<Tab>"] = actions.toggle_selection + actions.move_selection_worse,
            ["<S-Tab>"] = actions.toggle_selection + actions.move_selection_better,
          },
          n = { ["q"] = actions.close, ["<C-c>"] = actions.close }
        },
        results_title = false,
        sorting_strategy = "ascending",
        layout_config = {
          horizontal = {
            prompt_position = "top",
            preview_width = 0.55,
          },
          vertical = {
            mirror = false,
          },
          width = 0.87,
          height = 0.80,
          preview_cutoff = 120,
        },
        borderchars = {
           prompt =  { "─", "│", "─", "│", "╭", "╮", "╯", "╰" },
           results = { "─", "│", "─", "│", "╭", "╮", "╯", "╰" },
           preview = { "─", "│", "─", "│", "╭", "╮", "╯", "╰" },
        },
      },
      pickers = {
        find_files = { hidden = true, no_ignore = false },
        live_grep = { additional_args = function() return { "--hidden" } end },
        buffers = { theme = "dropdown", previewer = false },
      }
    })
    telescope.load_extension("fzf")
    
    -- Pickers keymaps
    vim.keymap.set('n', '<space>f', ":Telescope find_files<CR>", { noremap = true, silent = true })
    vim.keymap.set('n', '<space>b', ":Telescope live_grep<CR>",  { noremap = true, silent = true })
    vim.keymap.set('n', '<A-b>',    ":Telescope buffers<CR>",    { noremap = true, silent = true })
  end
}
