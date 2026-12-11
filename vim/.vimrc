" vim: set foldmethod=marker:  " modelineを設定する

set encoding=utf-8
scriptencoding utf-8

" ========== dir check =========={{{
if has('unix') || has('win32unix')
    let g:my_vim_dir = expand('~/.vim')
    let g:my_vimrc = expand('~/.vimrc')
else
    let g:my_vim_dir = $VIMHOME . '/vimfiles'
    let g:my_vimrc = expand('~/.vimrc')
endif
execute 'set runtimepath+=' . g:my_vim_dir
" }}}
" ========== file store setting =========={{{
set backup
let s:myfilebak = g:my_vim_dir."/filestore"."/backup"
call mkdir(s:myfilebak, "p")
execute 'set backupdir=' . s:myfilebak

set undofile
let s:myfileundo = g:my_vim_dir ."/filestore" . "/undo"
call mkdir(s:myfileundo, "p")
execute 'set undodir=' . s:myfileundo

set noswapfile
" }}}
" ========== dictionary =========={{{
let s:dict_dir = g:my_vim_dir. '/dict/'
execute 'set dictionary+=' . s:dict_dir . 'dict.txt'
execute 'set dictionary+=' . s:dict_dir . 'git_cc.txt'
" }}}
" ========== plugin manager (vim-plug) =========={{{
function! Cond(cond, ...)
  let opts = get(a:000, 0, {})
  return a:cond ? opts : extend(opts, { 'on': [], 'for': [] })
endfunction

if has('vim_starting')
    let s:plug_repo_dir = g:my_vim_dir.'/plugged'.'/vim-plug'
    execute 'set rtp+=' . s:plug_repo_dir
    if !isdirectory(s:plug_repo_dir)
        echom 'install vim-plug...'
        call mkdir(s:plug_repo_dir, "p")
        execute '!git clone https://github.com/junegunn/vim-plug.git ' . s:plug_repo_dir . '/autoload'
    end
endif

call plug#begin(g:my_vim_dir.'/plugged')
Plug 'airblade/vim-gitgutter'
Plug 'aliva/vim-fish', {'on': []}
Plug 'cocopon/iceberg.vim'
Plug 'cohama/lexima.vim', {'on': []}
Plug 'dhruvasagar/vim-table-mode', {'for': 'markdown'}
Plug 'github/copilot.vim'
Plug 'gkeep/iceberg-dark'
Plug 'glidenote/memolist.vim', {'on': ['MemoGrep', 'MemoList', 'MemoNew']}
Plug 'google/yapf', {'for': 'python', 'rtp': 'plugins/vim'}
Plug 'honza/vim-snippets'
Plug 'itchyny/lightline.vim'
Plug 'itchyny/vim-qfedit'
Plug 'junegunn/fzf'
Plug 'junegunn/fzf.vim', Cond(executable('fzf'))
Plug 'junegunn/vim-easy-align', {'on': ['EasyAlign']}
Plug 'previm/previm'
Plug 'keremc/asyncomplete-clang.vim'
Plug 'kyouryuukunn/asyncomplete-neoinclude.vim'
Plug 'lambdalisue/fern.vim'
Plug 'lambdalisue/fern-git-status.vim'
Plug 'lambdalisue/fern-renderer-nerdfont.vim'
Plug 'lambdalisue/nerdfont.vim'
Plug 'lambdalisue/gina.vim'
" Plug 'lambdalisue/gin.vim'
Plug 'lambdalisue/glyph-palette.vim'
Plug 'ludovicchabant/vim-gutentags'
Plug 'luochen1990/rainbow'
Plug 'majutsushi/tagbar', {'on': ['Tagbar', 'TagbarClose', 'TagbarOpen', 'TagbarToggle', 'TagbarTogglePause']}
Plug 'mattn/vim-findroot'
Plug 'mattn/vim-goimports'
Plug 'mattn/vim-lsp-settings'
Plug 'mattn/vim-sonictemplate'
Plug 'machakann/vim-sandwich'
Plug 'prabirshrestha/async.vim'
Plug 'prabirshrestha/asyncomplete-buffer.vim'
Plug 'prabirshrestha/asyncomplete-file.vim'
Plug 'prabirshrestha/asyncomplete-gocode.vim'
Plug 'prabirshrestha/asyncomplete-lsp.vim'
Plug 'prabirshrestha/asyncomplete-neosnippet.vim'
Plug 'prabirshrestha/asyncomplete-tags.vim'
Plug 'prabirshrestha/asyncomplete.vim'
Plug 'prabirshrestha/vim-lsp'
Plug 'gu-fan/riv.vim', {'on': []}
Plug 'simeji/winresizer'
Plug 'Shougo/neoinclude.vim'
Plug 'Shougo/neosnippet'
Plug 'thomasfaingnaert/vim-lsp-snippets'
Plug 'thomasfaingnaert/vim-lsp-neosnippet'
" Plug 'tpope/vim-markdown', {'for': 'markdown'}
Plug 'tyru/caw.vim'
Plug 'tyru/open-browser.vim'  " use for  previm
" Plug 'vim-denops/denops.vim'
Plug 'vim-jp/vimdoc-ja'
Plug 'vim-scripts/DoxygenToolkit.vim'
Plug 'vim-scripts/gtags.vim', {'on': ['Gtags', 'GtagsCursor']}
Plug 'Yggdroot/indentLine'
call plug#end()

