return {
  "nvim-treesitter/nvim-treesitter",
  build = ":TSUpdate",
  event = "BufRead",
  config = function()
    local function is_large_buffer(buf)
      local max_filesize = 200 * 1024 -- 200 KB
      local ok, stats = pcall(vim.loop.fs_stat, vim.api.nvim_buf_get_name(buf))
      return ok and stats and stats.size > max_filesize
    end

    require("nvim-treesitter.configs").setup({
      ensure_installed = {
        "c", "lua", "python", "java", "markdown", "markdown_inline",
        "bash", "javascript", "typescript", "haskell", "yaml", "dockerfile"
      },
      highlight = {
        enable = true,
        use_languagetree = true,
        disable = function(_, buf)
          return is_large_buffer(buf)
        end,
      },
      indent = { enable = false },
      matchup = {
        enable = true, -- mandatory, enable extension
      },
      textobjects = {
        select = {
          enable = true,
          lookahead = true,
          keymaps = {
            ["af"] = "@function.outer",
            ["if"] = "@function.inner",
            ["ac"] = "@class.outer",
            ["ic"] = "@class.inner",
          },
        },
        move = {
          enable = true,
          set_jumps = true,
          goto_next_start = {
            ["]m"] = "@function.outer",
            ["]]"] = "@class.outer",
          },
          goto_previous_start = {
            ["[m"] = "@function.outer",
            ["[["] = "@class.outer",
          },
        },
      }
    })
  end
}
