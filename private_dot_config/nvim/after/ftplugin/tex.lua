local viewer = vim.fn.has('mac') == 1 and "open -a Skim" or "zathura"

vim.keymap.set("n", "<F9>", ":w <bar> !latexmk -xelatex -shell-escape %<CR>", { buffer = true })
vim.keymap.set("n", "<F10>", ":!" .. viewer .. " %:r.pdf<CR>", { buffer = true })
