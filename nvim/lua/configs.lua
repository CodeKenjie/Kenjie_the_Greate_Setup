-- Treesitter Setup
vim.api.nvim_create_autocmd('FileType', {
  pattern = { 'lua', 'python', 'javascript', 'c', 'cpp', 'qml', 'html', 'css', 'typescript', 'php', 'markdown', 'markdown_inline' },
  callback = function()
    pcall(vim.treesitter.start)
  end,
})

vim.o.foldmethod = 'expr'
vim.o.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
vim.o.foldlevel = 99
vim.o.foldlevelstart = 99

-- Lsp Config Setup
vim.lsp.config('pyright', {
    settings = {
        python = {
            analysis = {
                typeCheckingMode = 'basic',
                autoSearchPaths = true,
                useLibraryCodeForTypes = true,
            },
        },
    },
})

vim.lsp.config('lua_ls', {
    root_markers = {
        '.luarc.json',
        '.luarc.jsonc',
        '.git',
    },

    settings = {
        Lua = {
            runtime = {
                version = 'LuaJIT',
            },

            diagnostics = {
                globals = { 'vim', 'hl' },
            },

            workspace = {
                library = vim.api.nvim_get_runtime_file('', true),
                checkThirdParty = false,
            },

            telemetry = {
                enable = false,
            }
        }
    }
})

vim.lsp.config('qmlls6', {
    cmd = { 'qmlls6' },
    filetypes = { 'qml' },
    root_markers = { 'CMakeLists.txt', '.git'}
})

vim.lsp.config('intelephense', {
    cmd = { 'intelephense', '--stdio' },
    filetypes = { 'php' },
    root_markers = { 'composer.json', '.git' },

    settings = {
        intelephense = {
            telemetry = {
                enable = false,
            },

            diagnostics = {
                enable = true
            }
        }
    }
})

vim.lsp.config('clangd', {
    filetypes = { 'c', 'cpp', 'objc', 'objcpp' }
})

vim.lsp.config('rust_analyzer', {
    settings = {
        ['rust_analyzer'] = {
            cargo = {
                allFeatures = true,
            },

            checkOnSave = {
                enable = true,
                command = 'clippy',
            },

            proMacro = {
                enable = true,
            },

            diagnostics = {
                enable = true,
            },

            completion = {
                callable = {
                    snippets = 'fill_arguments',
                }
            }
        },
    }
})

vim.lsp.config('ruby-lsp', {
    cmd = { "ruby-lsp" },

    filetypes = {
        'ruby',
    },

    root_markers = {
        'Gemfile',
        '.ruby-version',
        '.git',
    }
})

vim.lsp.config('html', {
    capabilities = {
        textDocument = {
            completion = {
                completionItem = { snippetSupport = true },
            },
        },
    },
})

vim.lsp.config('marksman', {
    cmd = { 'marksman', 'server'},
    filetypes = { 'markdown' },
    root_markers = {
        '.marksman.toml',
        '.git'
    }
})

vim.lsp.enable({
    'lua_ls',
    'rust_analyzer',
    'clangd',
    'ts_ls',
    'bashls',
    'qmlls6',
    'pyright',
    'cssls',
    'html',
    'ruby-lsp',
    'intelephense',
    'markdownlint-cli2',
    'marksman'
})


vim.api.nvim_create_autocmd('LspAttach', {
    group = vim.api.nvim_create_augroup('UserLspConfig', { clear = true }),
    callback = function (ev)
        local client = assert(vim.lsp.get_client_by_id(ev.data.client_id))
        if client:supports_method('textDocument/completion') then
            vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
        end

        local opts = { buffer = ev.buf }

        vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)
        vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)
        vim.keymap.set('n', 'gr', vim.lsp.buf.references, opts)
        vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename, opts)
        vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, opts)

        vim.keymap.set('n', '<leader>d', vim.diagnostic.open_float, opts)
        vim.keymap.set('n', '[d', function()
            vim.diagnostic.jump({
                count = -1,
                on_jump = function()
                    vim.diagnostic.open_float()
                end,
            })
        end, opts)
        vim.keymap.set('n', ']d', function()
            vim.diagnostic.jump({
                count = 1,
                on_jump = function()
                    vim.diagnostic.open_float()
                end,
            })
        end, opts)
        vim.keymap.set('n', 'dq', vim.diagnostic.setloclist, opts)

    end
})

