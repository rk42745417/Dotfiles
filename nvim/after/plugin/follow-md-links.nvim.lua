-- The plugin maps <cr> in normal mode to open links in markdown files.
-- You might also want to add the following keymap to easily go back to the previous file with backspace:
vim.api.nvim_create_autocmd('FileType', {
  pattern = 'markdown',
  callback = function()
    vim.keymap.set('n', '<bs>', function()
      local current_buf = vim.api.nvim_get_current_buf()
      local alternate_buf = vim.fn.bufnr('#')

      -- No previous file
      if alternate_buf == -1 or not vim.api.nvim_buf_is_valid(alternate_buf) then
        vim.notify('No previous file', vim.log.levels.WARN)
        return
      end

      -- Go back to previous file
      vim.cmd('edit #')

      -- Delete the buffer we just left
      if vim.api.nvim_buf_is_valid(current_buf) then
        vim.cmd('bdelete ' .. current_buf)
      end
    end, {
      buffer = true,
      silent = true,
      desc = 'Go back and close current markdown buffer',
    })
  end,
})