" Load Event
augroup load_us_insert
    autocmd!
    autocmd InsertEnter * call plug#load(
    \ 'lexima.vim',
    \ )| autocmd! load_us_insert
augroup END
augroup load_us_bufread_fish
    autocmd!
    autocmd BufEnter *.fish call plug#load(
    \ 'vim-fish',
    \ )| autocmd! load_us_bufread_fish
augroup END
augroup load_us_bufread_rst
    autocmd!
    autocmd BufEnter *.rst call plug#load(
    \ 'riv.vim',
    \ )| autocmd! load_us_bufread_rst
augroup END
" }}}
" ========== keymap prefix =========={{{
" let mapleader = \"\<Space>"
nnoremap [misc] <nop>
nnoremap [tagbar] <nop>
nnoremap [ctags] <nop>
nnoremap [gtags] <nop>
nnoremap [tablemode] <nop>
nnoremap [vimrc] <nop>
nnoremap [lsp] <nop>
nnoremap [qf] <nop>
nnoremap [fern] <nop>
" alphabetical
nmap <Space><Space> [misc]
nmap <Space>b [tagbar]
nmap <Space>c [ctags]
nmap <Space>e [fern]
nmap <Space>f [fzf]
nmap <Space>g [gtags]
nmap <Space>l [lsp]
nmap <Space>q [qf]
nmap <Space>s [gitgutter]
nmap <Space>t [tablemode]
nmap <Space>v [vimrc]
" }}}
" ========== keymap & cmd =========={{{
inoremap <expr> <Tab>   pumvisible() ? "\<C-n>" : "\<Tab>"
inoremap <expr> <S-Tab> pumvisible() ? "\<C-p>" : "\<S-Tab>"
inoremap <expr> <CR>    pumvisible() ? "\<C-y>\<CR>" : "\<CR>"

nnoremap <expr> [vimrc]s ":tabnew " . g:my_vimrc . "<CR>"
nnoremap <expr> [vimrc]f ":vsp " . g:my_vim_dir . "<CR>"
nnoremap <expr> [vimrc]r ":source " . g:my_vimrc . "<CR>"

"open HEX mode
nnoremap [misc]ho :%!xxd<CR>
"close HEX mode
nnoremap [misc]hc :%!xxd -r<CR>

"print the current line
nnoremap [misc]<Space> :echo getline('.')<CR>
"reopen file with new encoding
nnoremap [misc]enc :e ++enc=
"delete the space and tab of end of line.
nnoremap [misc]ds :%s/\s*$//g
"delete LF. to input ^M is <C-v> C<-m>
nnoremap [misc]dl :%s///g
"imput emoji. to input ^V + "U1f363"
"tab
nnoremap [misc]tc :tabclose<CR>
nnoremap [misc]te :tabedit %<CR>
nnoremap [misc]tn :tabnew<CR>
nnoremap [misc]to :tabonly<CR>

"search mru
nnoremap <Leader>e :<C-U>browse oldfiles<CR>
"full screen (like tmux Prefix+z)"
nnoremap <expr> [misc]z ":call ToggleFullScreen()<CR>"
let g:fullscreen_mode = 0
function! ToggleFullScreen()
    " more info, see :help resize or help help CTRL-W
    if g:fullscreen_mode == 0
        exec "normal \<C-W>|\r \<C-W>_\r"
    else
        exec "normal \<C-W>=\r"
    endif
    let g:fullscreen_mode = xor(g:fullscreen_mode, 0x1)
endfunction

noremap <C-j> <ESC>
noremap! <C-j> <ESC>
nnoremap <C-j><C-j> :nohlsearch<CR><Esc>
nnoremap <ESC><ESC> :nohlsearch<CR><Esc>
noremap - o<Esc>
nnoremap Y y$
" }}}
" ========== settings =========={{{
set fileencodings=utf-8,sjis,ucs-bom,default,euc-jp,cp932,latin1
set backspace=indent,eol,start
set browsedir=current
set diffopt+=vertical
set formatoptions+=B
set helplang=ja,en
set history=127
set tags=./tags;
set clipboard=unnamedplus,autoselect
set guioptions+=a
set guioptions-=T
set wildmenu
set wildmode=list:full
" set foldmethod=syntax
set laststatus=2
set visualbell t_vb=
set noerrorbells
set complete+=o
set completeopt=menuone,preview,noinsert
" set completeopt=menu,preview
set autocomplete
set wildoptions+=fuzzy
set wildignore=*.o,*.obj,*.swp,*.zip,*.tar.gz,*.a
set modelines=3
" let g:load_doxygen_syntax=1

