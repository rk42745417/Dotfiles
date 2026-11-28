vim.g.mkdp_theme = 'dark'

vim.api.nvim_create_autocmd("FileType", {
    pattern = 'markdown',
    callback = function(ev)
        vim.keymap.set("n", "<Leader>pm", "<Plug>MarkdownPreviewToggle", { buffer = ev.buf })
    end
})
