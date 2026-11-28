#!/bin/sh
# Build a .tex file for Zed (called by texlab on save, see settings.json).
#
# Aux files are kept in a per-folder cache under /tmp/latexmk-aux (cleared on
# reboot) instead of next to the source, so the document folder only ever
# holds the PDF, while rebuilds stay incremental. Neovim (vimtex) is set up to
# use the same directory, so both editors share the cache.
# If the build fails, the .log is copied next to the source so Zed can show
# the errors; it is removed again on the next successful build.

file=$1
dir=$(dirname "$file")
stem=$(basename "$file" .tex)
aux="/tmp/latexmk-aux/$(printf %s "$dir" | shasum -a 256 | cut -c1-12)"

mkdir -p "$aux" || exit 1
# Same working directory and file argument as vimtex, so latexmk sees the
# cached state as up to date when switching editors.
cd "$dir" || exit 1

if latexmk -xelatex -shell-escape -file-line-error -interaction=nonstopmode \
    -emulate-aux-dir -auxdir="$aux" "$stem.tex"; then
  rm -f "$dir/$stem.log"
else
  status=$?
  cp "$aux/$stem.log" "$dir/$stem.log" 2>/dev/null
  exit $status
fi