" search
set ignorecase
set smartcase
set incsearch
set hlsearch

" tab to space
set autoindent
set tabstop=4
set shiftwidth=4
set softtabstop=0
set expandtab   " use soft tab
filetype plugin indent on

set conceallevel=0
set concealcursor=nc

set list
set listchars+=tab:>-\ ,eol:↲,trail:_,extends:»,precedes:«,nbsp:%
set nowrap
set showmatch
set cursorline cursorcolumn
set colorcolumn=+1,80,100,120
set number relativenumber

let s:signs_good = '👍'
let s:signs_error = '🔥'
let s:signs_warning = '💩'
let s:signs_information = '👓'
let s:signs_hint = '🔍'
" }}}
" ========== change/delete/yank register =========={{{
function! UseEasyRegname()
  if v:event.regname ==# ''
    call setreg(v:event.operator, getreg())
  endif
endfunction

augroup UseEasyRegname
  autocmd!
  au TextYankPost * call UseEasyRegname()
augroup END
" }}}
" ========== syntax highlight =========={{{
syntax enable
function! OverwriteHighlight()
    highlight Normal      ctermbg=none
    highlight LineNr      ctermbg=none
    highlight Folded      ctermbg=none
    highlight EndOfBuffer ctermbg=none
    highlight NonText     ctermfg=239 ctermbg=none
    highlight SpecialKey  ctermfg=239 ctermbg=none
    highlight Visual      term=reverse cterm=reverse
    highlight VisualNOS    term=reverse cterm=reverse
    highlight ZenkakuSpace cterm=reverse ctermfg=DarkMagenta gui=reverse guifg=DarkMagenta
endfunction

augroup HighlightOverwrite
    autocmd!
    autocmd VimEnter,WinEnter * match ZenkakuSpace /　/
    autocmd Colorscheme * :call OverwriteHighlight()
augroup END

colorscheme iceberg
" colorscheme desert
set background=dark
" }}}
" ========== gui =========={{{
augroup GuiRunning
    autocmd!
    if has("gui_running")
        set columns=100
        set lines=42
        " set gfn=Cascadia\ Mono:h10
        set gfn=cica:h12
        " transparency
        autocmd GUIEnter * :TweakSetAlpha 235
        autocmd FocusGained * :TweakSetAlpha 235
        autocmd FocusLost * :TweakSetAlpha 200
    endif
augroup END
" }}}
" ========== xxd (binary mode) =========={{{
" More detail, See :help hex-editing
" vim -b : edit binary using xxd-format!
augroup Binary
    autocmd!
    autocmd BufReadPre  *.bin,*.exe,*.raw set binary
    autocmd BufReadPost *.bin,*.exe,*.raw
                \ if &binary
                \ |   execute "silent %!xxd -c 32"
                \ |   set filetype=xxd
                \ |   redraw
                \ | endif
    autocmd BufWritePre *.bin,*.exe,*.raw
                \ if &binary
                \ |   let s:view = winsaveview()
                \ |   execute "silent %!xxd -r -c 32"
                \ | endif
    autocmd BufWritePost *.bin,*.exe,*.raw
                \ if &binary
                \ |   execute "silent %!xxd -c 32"
                \ |   set nomodified
                \ |   call winrestview(s:view)
                \ |   redraw
                \ | endif
augroup END
" }}}
" ========== rofi =========={{{
augroup rofi
    autocmd BufNewFile,BufRead *.rasi setf css
augroup END
" }}}
" ========== formatter =========={{{
function! s:format_clang(line1, line2)
    if !executable('clang-format')
        echom 'clang-format is not found.'
        return ''
    endif
    return printf('clang-format -lines=%d:%d -style=file %s', a:line1, a:line2, expand('%:p:gs?\\?/?'))
endfunction

function! s:format_python(line1, line2)
    if !executable('yapf')
        echom 'yapf not found.'
        return ''
    endif
    return printf('yapf --lines=%d-%d %s', a:line1, a:line2, expand('%:p:gs?\\?/?'))
endfunction

