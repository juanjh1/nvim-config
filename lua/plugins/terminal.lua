return {
  "akinsho/toggleterm.nvim",
  version = "*",
  lazy = true,
  cmd = { "ToggleTerm", "TermExec", "TermSelect" },
  keys = { [[<c-\>]], "<leader>tf", "<leader>th", "<leader>tv", "<leader>tg", "<leader>t1", "<leader>t2", "<leader>t3", "<leader>ts" },
  config = function()
    require("toggleterm").setup({
      size = function(term)
        if term.direction == "horizontal" then
          return 15
        elseif term.direction == "vertical" then
          return vim.o.columns * 0.4
        end
      end,
      open_mapping = [[<c-\>]],
      hide_numbers = true,
      shade_terminals = false,
      shading_factor = 2,
      start_in_insert = true,
      insert_mappings = true,
      persist_size = true,
      direction = "horizontal",
      close_on_exit = true,
      shell = "pwsh",
      float_opts = {
        border = "curved",
        winblend = 0,
      },
    })

    local Terminal = require("toggleterm.terminal").Terminal

    -- Custom terminal toggles
    local lazygit = Terminal:new({
      cmd = "lazygit",
      dir = "git_dir",
      direction = "float",
      float_opts = {
        border = "double",
      },
      -- function to run on opening the terminal
      on_open = function(term)
        vim.cmd("startinsert!")
        vim.api.nvim_buf_set_keymap(term.bufnr, "n", "q", "<cmd>close<CR>", { noremap = true, silent = true })
      end,
    })

    function _LAZYGIT_TOGGLE()
      lazygit:toggle()
    end

    -- Keymaps
    local opts = { noremap = true, silent = true }
    vim.keymap.set("n", "<leader>tf", "<cmd>ToggleTerm direction=float<cr>", opts)
    vim.keymap.set("n", "<leader>th", "<cmd>ToggleTerm direction=horizontal<cr>", opts)
    vim.keymap.set("n", "<leader>tv", "<cmd>ToggleTerm direction=vertical<cr>", opts)
    vim.keymap.set("n", "<leader>tg", "<cmd>lua _LAZYGIT_TOGGLE()<cr>", opts)

    -- Múltiples terminales
    vim.keymap.set("n", "<leader>t1", "<cmd>1ToggleTerm direction=horizontal<cr>", opts)
    vim.keymap.set("n", "<leader>t2", "<cmd>2ToggleTerm direction=horizontal<cr>", opts)
    vim.keymap.set("n", "<leader>t3", "<cmd>3ToggleTerm direction=horizontal<cr>", opts)
    vim.keymap.set("n", "<leader>ts", "<cmd>TermSelect<cr>", opts)

    -- Better navigation
    function _G.set_terminal_keymaps()
      local map_opts = { buffer = 0 }
      vim.keymap.set("t", "<esc>", [[<C-\><C-n>]], map_opts)
      vim.keymap.set("t", "jk", [[<C-\><C-n>]], map_opts)
      vim.keymap.set("t", "<C-h>", [[<Cmd>wincmd h<CR>]], map_opts)
      vim.keymap.set("t", "<C-j>", [[<Cmd>wincmd j<CR>]], map_opts)
      vim.keymap.set("t", "<C-k>", [[<Cmd>wincmd k<CR>]], map_opts)
      vim.keymap.set("t", "<C-l>", [[<Cmd>wincmd l<CR>]], map_opts)
      vim.keymap.set("t", "<C-w>", [[<C-\><C-n><C-w>]], map_opts)
    end

    local term_group = vim.api.nvim_create_augroup("ToggleTermKeymaps", { clear = true })
    vim.api.nvim_create_autocmd("TermOpen", {
      group = term_group,
      pattern = "term://*",
      callback = function()
        set_terminal_keymaps()
      end,
    })
  end,
}
