-- Disable unnecessary providers for faster startup on Windows
vim.g.loaded_node_provider = 0
vim.g.loaded_perl_provider = 0
vim.g.loaded_ruby_provider = 0
vim.g.loaded_python3_provider = 0

-- Enable Lua module loader cache for faster startup (Neovim 0.9+)
if vim.loader and vim.loader.enable then
    vim.loader.enable()
end

-- Disable matchparen (we use vim-matchup which is faster)
vim.g.loaded_matchparen = 1

-- UI Principal
vim.opt.number          = true
vim.opt.relativenumber  = true
vim.opt.cursorline      = true
vim.opt.cursorlineopt   = "number" -- Solo colorear el número, no toda la línea (evita lag)
vim.opt.cursorcolumn    = false
vim.opt.termguicolors   = true
vim.opt.signcolumn      = "yes:2"
vim.opt.wrap            = false
vim.opt.linebreak       = false
vim.opt.breakindent     = true
vim.opt.guicursor:append("a:blinkon0")

-- Comportamiento
vim.opt.clipboard       = "unnamedplus" -- Sincronización con el portapapeles de Windows
vim.opt.scrolloff       = 3
vim.opt.sidescrolloff   = 3
vim.opt.splitright      = true
vim.opt.splitbelow      = true
vim.opt.mouse           = "a"
vim.opt.mousefocus      = true

-- Performance (minimal visual changes)
vim.opt.updatetime      = 400  -- Fewer background triggers, smoother UI
vim.opt.timeoutlen      = 400  -- Slightly higher to reduce pressure
vim.opt.ttimeoutlen     = 10
vim.opt.lazyredraw      = true -- Avoid redraw during macros/scripts
vim.opt.synmaxcol       = 200  -- Limit syntax highlight on very long lines

-- Almacenamiento
vim.opt.undofile        = true
vim.opt.undodir         = vim.fn.stdpath("data") .. "/undo"
vim.opt.swapfile        = false
vim.opt.backup          = false

-- Búsqueda
vim.opt.ignorecase      = true
vim.opt.smartcase       = true
vim.opt.hlsearch        = true
vim.opt.incsearch       = true

-- Indentación
vim.opt.expandtab       = true
vim.opt.shiftwidth      = 2
vim.opt.tabstop         = 2
vim.opt.softtabstop     = 2
vim.opt.autoindent      = true
vim.opt.smartindent     = true

-- Visual
vim.opt.showmode        = false
vim.opt.showmatch       = false
vim.opt.matchtime       = 4
vim.opt.virtualedit     = "block"

-- Cmd height line
vim.opt.cmdheight = 0
vim.opt.laststatus = 3

-- Leader keys
vim.g.mapleader                 = ";"
vim.g.maplocalleader            = ","

-- Optimized shell for Windows
if vim.fn.has("win32") == 1 then
    vim.opt.shell = "pwsh"
    vim.opt.shellcmdflag = "-NoLogo -NoProfile -Command"
    vim.opt.shellquote = ""
    vim.opt.shellxquote = ""
    vim.opt.shellpipe = "|"
    vim.opt.shellredir = ">"
end

-- idk
-- Let the terminal host provide these instead of hardcoding them
-- vim.env.TERM = "xterm-256color"
-- vim.env.TERM_PROGRAM = "WezTerm"
-- vim.env.COLORTERM = "truecolor"

-- Setup lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
    vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable",
        lazypath,
    })
end
vim.opt.rtp:prepend(lazypath)

-- Load plugins from lua/plugins directory
require("lazy").setup("plugins", {
    performance = {
        cache = { enabled = true },
        rtp = {
            disabled_plugins = {
                "gzip",
                "matchit",
                "matchparen",
                "netrwPlugin",
                "tarPlugin",
                "tohtml",
                "tutor",
                "zipPlugin",
                "rrhelper",
                "vimball",
                "vimballPlugin",
                "getscript",
                "getscriptPlugin",
                "logipat",
                "spellfile_plugin",
                "editorconfig",
                "man",
                "osc52",
                "rplugin",
                "spellfile",
            },
        },
    },
})

-- Global keybindings
local opts = { noremap = true, silent = true }

-- Mejor navegación con j/k
vim.keymap.set('n', 'j', "v:count == 0 ? 'gj' : 'j'", { noremap = true, expr = true })
vim.keymap.set('n', 'k', "v:count == 0 ? 'gk' : 'k'", { noremap = true, expr = true })

-- Edición rápida
vim.keymap.set('n', '<leader>w', "<cmd>w<CR>", opts)
vim.keymap.set('n', '<leader>q', "<cmd>q<CR>", opts)

