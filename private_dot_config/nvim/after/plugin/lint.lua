require("mason-nvim-lint").setup()

require('lint').linters_by_ft = {
    cpp = { 'cpplint' }
}

vim.api.nvim_create_autocmd("BufWritePost", {
    group = vim.api.nvim_create_augroup('JiKuaiLint', { clear = true }),
    callback = function()
        require("lint").try_lint()
    end,
})
