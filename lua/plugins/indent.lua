return {
  "lukas-reineke/indent-blankline.nvim",
  main = "ibl",
  lazy = true,
  event = "BufRead",
  config = function()
    local function disable_on_large_file(buf)
      local max_filesize = 200 * 1024 -- 200 KB
      local ok, stats = pcall(vim.loop.fs_stat, vim.api.nvim_buf_get_name(buf))
      if ok and stats and stats.size > max_filesize then
        vim.b[buf].ibl_disable = true
      end
    end

    require("ibl").setup {
      indent = { char = "▏" },
      scope = {
        enabled = true,
        show_start = false,
        show_end = false,
        highlight = { "Function", "Label" },
      },
      exclude = {
        filetypes = {
          "help",
          "terminal",
          "alpha"
        },
        buftypes = { "terminal" },
      },
    }

    vim.api.nvim_create_autocmd("BufReadPost", {
      callback = function(args)
        disable_on_large_file(args.buf)
      end,
    })
  end
}
