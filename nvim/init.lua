-------- Neo Vim Kenjie Config
vim.opt.packpath:prepend(vim.fn.stdpath("data"))
vim.g.mapleader = ' '
vim.g.localmapleader = ' '
vim.g.loaded_perl_provider = 0
-- html indents
vim.g.html_indent_inctags = 'html,body,head,tbody'
vim.g.html_indent_script1 = 'inc'
vim.g.html_indent_style1 = 'inc'

--- THEMING MY NVIM
vim.cmd.colorscheme("quiet")

-- Color Change APIs
vim.api.nvim_set_hl(0, "Normal", { fg="#e0e0e0", bg = "none" })
vim.api.nvim_set_hl(0, "Visual", { bg = "#ffffff", fg="#000000" })
vim.api.nvim_set_hl(0, "Search", { bg = "#ffffff", fg="#000000" })
vim.api.nvim_set_hl(0, "NormalNC", { bg = "none" })
vim.api.nvim_set_hl(0, "LineNr", { bg = "none", fg = "#cccccc", ctermfg = 75 })
vim.api.nvim_set_hl(0, "CursorLineNr", { bg = "none", fg = "#ffffff", bold = true, ctermfg = 214 })
vim.api.nvim_set_hl(0, 'IncSearch', { bg = '#ffffff', fg = "#000000", bold=true })
vim.api.nvim_set_hl(0, "EndOfBuffer", { bg = "none" })
vim.api.nvim_set_hl(0, "StatusLine", { bg = "NONE" })
vim.api.nvim_set_hl(0, "StatusLineNC", { bg = "NONE" })
vim.api.nvim_set_hl(0, "Comment", { fg = "#a3a3a3", bold = true })

--vim.api.nvim_set_hl(0, "String", { fg = "#589951" })
--vim.api.nvim_set_hl(0, "Function", { fg = "#6b8988" })
--vim.api.nvim_set_hl(0, "Identifier", { fg = "#cccccc" })
--vim.api.nvim_set_hl(0, "Keyword", { fg = "#ffffff", bold = true })
--vim.api.nvim_set_hl(0, "Constant", { fg = "#ffffff" })
--
-- Popup Colors
vim.api.nvim_set_hl(0, "NormalFloat", { fg = "#e0e0e0", bg = "none" })
vim.api.nvim_set_hl(0, "FloatBorder", { fg = "#e0e0e0", bg = "none" })

vim.api.nvim_create_autocmd('TextYankPost', {
    group = vim.api.nvim_create_augroup("highlight-yank", { clear = true }),
    callback = function()
        vim.hl.on_yank({ higroup = 'IncSearch', timeout = 200 })
    end,
})

-- Completion Popup
vim.api.nvim_set_hl(0, "Pmenu", { fg = "#e0e0e0", bg = "none" })
vim.api.nvim_set_hl(0, "PmenuSel", { fg = "#0e0e0e", bg = "#e0e0e0" })
vim.api.nvim_set_hl(0, "PmenuSbar", { bg = "#e0e0e0" })
vim.api.nvim_set_hl(0, "PmenuThumb", { bg = "#e0e0e0" })
vim.api.nvim_set_hl(0, "PmenuKind", { fg = "#e0e0e0", bg = "none" })
vim.api.nvim_set_hl(0, "PmenuExtra", { fg = "#e0e0e0", bg = "none" })

--- Settings
vim.o.number = true
vim.o.relativenumber = true
vim.o.wrap = false
vim.o.linebreak = true
vim.o.sidescroll = 5
vim.o.sidescrolloff = 20
vim.o.scrolloff = 20
vim.o.mouse = 'a'
vim.o.clipboard = 'unnamedplus'
vim.o.breakindent = true
vim.o.undofile = true
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.signcolumn = 'yes'
vim.o.tabstop = 4
vim.o.softtabstop = 4
vim.o.shiftwidth = 4
vim.o.expandtab = true
vim.o.updatetime = 250
vim.o.timeoutlen = 300
vim.o.splitright = true
vim.o.splitbelow = true
vim.o.cursorline = true
vim.o.confirm = true
vim.o.inccommand = 'split'
vim.o.incsearch = true
vim.o.showmode = false
vim.o.backup = false
vim.o.writebackup = false
vim.o.cmdheight = 1
vim.o.swapfile = false
vim.o.winborder = 'rounded'
vim.o.autoindent = true
vim.o.smartindent = true
vim.cmd('filetype plugin indent on')

-- Fuzzy find
vim.opt.path:append('**')

-- Cursor
vim.o.guicursor = 'n-v-c-sm:block,n-ci-ve:block'

-------- Some advance options 
vim.opt.diffopt:append('linematch:60')
vim.opt.completeopt = { 'menu', 'menuone', 'noselect' }

