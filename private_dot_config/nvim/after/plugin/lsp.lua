-- For system binaries. Mason enables automatically
vim.lsp.enable({ 'clangd', 'ruff' })

-- Use custom g++
vim.lsp.config('clangd', {
    cmd = { "clangd", "--query-driver=/opt/homebrew/bin/g++,/usr/bin/g++*" }
})

vim.lsp.config('pylsp', {
    settings = { pylsp = { plugins = {
        pyflakes = { enabled = false },
        pycodestyle = { enabled = false },
        mccabe = { enabled = false },
    } } },
})

vim.api.nvim_create_autocmd('LspAttach', {
    group = vim.api.nvim_create_augroup('JiKuaiLspAttach', { clear = true }),
    callback = function(ev)
        local client = vim.lsp.get_client_by_id(ev.data.client_id)

        vim.keymap.set('n', 'gd', vim.lsp.buf.definition, { buffer = ev.buf, desc = 'Go to definition' })

        if client and client:supports_method('textDocument/inlayHint') then
            vim.lsp.inlay_hint.enable(true, { bufnr = ev.buf })
        end

        if client and client:supports_method('textDocument/completion') then
            vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
        end
    end,
})


-- Show the menu even for one match, don't pre-select or insert anything,
-- and show documentation for the highlighted item in a side popup.
vim.opt.completeopt = { 'menuone', 'noselect', 'popup' }
