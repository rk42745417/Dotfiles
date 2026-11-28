require("nvim-tree").setup()

-- Toggle the tree and put the cursor back in the current window
vim.keymap.set('n', '<F5>', function()
    vim.cmd.NvimTreeToggle()
    vim.cmd.wincmd('p')
end)

-- Quit when the tree is the only window left
vim.api.nvim_create_autocmd("BufEnter", {
    group = vim.api.nvim_create_augroup("JiKuaiNvimTreeClose", { clear = true }),
    pattern = "NvimTree_*",
    callback = function()
        local layout = vim.fn.winlayout()
        if layout[1] == "leaf" and vim.bo[vim.api.nvim_win_get_buf(layout[2])].filetype == "NvimTree" then
            vim.cmd("confirm quit")
        end
    end
})