-- Keybinds and Shortcuts Settings
vim.keymap.set({ 'n', 'v'}, '<Space>', '<Nop>', { silent = true })
local opts = { noremap = true, silent = true }
vim.keymap.set( 'n', '<Leader>lw', '<cmd>set wrap!<CR>', opts)

vim.keymap.set( 'n', 'x', '"_x', opts )

vim.keymap.set( 'n', '<C-d>', '<C-d>zz', opts)
vim.keymap.set( 'n', '<C-u>', '<C-u>zz', opts)

vim.keymap.set( 'n', '<C-k>', ':wincmd k<CR>', opts)
vim.keymap.set( 'n', '<C-j>', ':wincmd j<CR>', opts)
vim.keymap.set( 'n', '<C-h>', ':wincmd h<CR>', opts)
vim.keymap.set( 'n', '<C-l>', ':wincmd l<CR>', opts)
vim.keymap.set( 'n', '<C-Up>', ':resize +2<CR>' )
vim.keymap.set( 'n', '<C-Down>', ':resize -2<CR>' )
vim.keymap.set( 'n', '<C-Left>', ':vertical resize -2<CR>' )
vim.keymap.set( 'n', '<C-Right>', ':vertical resize +2<CR>' )

vim.keymap.set( 'n', '<Esc>', '<cmd>nohlsearch<CR>')
vim.keymap.set( 'n', '<Left>', '<cmd>echo "Dont use the arrow keys"<CR>')
vim.keymap.set( 'n', '<Right>', '<cmd>echo "Dont use the arrow keys"<CR>')
vim.keymap.set( 'n', '<Up>', '<cmd>echo "Dont use the arrow keys"<CR>')
vim.keymap.set( 'n', '<Down>', '<cmd>echo "Dont use the arrow keys"<CR>')

vim.keymap.set( 'n', '<Leader>sv', ':vsplit<CR>')
vim.keymap.set( 'n', '<Leader>sh', ':split<CR>')
vim.keymap.set( 'n', '<Leader>se', ':Sex!<CR>')
vim.keymap.set( 'n', '<Leader>e', ':Ex<CR>')
vim.keymap.set( 'n', '<Leader><Leader>r', ':update<CR> :source<CR>')

-- buffer control keybinds
vim.keymap.set( 'n', '<Leader>bn', ':bnext<CR>')
vim.keymap.set( 'n', '<Leader>pb', ':bprev<CR>')
vim.keymap.set( 'n', '<Leader>bd', ':bdelete<Bar>bnext<CR>')
vim.keymap.set( 'n', '<Leader>bv', ':buffers<CR>')

-- configs keybinds
vim.keymap.set( 'n', '<Leader>v', ':e ~/.config/nvim/init.lua<CR>')
vim.keymap.set( 'n', '<Leader>h', ':Ex ~/.config/hypr/modules/<CR>')
vim.keymap.set( 'n', '<Leader>q', ':Ex ~/.config/quickshell/<CR>')

vim.keymap.set( 'n', '<A-k>', ':m .+1<CR>==')
vim.keymap.set( 'n', '<A-j>', ':m .-2<cr>==')
vim.keymap.set( 'v', '<A-k>', ":m '>+1<cr>gv=gv")
vim.keymap.set( 'v', '<A-j>', ":m '<-2<CR>gv=gv")

-- Special Cases
vim.api.nvim_create_autocmd("FileType", {
        pattern = "netrw",
        callback = function (ev)
            vim.keymap.set('n', '<leader>r', '@<Plug>NetrwRefresh', {
                buffer = ev.buf,
                remap = true,
                desc = "Refresh netrw"
            })

            vim.keymap.set('n', '<C-l>', '<C-W>l', {
                buffer = ev.buf,
                desc = "Move to right window"
            })
        end
})

-- Native Auto Completion
vim.o.autocomplete = true
vim.o.completeopt = "menu,menuone,noinsert"

vim.o.pumheight = 5
vim.o.pumborder = 'rounded'
vim.o.winborder = 'rounded'

vim.keymap.set("i", "<CR>", function ()
    if vim.fn.pumvisible() == 1 then
        return '<C-e><CR>'
    end
    return '<CR>'
end, { expr = true })

vim.keymap.set("i", "<Tab>", function ()
    if vim.fn.pumvisible() == 1 then
        return '<C-y>'
    end
    return '<Tab>'
end, { expr = true })

vim.opt.complete:append('o')

-- XDG Paths and Packpath
vim.env.XDG_DATA_HOME = '/mnt/hdd500/kenjie/nvim/nvim-data'
vim.env.XDG_STATE_HOME = '/mnt/hdd500/kenjie/nvim/nvim-state'
vim.env.XDG_CACHE_HOME = '/mnt/hdd500/kenjie/nvim/nvim-cache'
-- plugins
require('plugins')
require('configs')
