-- Enables every server installed through Mason
require("mason-lspconfig").setup()

-- System binaries, which Mason doesn't know about
vim.lsp.enable({ 'clangd', 'ruff' })

-- Let clangd read the include paths of Homebrew g++
vim.lsp.config('clangd', {
    cmd = { "clangd", "--query-driver=/opt/homebrew/bin/g++,/usr/bin/g++*" }
})

-- ruff covers these
vim.lsp.config('pylsp', {
    settings = { pylsp = { plugins = {
        pyflakes = { enabled = false },
        pycodestyle = { enabled = false },
        mccabe = { enabled = false },
    } } },
})

vim.keymap.set("n", "gl", vim.diagnostic.open_float)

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