function! s:update_text_format(cmd, pos)
    if exists('*systemlist')
        let l:formatted_text = systemlist(a:cmd)
    else
        let l:formatted_text = split(system(a:cmd))
    endif

    if v:shell_error || len(l:formatted_text) < 1
        echohl ErrorMsg
        echomsg printf('"%s" returned error: %s', a:cmd, l:formatted_text[-1])
        echohl None
        return
    endif

    execute '1,' . string(line('$')) . 'delete'
    call setline(1, l:formatted_text)

    " Reset cursor to first line of the formatted range.
    call cursor(a:pos[1], 1)
endfunction

function! s:exec_format(line1, line2)
    silent write
    let l:pos = getcurpos()

    let valid_clangtype=['c', 'cpp']
    if match(valid_clangtype, &filetype) >= 0
        call s:update_text_format(s:format_clang(a:line1, a:line2), l:pos)
    endif

    let valid_pythontype=['python']
    if match(valid_pythontype, &filetype) >= 0
        call s:update_text_format(s:format_python(a:line1, a:line2), l:pos)
    endif
endfunction

command! -range=% -nargs=0 MyFormat call s:exec_format(<line1>, <line2>)
command! MyFormatAll call s:exec_format(1, line('$'))
" }}}
" ========== quickfix =========={{{
function! s:qf_windowkeymap()
    nnoremap <buffer> [qf]s <C-W><CR> " 分割ウィンドウで開く
    nnoremap <buffer> [qf]v <C-W><CR><C-W>L<C-W><C-P><C-W>J " 分割ウィンドウで開く -> それを右に最大化 -> quickfixに戻る.quickfixを下で最大化
    nnoremap <buffer> [qf]t <C-W><CR><C-W>T " 分割ウィンドウで開く -> それを別タブにする
endfunction

augroup MyQuickFix
    autocmd!
    autocmd QuickFixCmdPost make,grep,grepadd,vimgrep copen
    autocmd QuickFixCmdPost lmake,lgrep,lgrepadd,lvimgrep lopen
    autocmd Filetype qf call s:qf_windowkeymap()
augroup END

if executable('rg')
    " ripgrepのoptionはripgreprcでも設定している
    set grepprg=rg\ --vimgrep
    set grepformat=%f:%l:%c:%m
    cnoreabbrev Rg grep!
elseif executable('ag')
    let g:ackprg = 'ag --vimgrep'
    cnoreabbrev Ag grep!
endif

nnoremap [qf]cc :cclose<CR>
nnoremap [qf]lc :lclose<CR>
nnoremap [qf]cn :cnext<CR>
nnoremap [qf]ln :lnext<CR>
nnoremap [qf]co :copen<CR>
nnoremap [qf]lo :lopen<CR>
nnoremap [qf]cp :cprevious<CR>
nnoremap [qf]lp :lprevious<CR>
nnoremap [qf]ch :chistory<CR>
nnoremap [qf]lh :lhistory<CR>
" 番号chistoryでquickfixのリスト切替. ex. :1chistory
" }}}
" ========== spell =========={{{
" set spell
" execute 'set spellfile=' . g:my_vim_dir . '/spell/en.utf-8.add'
set spelllang=en,cjk
" }}}
" ========== ctags =========={{{
" tag open. same as <C-]>
nnoremap [ctags]o :exe("tjump ".expand('<cword>'))<CR>
" tag open (split). same as <C-w>>]
nnoremap [ctags]s :sp<CR> :exe("tjump ".expand('<cword>'))<CR>
" tag open (vsplit). same as <C-w>>]
nnoremap [ctags]v :vsp<CR> :exe("tjump ".expand('<cword>'))<CR>
" tag select
nnoremap [ctags]l :ts<CR>
" nnoremap [ctags]p <C-w>}  "preview
" }}}
" ========== gtags =========={{{
nnoremap [gtags]o :Gtags<CR>
nnoremap [gtags]c :GtagsCursor<CR>
nnoremap [gtags]f :Gtags -f %<CR>
" }}}
" ========== make =========={{{
function! s:change_makeprg(...)
    if a:0 == 0
        set makeprg=make
    else
        execute "set makeprg=" . a:1
    endif
    execute "set makeprg?"
endfunction
command! -nargs=? MyMakeCmd call s:change_makeprg(<f-args>)
" }}}
" ========== plugin - gutentags =========={{{
if executable('ctags')
    if executable('gtags-cscope')
        let g:gutentags_modules = ['ctags', 'gtags_cscope']
    endif
    augroup MyGutentagsStatusLineRefresher
        autocmd!
        autocmd User GutentagsUpdating call lightline#update()
        autocmd User GutentagsUpdated call lightline#update()
    augroup END
else
    let g:gutentags_enabled = 0
endif