vim.api.nvim_create_autocmd('FileType', {
    pattern = 'php',
    callback = function()
        vim.opt_local.expandtab = true
        vim.opt_local.tabstop = 4
        vim.opt_local.shiftwidth = 4
        vim.opt_local.softtabstop = 4
        vim.opt_local.autoindent = true
    end,
})

-- Error auto popup on hover
-- vim.api.nvim_create_autocmd('CursorHold', {
--     callback = function ()
--         if vim.diagnostic.get(0)[1] then
--             vim.diagnostic.open_float(nil, { focus = false })
--         end
--     end
-- })

-- Mason
require('mason').setup()
-- Lualine Setup
require('lualine').setup({
    options = {
        theme = {
            normal = {
                a = { bg = 'NONE', fg = '#000000', gui = 'bold'},
                b = { bg = 'NONE', fg = '#000000' },
                c = { bg = 'NONE', fg = '#000000' },
            }
        },
        icons_enabled = true,
        section_separators = { left = '', right = '' },

        component_separators = { left= '', right = '' },
    },

    sections = {
        lualine_a = {
            {
                function ()
                    local mode_map = {
                        n = 'N',
                        i = 'I',
                        ic = 'IC',
                        v = 'V',
                        V = 'VL',
                        ['\22'] = 'VB',
                        c = 'C',
                        R = 'R',
                        S = 'S',
                        t = 'T',
                    }

                    local m = vim.api.nvim_get_mode().mode
                    return '   ' .. (mode_map[m] or m)
                end,
                color = { fg = '#ffffff', bg = '#000000', gui = 'bold'},
                padding = { left = 1, right = 2 }
            }
        },
        lualine_b = {
            {
                'filename',
                path = 1,
                fmt = function (name)
                    return '󱧶 ' .. name
                end,
                color = { fg = '#000000', bg = '#ffffff', gui = 'bold'}
            }
        },

        lualine_c = {
            {
                'diagnostics',
                sources = { 'nvim_diagnostic' },
                color = { fg = '#ffffff', bg = 'NONE' }
            }
        },

        lualine_x = {
            {
                'branch',
                color = { fg = '#000000', bg = '#ffffff' }
            },
            {
                'diff',
                color = { fg = '#000000', bg = '#ffffff' }
            }
        },
        lualine_y = {
            {
                function ()
                    return '[' .. vim.bo.filetype .. ']'
                end,
                color = { fg = '#ffffff', bg = '#000000', gui = 'bold'}
            }
        },
        lualine_z = {
            {
                'progress',
                color = { fg = '#ffffff', bg = 'NONE', gui = 'bold'}
            }
        },
    }
})

-- Telescope
require('telescope').setup({
    defaults = {
        mappings = {
            i = { ['<C-h>'] = 'which_key', }
        }
    },
})

vim.api.nvim_create_autocmd("FileType", {
    pattern = "TelescopePrompt",
    callback = function()
        vim.opt_local.autocomplete = false
    end,
})

local telescope = require('telescope.builtin')
vim.keymap.set('n', '<leader>ff', telescope.find_files, { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>fg', telescope.live_grep, { desc = 'Telescope live grep' })
vim.keymap.set('n', '<leader>fb', telescope.buffers, { desc = 'Telescope buffers' })
vim.keymap.set('n', '<leader>fh', telescope.help_tags, { desc = 'Telescope help' })

