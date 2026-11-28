-- Close the buffer, not just the window like :q
vim.keymap.set('n', '<leader>q', function()
    if vim.bo.buftype ~= '' then
        vim.cmd('close')
        return
    end

    vim.cmd('BufferClose')
end, {
    silent = true,
    desc = 'Close current buffer tab',
})