command! GutentagsNotags execute "redir > ". getcwd() . '/.notags'
" }}}
" ========== plugin - gina =========={{{
" status
call gina#custom#mapping#nmap(
\ 'status', 'dv',
\ ':call gina#action#call(''compare:below'')<CR>',
\)
call gina#custom#mapping#nmap(
\ 'status', 'C',
\ ':<C-u>Gina commit<CR>',
\ {'noremap': 1, 'silent': 1},
\)

" blame
let g:gina#command#blame#formatter#format = '(%ti)%au%=%ma%in'

call gina#custom#mapping#nmap(
\ 'blame', 'j',
\ 'j<Plug>(gina-blame-echo)'
\)
call gina#custom#mapping#nmap(
\ 'blame', 'k',
\ 'k<Plug>(gina-blame-echo)'
\)
call gina#custom#mapping#nmap(
\ 'blame', '<C-o>',
\ '<Plug>(gina-blame-back)'
\)
call gina#custom#mapping#nmap(
\ 'blame', 'sc',
\ ':call gina#action#call(''show:commit:top'')<CR>',
\)
" }}}
" ========== plugin - gitgutter =========={{{
nnoremap [gitgutter]m :GitGutterSignsToggle<CR>
nnoremap [gitgutter]n :GitGutterNextHunk<CR>
nnoremap [gitgutter]p :GitGutterPrevHunk<CR>
nnoremap [gitgutter]s :GitGutterStageHunk<CR>
nnoremap [gitgutter]u :GitGutterUndoHunk<CR>
" }}}
" ========== plugin - EasyAlign =========={{{
vnoremap , :EasyAlign<CR>
let g:easy_align_delimiters = {
\ '>': { 'pattern': '>>\|=>\|>' },
\ '/': { 'pattern': '//\+\|/\*\|\*/', 'delimiter_align': 'l', 'ignore_groups': ['!Comment'] },
\ ']': { 'pattern': '[[\]]', 'left_margin': 0, 'right_margin': 0, 'stick_to_left': 0 },
\ ')': { 'pattern': '[()]', 'left_margin': 0, 'right_margin': 0, 'stick_to_left': 0 },
\ 'd': { 'pattern': ' \(\S\+\s*[;=]\)\@=', 'left_margin': 0, 'right_margin': 0 },
\ '"': { 'pattern': '"', 'left_margin': 0, 'right_margin': 0, 'stick_to_left': 0 },
\ ';': { 'pattern': ';', 'left_margin': 0, 'right_margin': 0, 'stick_to_left': 0 },
\ }
" }}}
" ========== plugin - asyncomplete =========={{{
" imap <c-space> <Plug>(asyncomplete_force_refresh)
inoremap <expr> <Tab>   pumvisible() ? "\<C-n>" : "\<Tab>"
inoremap <expr> <S-Tab> pumvisible() ? "\<C-p>" : "\<S-Tab>"
inoremap <expr> <cr>    pumvisible() ? asyncomplete#close_popup() : "\<cr>"

let g:asyncomplete_auto_popup = 1
let g:asyncomplete_auto_comleteopt = 1
let g:asyncomplete_popup_delay = 42

if executable('ctags')
    augroup CompAsyncTag
        autocmd!
        au User asyncomplete_setup call asyncomplete#register_source(
            \ asyncomplete#sources#tags#get_source_options({
            \   'name': 'tags',
            \   'whitelist': ['*'],
            \   'completor': function('asyncomplete#sources#tags#completor'),
            \ }))
    augroup END
endif
augroup CompAsyncBuff
    autocmd!
    au User asyncomplete_setup call asyncomplete#register_source(
        \ asyncomplete#sources#buffer#get_source_options({
        \   'name': 'buffer',
        \   'whitelist': ['*'],
        \   'completor': function('asyncomplete#sources#buffer#completor'),
        \ }))
augroup END
augroup CompAsyncFile
    autocmd!
    au User asyncomplete_setup call asyncomplete#register_source(
        \ asyncomplete#sources#file#get_source_options({
        \   'name': 'file',
        \   'whitelist': ['*'],
        \   'priority': 10,
        \   'completor': function('asyncomplete#sources#file#completor')
        \ }))
augroup END
augroup CompAsyncNeoInclude
    autocmd!
    au User asyncomplete_setup call asyncomplete#register_source(
        \ asyncomplete#sources#neoinclude#get_source_options({
        \   'name': 'neoinclude',
        \   'whitelist': ['c', 'cpp'],
        \   'refresh_pattern': '\(<\|"\|/\)$',
        \   'completor': function('asyncomplete#sources#neoinclude#completor'),
        \ }))
augroup END
augroup CompAsyncNeoSnippet
call asyncomplete#register_source(
    \ asyncomplete#sources#neosnippet#get_source_options({
    \   'name': 'neosnippet',
    \   'whitelist': ['*'],
    \   'completor': function('asyncomplete#sources#neosnippet#completor'),
    \ }))
