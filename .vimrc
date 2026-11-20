packadd! editorconfig
syntax on
set autoindent
set noruler
set tabstop=2

function! s:SaveReg(reg, path) abort
  call writefile(getreg(a:reg, 1, 1), expand(a:path))
endfunction

function! s:LoadReg(reg, path) abort
  call setreg(a:reg, readfile(expand(a:path)), 'V')
endfunction

command! -nargs=+ -complete=file SaveReg call s:SaveReg(<f-args>)
command! -nargs=+ -complete=file LoadReg call s:LoadReg(<f-args>)
