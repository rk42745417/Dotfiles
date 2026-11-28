vim.g.vimtex_view_method = 'skim'

-- XeLaTeX via latexmk (vimtex's default is '-pdf' = pdflatex).
vim.g.vimtex_compiler_latexmk_engines = { _ = '-xelatex' }

-- Aux files go to /tmp/latexmk-aux/<hash of the project folder> instead of
-- next to the source, so the folder only holds the PDF and rebuilds stay
-- incremental. /tmp is cleared on reboot. Zed uses the same directory
-- (~/.config/zed/latex-build.sh), so both editors share the cache.
-- aux_dir must be a Vim funcref, which cannot be stored through vim.g from
-- Lua, so this part is Vimscript.
vim.cmd([[
  function! VimtexAuxDir(info) abort
    return '/tmp/latexmk-aux/' . sha256(a:info.root)[:11]
  endfunction

  " vimtex's default options plus -shell-escape (needed by minted).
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
-- SyncTeX is off: latexmk would put a .synctex.gz next to the PDF. To get
-- forward/inverse search with Skim back, add '-synctex=1' to the options.
