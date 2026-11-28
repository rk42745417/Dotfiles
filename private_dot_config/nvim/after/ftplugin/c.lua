local warnings = "-Wall -Wextra -Wconversion -Wshadow -Wfatal-errors"

local function map(lhs, rhs)
    vim.keymap.set("n", lhs, rhs, { buffer = true })
end

map("<F8>", ":w <bar> !gcc -std=c99 % -o %:r -O2<CR>")
map("<F9>", ":w <bar> !gcc -std=c11 % -o %:r " .. warnings .. " -fsanitize=undefined -fsanitize=address -g -DEMT<CR>")
map("<F10>", ":term ./%:r<CR>")
