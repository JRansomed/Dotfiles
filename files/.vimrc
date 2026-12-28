"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" Current Key Mappings:
"       <F3>            - NumbersToggle - Only works with numbers.vim
"       <F4>            - Toggle Search Highlight
"       <F5>            - Space2Tab
"       <F6>            - Show Whitespace characters
"       <Ctrl-J>        - Next Tab
"       <Ctrl-K>        - Previous Tab
"       \W                      - Strips all trailing whitespace from the current file
"
" """""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""

" This file isn't compatible with vi
set nocompatible

" Don't allow overriding this file
set nomodeline

" Clear any existing autocommands
autocmd!

" Turn syntax highlighting on if vim supports it
if has('syntax') && (&t_Co > 2 || has('gui_running'))
        syntax on

        " Set up the gutter line at 80 char
        if exists('+colorcolumn')
                set colorcolumn=80
                highlight ColorColumn ctermbg=gray guibg=gray
        endif

                        " Set up the cursor line
                "if exists('+cursorline')
                "        set cursorline
                "endif

        if has('extra_search')
                " Turn on search highlighting
                set hlsearch
                " Map F4 to toggle search highlighting
                map <silent> <F4> :set hlsearch!<CR>:set hlsearch?<CR>
                imap <silent> <F4> <C-O>:set hlsearch!<CR><C-O>:set hlsearch?<CR>
        endif
endif

" Disable things that anger crontab (at least on MacOSX)
if $VIM_CRONTAB == "true"
        set nobackup
        set nowritebackup
endif

" Look in the current directory and work upwards for a tags file
set tags=./tags;/

" Remap PageUp and PageDown such that the keys act like Control-U and
" Control-D, respectively.
map <PageUp> <C-U>
map <PageDown> <C-D>
imap <PageUp> <C-O><C-U>
imap <PageDown> <C-O><C-D>

" Map/remap Control-J and Control-K to cycle left and right through tabs
map <C-J> :tabnext<CR>
map <C-K> :tabprev<CR>
imap <C-J> <C-O>:tabnext<CR>
imap <C-K> <C-O>:tabprev<CR>

" Keep the cursor in the same column, if possible, when using C-U and
" C-D, etc.
set nostartofline

" Indicates a fast terminal connection.  More characters will be sent to
" the screen for redrawing, instead of using insert/delete line
" commands.  Improves smoothness of redrawing when there are multiple
" windows and the terminal does not support a scrolling region.
set ttyfast

" Do not redraw screen while executing macros, registers and other
" commands that have not been typed.
set lazyredraw

" Minimal number of screen lines to keep above and below the cursor.
set scrolloff=3

" Strip all trailing whitespace in the current file
nnoremap <leader>W :%s/\s\+$//<CR>:let @/=''<CR>

" Automatically save the buffer when performing various commands
set autowrite

" Set the terminal title, if possible
set title

" Enable filetype detection
if has('eval')
        filetype on
        filetype indent on
        filetype plugin on
endif

" Flash the window instead of beaping
set visualbell

" Keep 50 lines of command history
set history=50

" Show matching brackets / parens
set showmatch

" Disable visual line-wrapping
set nowrap

" Set tabs to 4 spaces
set tabstop=4

" Set indenting to 4 spaces as well
set shiftwidth=4

" Allows line wrapping cursor
set whichwrap+=<,>,h,l,[,]

" Set up informative status line
if has('statusline')
        if version >= 700
                set statusline=%-02.2n\ %t\ %y\ %m\ %r\ %L\ lines%=%lL,%cC\ \(%P\)
                " Enable status line
                set laststatus=2
        endif
endif

" Toggle List mode using F5.  Like 'Show Codes' for WordPerfect.
map <F6> :set list!<CR>:set list?<CR>
imap <F6> <C-O>:set list!<CR><C-O>:set list?<CR>

" Change the characters used in list mode, but since one of the
" characters is a UTF-8 character, make sure that vim a) can handle
" multi-byte character sets, and b) set UTF-8 as vim's encoding.  This
" doesn't change the encoding of files, though.
if has("multi_byte") && matchstr($LANG, "UTF-8") == "UTF-8"
    set listchars=tab:»·,eol:¬
endif

" Set searches case-insensitive, unless they contain upper-case letters
set ignorecase
set smartcase

" Convert Spaces to Tabs
:command! -range=% -nargs=0 Space2Tab execute '<line1>,<line2>s#^\( \{'.&ts.'\}\)\+#\=repeat("\t", len(submatch(0))/' . &ts . ')'

" Convert Tabs to Spaces
:command! -range=% -nargs=0 Tab2Space execute '<line1>,<line2>s#^\t\+#\=repeat(" ", len(submatch(0))*' . &ts . ')'

" Key Mappings
nnoremap <F5> :Space2Tab<CR>
nnoremap <F3> :NumbersToggle<CR> " Toggles the numbers plugin from relative to absolute

" Remap jk to Escape
inoremap jk <Esc>
