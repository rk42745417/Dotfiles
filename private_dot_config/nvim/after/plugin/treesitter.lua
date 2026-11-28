local ts = require('nvim-treesitter')

ts.install({ 'javascript', 'typescript', 'python', 'cpp', 'c', 'lua', 'vim', 'vimdoc', 'json', 'toml' })

-- vimtex highlights these
local skip = { tex = true, bib = true }

local available

local function start(buf, lang)
    if vim.api.nvim_buf_is_valid(buf) then
        pcall(vim.treesitter.start, buf, lang)
    end
end

-- Install a missing parser first if nvim-treesitter can provide it
vim.api.nvim_create_autocmd('FileType', {
    group = vim.api.nvim_create_augroup('JiKuaiTreesitter', { clear = true }),
    callback = function(ev)
        local ft = vim.bo[ev.buf].filetype
        local lang = vim.treesitter.language.get_lang(ft)
        if skip[ft] or not lang then
            return
        end

        if vim.treesitter.language.add(lang) then
            start(ev.buf, lang)
            return
        end

        available = available or ts.get_available()
        if vim.list_contains(available, lang) then
            ts.install({ lang }):await(function()
                if vim.treesitter.language.add(lang) then
                    start(ev.buf, lang)
                end
            end)
        end
    end,
})
