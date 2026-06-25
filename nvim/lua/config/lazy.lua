

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
    local lazyrepo = "https://github.com/folke/lazy.nvim.git"
    local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
    if vim.v.shell_error ~= 0 then
        vim.api.nvim_echo({
            { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
            { out, "WarningMsg" },
            { "\nPress any key to exit..." },
        }, true, {})
        vim.fn.getchar()
        os.exit(1)
    end
end
vim.opt.rtp:prepend(lazypath)
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

require("lazy").setup({
    spec = {
        {
            'nvim-telescope/telescope.nvim', tag = '0.1.8',
            dependencies = { 'nvim-lua/plenary.nvim' }
        },
        {
            "folke/tokyonight.nvim",
            lazy = false,
            priority = 1000,
            opts = {},
            config = function ()
                require("tokyonight").setup({
                    style = "night",
                    on_colors = function (colors)
                        colors.bg = "#000000"
                    end})
                end
        },
        {"nvim-treesitter/nvim-treesitter", branch = "master", build = ":TSUpdate",
        config = function ()
            require'nvim-treesitter.configs'.setup {
                -- A list of parser names, or "all" (the listed parsers MUST always be installed)
                ensure_installed = { "c", "lua", "rust", "vim", "vimdoc", "query", "markdown","templ", "markdown_inline", "go", "html"},

                -- Install parsers synchronously (only applied to `ensure_installed`)
                sync_install = false,

                -- Automatically install missing parsers when entering buffer
                -- Recommendation: set to false if you don't have `tree-sitter` CLI installed locally
                auto_install = false,
                highlight = {
                    enable = true,
                    disable = { "c", "rust" },
                    additional_vim_regex_highlighting = false,
                },
            }
        end
    },
    {
        "williamboman/mason.nvim",
        config = function()
            require("mason").setup()
        end
    },
    { "williamboman/mason-lspconfig.nvim",
    config = function()
        require("mason-lspconfig").setup({
            ensure_installed = {"lua_ls", "rust_analyzer", "clangd"}			})
        end
    },
    {
        'saghen/blink.cmp',
        dependencies = { 'rafamadriz/friendly-snippets' },

        version = '1.*',

        opts = {
            keymap = { preset = 'super-tab' },

            menu = {
                auto_show = false
            },

            appearance = {
                nerd_font_variant = 'mono'
            },

            completion = { documentation = { auto_show = false },
            trigger = {
                show_on_keyword = false,
                show_on_trigger_character = false,
            },
            menu = {
                auto_show = false,
            },
        },

        sources = {
            default = { 'lsp', 'path', 'snippets', 'buffer' },
        },
        signature = { enabled = true },
        fuzzy = { implementation = "prefer_rust_with_warning" },
        },
        opts_extend = { "sources.default" }
    },
    {"neovim/nvim-lspconfig",
    dependencies = {'saghen/blink.cmp'},
    config = function()
        local capabilities = require("blink.cmp").get_lsp_capabilities()
        vim.lsp.config(
            "*",
            {
                capabilities = capabilities
            }
        )
        vim.lsp.enable({
            'templ',
            'rust_analyzer',
            'clangd',
        })
        vim.keymap.set('n', '<leader>k', vim.lsp.buf.hover, {})
        vim.keymap.set('n', '<leader>ck', vim.lsp.buf.code_action, {})
    end
},
{
    'stevearc/oil.nvim',
    dependencies = { { "echasnovski/mini.icons", opts = {} } },
    lazy = false,
    config = function()
        require("oil").setup({
            default_file_explorer = true, -- Add this line
            columns = {
                "icon",
                "size",
            },
        })
    end,
},
{ "MisterPiggie/casper.nvim"},
{
    'nvim-lualine/lualine.nvim',
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    config = function()
        require('lualine').setup()
    end
},
{'akinsho/toggleterm.nvim', version = "*", config = true},
},
checker = { enabled = true },
})