augroup END
augroup CompAsyncGoLang
call asyncomplete#register_source(
    \ asyncomplete#sources#gocode#get_source_options({
    \   'name': 'gocode',
    \   'whitelist': ['go'],
    \   'completor': function('asyncomplete#sources#gocode#completor'),
    \   'config' : {'gocode_path' : expand('$GOPATH/bin/gocode')},
    \ }))
augroup END
augroup CompAsyncClang
	call asyncomplete#register_source(
	\ asyncomplete#sources#clang#get_source_options({
	\     'config': {
	\         'clang_path': '/usr/bin/clang',
	"\         'clang_args': {
	"\             'default': ['-I/opt/llvm/include'],
	"\             'cpp': ['-std=c++11', '-I/opt/llvm/include']
	"\         }
	\     }
	\ }))
augroup END
" }}}
" ========== plugin - lsp =========={{{
let g:lsp_async_completion = 1
let g:lsp_diagnostics_enabled = 1
let g:lsp_diagnostics_echo_cursor = 1
let g:lsp_diagnostics_highlights_enabled = 0
let g:lsp_semantic_enabled = 0

function! s:on_lsp_buffer_enabled() abort
  setlocal omnifunc=lsp#complete
  nnoremap [lsp]a :LspCodeAction<CR>
  nnoremap [lsp]c :LspDeclaration<CR>
  nnoremap [lsp]d :LspDefinition<CR>
  nnoremap [lsp]e :LspNextError<CR>
  nnoremap [lsp]h :LspHover<CR>
  nnoremap [lsp]i :LspImplementation<CR>
  nnoremap [lsp]l :LspDocumentDiagnostics<CR>
  nnoremap [lsp]r :LspReferences<CR>
  nnoremap [lsp]s :LspDocumentSymbol<CR>
  nnoremap [lsp]t :LspTypeDefinition<CR>
  nnoremap [lsp]w :LspNextWarning<CR>

  " nnoremap [lsp]f :LspDocumentFormat<CR>
  " nnoremap [lsp]s  :LspStatus<CR>
  " nnoremap [lsp]rn :LspRename<CR>
  " nnoremap [lsp]nd :LspNextDiagnostic<CR>
  " nnoremap [lsp]pd :LspPreviousDiagnostic<CR>
  " nnoremap [lsp]pe :LspPreviousError<CR>
  " nnoremap [lsp]pw :LspPreviousWarning<CR>
endfunction

function! s:lsp_user_callback(server_name, data) abort
    let l:response = a:data['response']
    if !has_key(l:response, 'method')
        return
    endif
    if g:lsp_diagnostics_enabled && l:response['method'] ==# 'textDocument/publishDiagnostics'
        call lightline#update()
    endif
endfunction

augroup lsp_install
    autocmd!
    autocmd User lsp_buffer_enabled call s:on_lsp_buffer_enabled()
    autocmd User lsp_setup call lsp#register_notifications('user', function('s:lsp_user_callback'))
augroup END

let g:lsp_signs_error = {'text': s:signs_error}
let g:lsp_signs_warning = {'text': s:signs_warning}
let g:lsp_signs_information = {'text': s:signs_information}
let g:lsp_signs_hint = {'text': s:signs_hint}

let g:lsp_show_message_request_enabled = 0
let g:lsp_diagnostics_virtual_text_enabled = 0

function! CountLSPLint(type) abort
    let counts = lsp#get_buffer_diagnostics_counts()
    if a:type == 'W'
        return counts['warning']
    elseif a:type == 'E'
        return counts['error']
    elseif a:type == 'H'
        return counts['information'] + counts['hint']
    endif
    return counts['warning'] + counts['error']
endfunction
" }}}
" ========== plugin - Tagbar =========={{{
nnoremap [tagbar]t :TagbarToggle<CR>
nnoremap [tagbar]p :TagbarTogglePause<CR>
nnoremap [tagbar]o :TagbarOpen<CR>
nnoremap [tagbar]c :TagbarClose<CR>
" }}}
" ========== plugin - lightline =========={{{
set showtabline=2
let g:lightline = {
\ 'colorscheme': 'icebergDark',
\ 'active': {
\   'left':  [['mode', 'paste'],
\             ['readonly', 'path', 'modified'],
\             ['linter_errors', 'linter_ok', 'tagstatus']],
\   'right': [['filetype'],
\             ['fileformat','fileencoding'],
\             ['lineinfo', 'raws'],]},
\ 'inactive': {
\   'left':   [['path', 'modified']],
\   'right':  [['filetype']]},
\ 'tabline': {
\   'right': [['git'],
\             ['dir'],]},
\ 'component' : {
\   'modified': "%{&ft =~ 'help' ? '📖' : &modified ? '+' : ''}",
\   'readonly': "%{&ft !~? 'help' && &readonly ? '' : ''}",
\   'dir': '%.32(%{pathshorten(fnamemodify(expand("%:h:s?\\S$?\\0?"), ":~"))}%) '.nerdfont#directory#find('open'),
\   'lineinfo': '%03l:%02v',
\   'raws': '%LL'},
\ 'component_function': {
\   'git': 'LLGitStatus',
\   'path': 'LLFilepath',
\   'fileformat': 'LLFileformat',
\   'filetype': 'LLFiletype'},
\ 'component_expand': {
\   'linter_errors': 'LightlineLinterErrors',
\   'linter_ok': 'LightlineLinterOK',
\   'tagstatus': 'LightlineTagStatus'},
\ 'component_type': {
\   'linter_errors': 'error',
\   'linter_ok': 'ok',
\   'tagstatus': 'warning'},
\ }