-- Borrar sin cambiar registro
vim.keymap.set('n', 'x', '"_x', opts)
vim.keymap.set('n', 'X', '"_X', opts)

-- Mantener registro al pegar en visual
vim.keymap.set('x', 'p', '"_dP', opts)

-- Duplicar línea
vim.keymap.set('n', '<C-d>', '<cmd>normal! yyp<CR>', opts)

-- Navegar entre windows
vim.keymap.set('n', '<C-h>', '<C-w>h', opts)
vim.keymap.set('n', '<C-j>', '<C-w>j', opts)
vim.keymap.set('n', '<C-k>', '<C-w>k', opts)
vim.keymap.set('n', '<C-l>', '<C-w>l', opts)

-- Resize windows
vim.keymap.set('n', '<C-Up>', '<cmd>resize +2<CR>', opts)
vim.keymap.set('n', '<C-Down>', '<cmd>resize -2<CR>', opts)
vim.keymap.set('n', '<C-Left>', '<cmd>vertical resize -2<CR>', opts)
vim.keymap.set('n', '<C-Right>', '<cmd>vertical resize +2<CR>', opts)

vim.keymap.set('n', '<space>z', '<cmd>vsplit<CR>', opts)

-- Diagnostics configuration
vim.diagnostic.config({
    virtual_text = { source = "if_many", spacing = 4 },
    signs = {
        text = {
            [vim.diagnostic.severity.ERROR] = "x",
            [vim.diagnostic.severity.WARN] = "▲",
            [vim.diagnostic.severity.INFO] = "->",
            [vim.diagnostic.severity.HINT] = "!",
        },
    },
    underline = false,
    update_in_insert = false,
    severity_sort = true,
    float = {
        border = "rounded",
        source = "always",
        header = "",
        prefix = "",
    }
})
-- Force line numbers and relative numbers for standard buffers
local excluded_ft = { alpha = true, oil = true, toggleterm = true, lazy = true, mason = true }
local perf_insert_group = vim.api.nvim_create_augroup("PerfInsert", { clear = true })

local function perf_is_eligible()
    return vim.bo.buftype == "" and not excluded_ft[vim.bo.filetype] and not vim.b.large_file
end

local function perf_save_state(buf)
    local diag_enabled = true
    if vim.diagnostic.is_enabled then
        local ok, enabled = pcall(vim.diagnostic.is_enabled, buf)
        if ok then
            diag_enabled = enabled
        end
    end
    vim.b[buf].perf_saved = {
        cursorline = vim.wo.cursorline,
        relativenumber = vim.wo.relativenumber,
        diagnostics = diag_enabled,
    }
end

local function perf_restore_state(buf)
    local state = vim.b[buf].perf_saved
    if not state then
        return
    end
    vim.opt_local.cursorline = state.cursorline
    vim.opt_local.relativenumber = state.relativenumber
    if state.diagnostics then
        vim.diagnostic.enable(true, { bufnr = buf })
    else
        vim.diagnostic.enable(false, { bufnr = buf })
    end
end
local function is_large_file(buf)
    local max_filesize = 200 * 1024 -- 200 KB
    local ok, stats = pcall(vim.loop.fs_stat, vim.api.nvim_buf_get_name(buf))
    return ok and stats and stats.size > max_filesize
end

local function apply_large_file_opts(buf)
    if not is_large_file(buf) then
        return
    end
    vim.b[buf].large_file = true
    vim.opt_local.cursorline = false
    vim.opt_local.relativenumber = false
    vim.opt_local.signcolumn = "no"
    vim.diagnostic.enable(false, { bufnr = buf })
end

-- Reduce redraw work while typing (minimal visual change)
vim.api.nvim_create_autocmd("InsertEnter", {
    group = perf_insert_group,
    callback = function(args)
        if not perf_is_eligible() then
            return
        end
        perf_save_state(args.buf)
        vim.opt_local.cursorline = false
        vim.opt_local.relativenumber = false
        vim.diagnostic.enable(false, { bufnr = args.buf })
    end,
})

vim.api.nvim_create_autocmd("InsertLeave", {
    group = perf_insert_group,
    callback = function(args)
        if not perf_is_eligible() then
            return
        end
        perf_restore_state(args.buf)
    end,
})
vim.api.nvim_create_autocmd({ "BufEnter", "BufWinEnter" }, {
    callback = function()
        local buftype = vim.bo.buftype
        local filetype = vim.bo.filetype
        if buftype == "" and not excluded_ft[filetype] then
            vim.opt_local.number = true
            vim.opt_local.relativenumber = true
        end
    end,
})

vim.api.nvim_create_autocmd("BufReadPost", {
    callback = function(args)
        apply_large_file_opts(args.buf)
    end,
})


