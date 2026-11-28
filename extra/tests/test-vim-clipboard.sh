#!/usr/bin/env bash
set -euo pipefail

root=$(cd -- "$(dirname -- "$0")/../.." && pwd)
scratch=$(mktemp -d)
trap 'rm -f -- "$scratch"/wl-{copy,paste} "$scratch/result"; rmdir -- "$scratch"' EXIT
ln -s /bin/true "$scratch/wl-copy"
cat > "$scratch/wl-paste" <<'SH'
#!/bin/sh
[ "$CLIPBOARD_TEST" != unavailable ] || exit 1
printf '%s' "$CLIPBOARD_TEST"
SH
chmod +x "$scratch/wl-paste"

PATH="$scratch:$PATH" VIM_CLIPBOARD_CONFIG="$root/lib/.vim/.vimrc-clip-unix.vim" \
    VIM_TEST_RESULT="$scratch/result" vim -Nu NONE -i NONE -n -es -S /dev/stdin <<'VIM' || {
let mapleader = ','
execute 'source ' . fnameescape($VIM_CLIPBOARD_CONFIG)
let $CLIPBOARD_TEST = 'clip'
call setline(1, '[old]')
call setreg('"', 'previous yank')
execute 'normal 0lvll,p'
call assert_equal('[clip]', getline(1), 'replace a visual selection')
call assert_equal('previous yank', getreg('"'), 'preserve the unnamed register')
execute "normal! \<Esc>"
for clipboard in ['unavailable', '']
  let $CLIPBOARD_TEST = clipboard
  call setline(1, '[old]')
  execute 'normal 0lvll,p'
  call assert_equal('[old]', getline(1), 'leave the selection text alone when the clipboard is unavailable or empty')
  execute "normal! \<Esc>"
endfor
let $CLIPBOARD_TEST = 'ok'
execute 'normal 0,p'
call assert_equal('[okold]', getline(1), 'normal mode still inserts after the cursor')
if !empty(v:errors)
  call writefile(v:errors, $VIM_TEST_RESULT)
  cquit
endif
qa!
VIM
    if [[ -f $scratch/result ]]; then cat "$scratch/result" >&2; fi
    exit 1
}
