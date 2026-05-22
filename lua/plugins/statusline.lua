return {
  "nvim-lualine/lualine.nvim",
  lazy = true,
  event = "VeryLazy",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  config = function()
    local lsp_names = ""
    local last_lsp_check = 0
    local function lsp_status()
      local now = vim.loop.now()
      if now - last_lsp_check > 2000 then -- Cache for 2 seconds
        last_lsp_check = now
        local clients = vim.lsp.get_clients({ bufnr = 0 })
        if #clients == 0 then
          lsp_names = ""
        else
          local names = {}
          for _, client in ipairs(clients) do
            table.insert(names, client.name)
          end
          lsp_names = "󰒋 " .. table.concat(names, ", ")
        end
      end
      return lsp_names
    end

    local function selectioncount()
      local mode = vim.fn.mode()
      if mode == "v" or mode == "V" or mode == " " then
        local starts = vim.fn.line("v")
        local ends = vim.fn.line(".")
        local count = math.abs(ends - starts) + 1
        return string.format("󰒅 %d", count)
      end
      return ""
    end

    require("lualine").setup({
      options = {
        theme = "tokyobones",
        component_separators = { left = "", right = "" },
        section_separators = { left = "", right = "" },
        globalstatus = true,
        refresh = { statusline = 1000, tabline = 1000, winbar = 1000 },
      },
      sections = {
        lualine_a = {
          { "mode",
            fmt = function(str) return str:sub(1, 1) end,
            separator = { right = "" },
          }
        },
        lualine_b = {
          { "branch", icon = "" },
          { "diff",
            symbols = { added = " ", modified = " ", removed = " " },
          },
        },
        lualine_c = {
          { "filename", path = 1, file_status = true, newfile_status = true, symbols = { modified = " ●", readonly = " 󰌾" } },
        },
        lualine_x = {
          { "encoding", cond = function() return vim.opt.fileencoding:get() ~= "utf-8" end },
          { lsp_status },
          { "diagnostics",
            symbols = { error = " ", warn = " ", info = " ", hint = "󰌵 " },
          },
          "filetype",
        },
        lualine_y = {
          { "searchcount", maxcount = 999, timeout = 500 },
          { selectioncount },
          { "progress", separator = { left = "" } },
        },
        lualine_z = {
          { "location", separator = { left = "" } },
        },
      },
      inactive_sections = {
        lualine_c = { { "filename", path = 1 } },
        lualine_x = { "location" },
      },
    })
  end
}
