vim.keymap.set("n", "<Leader>pm", "<Plug>MarkdownPreviewToggle", { buffer = true })

-- follow-md-links maps <CR> to open a link; <BS> goes back and closes the buffer it left
vim.keymap.set('n', '<bs>', function()
    local current_buf = vim.api.nvim_get_current_buf()
    local alternate_buf = vim.fn.bufnr('#')

    if alternate_buf == -1 or not vim.api.nvim_buf_is_valid(alternate_buf) then
        vim.notify('No previous file', vim.log.levels.WARN)
        return
    end

    vim.cmd('edit #')

    if vim.api.nvim_buf_is_valid(current_buf) then
        vim.cmd('bdelete ' .. current_buf)
    end
end, {
    buffer = true,
    silent = true,
    desc = 'Go back and close current markdown buffer',
})
