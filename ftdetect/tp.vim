" Fanuc TP file type detection for Vim
" Language: Fanuc TP
" Maintainer: Patrick Meiser-Knosowski <knosowski@graeffrobotics.de>
" Version: 1.0.0
" Last Change: 31. Dec 2026
" Credits:
"
" Suggestions of improvement are very welcome. Please email me!
"

let s:keepcpo= &cpo
set cpo&vim

au BufNewFile,BufRead \c*.ls setf tp

au! BufRead \c*.ls call <SID>TPAutoCorrCfgLineEnding()
au! BufRead \c*.pe call <SID>TPAutoCorrCfgLineEnding()

if !exists("*<SID>TPAutoCorrCfgLineEnding()")
  function <SID>TPAutoCorrCfgLineEnding()
    setf tp
    if get(g:,'tpAutoCorrLineEnd',1)
      silent! %s/\r//
      silent! normal ``
    endif
  endfunction
endif

let &cpo = s:keepcpo
unlet s:keepcpo

" vim:sw=2 sts=2 et
