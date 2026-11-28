vim.g.mapleader = " "
-- vim.keymap.set("n", "<leader>pv", vim.cmd.Ex)
vim.keymap.set("n", "gl", "<cmd>lua vim.diagnostic.open_float()<CR>")

-- keymaps
vim.keymap.set("i", "{", "{}<Left>")
vim.keymap.set("i", "{<CR>", "{<CR>}<Esc>O")
vim.keymap.set("i", "{{", "{")
vim.keymap.set("i", "{}", "{}")

-- Magic move
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")

-- Copy
vim.keymap.set({"n", "v"}, "<leader>y", [["+y]])
vim.keymap.set("n", "<leader>Y", [["+Y]])
-- Paste
vim.keymap.set("n", "<leader>pp", [["+p]])


local is_mac = vim.uv.os_uname().sysname == "Darwin"

local function ft_maps(filetype, maps)
    vim.api.nvim_create_autocmd("FileType", {
        pattern = filetype,
        callback = function(ev)
            for lhs, rhs in pairs(maps) do
                vim.keymap.set("n", lhs, rhs, { buffer = ev.buf })
            end
        end,
    })
end

-- Cpp keymaps
local cpp_warnings = "-Wall -Wextra -Wconversion -Wshadow -Wfatal-errors"
ft_maps("cpp", {
    ["<F8>"] = ":w <bar> !g++ -std=gnu++23 % -o %:r -O2<CR>",
    -- The sanitizers are not used on macOS.
    ["<F9>"] = ":w <bar> !g++ -std=gnu++23 % -o %:r " .. cpp_warnings
        .. (is_mac and " -pedantic-errors" or " -fsanitize=undefined -fsanitize=address")
        .. " -g -DEMT<CR>",
    ["<F10>"] = ":term ./%:r<CR>",
})

-- C keymaps
ft_maps("c", {
    ["<F8>"] = ":w <bar> !gcc -std=c99 % -o %:r -O2<CR>",
    ["<F9>"] = ":w <bar> !gcc -std=c11 % -o %:r " .. cpp_warnings
        .. " -fsanitize=undefined -fsanitize=address -g -DEMT<CR>",
    ["<F10>"] = ":term ./%:r<CR>",
})

-- latex keymaps
ft_maps("tex", {
    ["<F9>"] = ":w <bar> !latexmk -xelatex -shell-escape %<CR>",
    ["<F10>"] = is_mac and ":!open -a Skim %:r.pdf<CR>" or ":!zathura %:r.pdf<CR>",
})

-- python keymaps
ft_maps("python", {
    ["<F9>"] = ":w <bar> !python3 %<CR>",
})