function! LLFilepath() abort
    let s:fullpath = expand('%:~')
    if '' == s:fullpath
        return '[No Name]'
    endif
    return winwidth(0) > 120 ?  s:fullpath : pathshorten(s:fullpath)
endfunction

function! LLGitStatus() abort
    let branch = gina#component#repo#branch()
    let branch = branch !=# '' ? ''.branch : ''
    let status = gina#component#status#preset('fancy')
    let traffic = gina#component#traffic#preset('fancy')
    return branch.status.traffic
endfunction

function! LLFileformat() abort
    let s:ff = nerdfont#fileformat#find()
    if winwidth(0) > 70
        let s:ff = &fileformat . s:ff
    endif
    return s:ff
endfunction

function! LLFiletype() abort
    let s:myfiletype = &filetype .' '. nerdfont#find().'  '
    return winwidth(0) > 70 ? (strlen(&filetype) ? s:myfiletype : 'no ft') : ''
endfunction

function! LightlineLinterOK() abort
    return CountLSPLint('-') == 0 ? s:signs_good : ''
endfunction

function! LightlineLinterErrors() abort
    let warns = CountLSPLint('W')
    let errs = CountLSPLint('E')
    if errs == 0 && wrans == 0
        return ""
    endif
    return printf('%sx%d %sx%d', s:signs_warning, warns, s:signs_error, errs)
endfunction

function! LightlineTagStatus() abort
    let msg = gutentags#statusline()
    return msg == '' ? '' : printf('♨%s', msg)
endfunction
" }}}
" ========== plugin - memolist =========={{{
let g:memolist_memo_suffix = "md"
let g:memolist_path = g:my_vim_dir."/filestore" . "/memo"
call mkdir(g:memolist_path, "p")
let g:memolist_fzf = 1
let g:memolist_filename_date = "%y%m%d-"
" let g:memolist_prompt_tags = 1
" let g:memolist_prompt_categories = 1
" }}}
" ========== plugin - table-mode =========={{{
cnoreabbrev TM TableMode
let g:table_mode_corner = '|'
nnoremap [tablemode]e :TableModeEnable<CR>
nnoremap [tablemode]d :TableModeDisable<CR>
nnoremap [tablemode]m :TableModeToggle<CR>
:command TableMode TableModeToggle
" }}}
" ========== plugin - fzf =========={{{
if executable('fzf')
    let g:fzf_vim = {}
    let g:fzf_command_prefix = 'Fzf'
    let g:fzf_action = {
    \ 'ctrl-t': 'tab split',
    \ 'ctrl-x': 'split',
    \ 'ctrl-s': 'split',
    \ 'ctrl-v': 'vsplit' }

    let g:my_fzf_dir = expand('~/.fzf') " TODO: add windows fzf path
    execute 'set runtimepath+=' . g:my_fzf_dir
    let g:fzf_layout = {'up':'~90%', 'window': { 'width': 1.0, 'height': 0.6,'yoffset':0.0,'xoffset': 0.5, 'border': 'sharp' } }

    " let g:fzf_vim.preview_window = ['hidden,right,42%,<70(down,30%)', 'ctrl-f']
    let g:fzf_vim.preview_window = ['right,45%,<70(up,30%)', 'ctrl-f']

    nnoremap [fzf]b :FzfBuffers<CR>
    nnoremap [fzf]c :FzfCommands<CR>
    nnoremap [fzf]f :FzfFiles<CR>
    nnoremap [fzf]g :FzfGFiles<CR>
    nnoremap [fzf]r :FzfHistory<CR>
    nnoremap [fzf]j :FzfJimps<CR>
    nnoremap [fzf]m :FzfMaps<CR>
    nnoremap [fzf]t :FzfTags<CR>
endif
" }}}
" ========== plugin - fern =========={{{
let g:fern#renderer = "nerdfont"

