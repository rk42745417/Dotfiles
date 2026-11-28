local warnings = "-Wall -Wextra -Wconversion -Wshadow -Wfatal-errors"
-- The sanitizers are not used on macOS
local checks = vim.fn.has('mac') == 1 and "-pedantic-errors" or "-fsanitize=undefined -fsanitize=address"

local function map(lhs, rhs)
    vim.keymap.set("n", lhs, rhs, { buffer = true })
end

map("<F8>", ":w <bar> !g++ -std=gnu++23 % -o %:r -O2<CR>")
map("<F9>", ":w <bar> !g++ -std=gnu++23 % -o %:r " .. warnings .. " " .. checks .. " -g -DEMT<CR>")
map("<F10>", ":term ./%:r<CR>")

local template = "~/Workspace/Programming/template/default.cpp"
local cursor_line = 114

vim.api.nvim_buf_create_user_command(0, 'New',
    ('%%d|redraw|0r %s|$|d|%d'):format(template, cursor_line),
    { desc = 'Replace the buffer with the template code' })
