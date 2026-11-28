vim.g.vimtex_view_method = vim.fn.has('mac') == 1 and 'skim' or 'zathura'

vim.g.vimtex_compiler_latexmk_engines = { _ = '-xelatex' }

vim.cmd([[
  function! VimtexAuxDir(info) abort
    return '/tmp/latexmk-aux/' . sha256(a:info.root)[:11]
  endfunction

  let g:vimtex_compiler_latexmk = {
        \ 'aux_dir': function('VimtexAuxDir'),
        \ 'options': [
        \   '-shell-escape',
        \   '-verbose',
        \   '-file-line-error',
        \   '-interaction=nonstopmode',
        \ ],
        \}
]])