" Disable netrw
let g:loaded_netrw             = 1
let g:loaded_netrwPlugin       = 1
let g:loaded_netrwSettings     = 1
let g:loaded_netrwFileHandlers = 1

" Fern sidebar command
nnoremap [fern]e :Fern -drawer -toggle -width=45 .<CR>
nnoremap [fern]f :Fern -drawer -toggle -width=45 %:h<CR>
nnoremap [fern]t :Fern -drawer -toggle -width=45 . -reveal=%<CR>

function! s:fern_init() abort
    nnoremap <buffer> <silent> q :close<CR>
    nmap <buffer> u <Plug>(fern-action-leave)
    nmap <buffer> os <Plug>(fern-action-open:split)
    nmap <buffer> ov <Plug>(fern-action-open:vsplit)
    nmap <buffer> ot <Plug>(fern-action-open:top)
    nmap <buffer> ob <Plug>(fern-action-open:bottom)
    nmap <buffer> or <Plug>(fern-action-open:right)
    nmap <buffer> ol <Plug>(fern-action-open:left)
endfunction

function! s:fern_highjack_explorer(dir) abort
    if !isdirectory(a:dir)
        return
    endif
    execute 'Fern' a:dir
endfunction

augroup FernOverride
    autocmd!
    autocmd FileType fern call s:fern_init()
    autocmd BufEnter * ++nested call s:fern_highjack_explorer(expand('<amatch>>'))
augroup END
" }}}
" ========== plugin - glyph-palette =========={{{
augroup my-glyph-palette
    autocmd! *
    autocmd FileType fern call glyph_palette#apply()
    autocmd FileType nerdtree,startify call glyph_palette#apply()
augroup END
" }}}
" ========== plugin - findroot =========={{{
let g:findroot_not_for_subdir = 0
let g:findroot_mask = 'disable.autocmd'
let g:findroot_patterns = [
\  '.my_prj_root_is_here',
\  '.git/',
\  '.svn/',
\  '.hg/',
\  '.bzr/',
\  '.gitignore',
\  'Rakefile',
\  'pom.xml',
\  'project.clj',
\  '*.csproj',
\  '*.sln',
\]
command! FindRootRemark execute "redir > ". getcwd() . '/.my_prj_root_is_here'
" }}}
" ========== plugin - neosnippet =========={{{
" Plugin key-mappings.
imap <C-k> <Plug>(neosnippet_expand_or_jump)
smap <C-k> <Plug>(neosnippet_expand_or_jump)
xmap <C-k> <Plug>(neosnippet_expand_target)

" Enable snipMate compatibility feature.
let g:neosnippet#enable_snipmate_compatibility = 1
" }}}
" ========== plugin - rainbow =========={{{
let g:rainbow_active = 1
let g:rainbow_conf = {
\    'ctermfgs': ['lightgray', 'lightred', 'lightcyan', 'lightyellow', 'lightmagenta', 'lightblue'],
\}
" }}}
" ========== plugin - sonictemplate =========={{{
"let g:sonictemplate_commandname = 'SonicTemplate'
let g:sonictemplate_vim_template_dir = g:my_vim_dir.'/template'
let g:sonictemplate_key = "<C-l>s"
let g:sonictemplate_intelligent_key = "<C-l>i"
let g:sonictemplate_postfix_key = "<C-l>p"
" }}}
" ========== plugin - indentline =========={{{
let g:indentLine_fileTypeExclude = ['markdown', 'json']
let g:indentLine_bufTypeExclude = ['terminal']
let g:indentLine_setConceal = 0
" }}}
" ========== plugin - winresizer =========={{{
" Press <C-e>
let g:winresizer_horiz_resize = 1
let g:winresizer_vert_resize = 1
" }}}
" ========== plugin - previm =========={{{
"let g:previm_plantuml_imageprefix = 'http://localhost:9090/png/'
let g:previm_show_header = 0
" }}}
" ========== plugin - copilot =========={{{
let g:copilot_enabled = v:false
let g:copilot_no_tab_map = v:true
inoremap <silent><script><expr> <C-E> copilot#Accept("\<CR>")

if !empty($http_proxy)
    let g:copilot_proxy = $http_proxy
endif
" }}}
" ========== plugin - vimtweak =========={{{
if has("gui_running")
    command! -nargs=1 TweakSetAlpha call libcallnr("vimtweak64.dll", "SetAlpha", 0+<args>)
    command! TweakToggleMaximize call ToggleTweakMaximize()

    let g:tweak_maximize = 0
    function! ToggleTweakMaximize()
        let g:tweak_maximize = xor(g:tweak_maximize, 0x1)
        call libcallnr("vimtweak64.dll", "EnableMaximize", g:tweak_maximize)
    endfunction

endif
" }}}
