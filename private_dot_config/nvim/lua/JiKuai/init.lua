require("JiKuai.remap")
require("JiKuai.plugins")
require("JiKuai.set")

local DefaultCodePath = "~/Workspace/Programming/template/default.cpp"
local LineNumber = 114
vim.api.nvim_create_autocmd('FileType', {
    pattern = 'cpp',
    callback = function()
        vim.api.nvim_create_user_command('New', string.format('%s|0r %s|$|d|%d', '%d|redraw', DefaultCodePath, LineNumber), { desc = 'Pasting the template code' })
    end
})
