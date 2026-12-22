" vim: foldmethod=marker

" ###### PLUGINS                                           " {{{1
" ######

let g:mapleader         = "\<Space>"
let g:maplocalleader    = "_"

runtime ftplugin/man.vim

" ### INITIALIZE VUNDLE                                    " {{{2
" ###

" Vundle Brief Help                                        " {{{3
" :PluginList       - lists configured plugins
" :PluginInstall    - installs plugins; append `!` to update or just :PluginUpdate
" :PluginSearch foo - searches for foo; append `!` to refresh local cache
" :PluginClean      - confirms removal of unused plugins; append `!` to auto-approve removal
"
" see :h vundle for more details or wiki for FAQ
" set nocompatible                  " be iMproved, required, unnecessary its the default
filetype off                      " required
set rtp+=~/.vim/bundle/Vundle.vim " set the runtime path to include Vundle and initialize
call vundle#begin()
Plugin 'VundleVim/Vundle.vim'     " let Vundle manage Vundle, required


" }}}2
" ### EVALUATION                                           " {{{2
" ###

Plugin 'shougo/vimfiler'                                   " {{{3


" }}}2
" ### GENERAL IMPROVEMENTS                                 " {{{2
" ###

Plugin 'editorconfig/editorconfig-vim'                     " {{{3
" # http://editorconfig.org support for vim
"       see |editorconfig.txt|
"       :EditorConfigReload       reload the editorconfig file

Plugin 'tpope/vim-repeat'                                  " {{{3
" # Support the '.'(repeat) command for plugins
"       see |repeat()|

Plugin 'justinmk/vim-sneak'                                " {{{3
" # vim motion (sXX -> ;) with support for surround
"       see |sneak|
"       s{char}{char}            | Go to the next occurrence of {char}{char}
"       S{char}{char}            | Go to the previous occurrence of {char}{char}
"       s{char}<Enter>           | Go to the next occurrence of {char}
"       S{char}<Enter>           | Go to the previous occurrence of {char}
"       s<Enter>                 | Repeat the last Sneak.
"       S<Enter>                 | Repeat the last Sneak, in reverse direction.

Plugin 'wellle/targets.vim'                                " {{{3
" # provide additional text objects
"       see |targets.txt|
"
"       ( )       (work on parentheses)
"       { } B     (work on curly braces)
"       [ ]       (work on square brackets)
"       < >       (work on angle brackets)
"           t     (work on tags)
"       , . ; : + - = ~ _ * # / | \ & $ ~
"
Plugin 'kana/vim-textobj-user'                             " {{{3
" # Create your own text-objects
"       see |textobj-user.txt|
"
Plugin 'kana/vim-textobj-entire'                           " {{{3
" # text-object for the entire buffer
"       see |textobj-entire.txt|
"       ae      -> "Around Entire buffer"
"       ie      -> "Inner Entire buffer"

Plugin 'christoomey/vim-sort-motion'                       " {{{3
" # vim sort motion
"       see |sort_motion.txt|
"       gs<motion>      Sort the given textobject/motion
"       gss             Linewise sorting
"
sort_motion_flags = "ui"

Plugin 'mhinz/vim-grepper'                                 " {{{3
" # Abstraction for multiple grep tools
"       see |grepper|
"
"       :Grepper
"            Search prompt:~

"                <cr>     Start search with current query.
"                <tab>    Toggle -tool flag. (|g:grepper.prompt_mapping_tool|)
"                <c-d>    Toggle -dir flag. (|g:grepper.prompt_mapping_dir|)
"                <c-s>    Toggle -side flag. (|g:grepper.prompt_mapping_side|)
"                <esc>    Close prompt without searching.
"                <c-c>    Close prompt without searching.
"                <c-f>    Open |cmdline-window|. Use <c-c><c-c> to quit without searching.

" #  VIM LSP Plugina                                       " {{{3
Plugin 'dense-analysis/ale'
" error symbol to use in sidebar
let g:ale_sign_error = '☢️'
let g:ale_sign_warning = '⚡'
let g:ale_completion_enabled = 1
let g:ale_enabled = 1
set autocomplete
set complete=.^5,w^5,b^5,u^5
set completeopt=popup

inoremap <silent><expr> <Tab>   pumvisible() ? "\<C-n>" : "\<Tab>"
inoremap <silent><expr> <S-Tab> pumvisible() ? "\<C-p>" : "\<S-Tab>"

" }}}2
" ### GENERAL UI IMPROVEMENTS                              " {{{2
" ###

Plugin 'junegunn/fzf'                                      " {{{3
" # Basic integration of fzf with vim
"       see |fzf|

Plugin 'junegunn/fzf.vim'                                  " {{{3
" # Example configuration for fzf
"       see |fzf-vim|
"       -----------------+-----------------------------------------------------------------------
"       `Files [PATH]`    | Files (similar to  `:FZF` )
"       `GFiles [OPTS]`   | Git files ( `git ls-files` )
"       `GFiles?`         | Git files ( `git status` )
"       `Buffers`         | Open buffers
"       `Colors`          | Color schemes
"       `Ag [PATTERN]`    | {ag}{6} search result ( `ALT-A`  to select all,  `ALT-D`  to deselect all)
"       `Rg [PATTERN]`    | {rg}{7} search result ( `ALT-A`  to select all,  `ALT-D`  to deselect all)
"       `Lines [QUERY]`   | Lines in loaded buffers
"       `BLines [QUERY]`  | Lines in the current buffer
"       `Tags [QUERY]`    | Tags in the project ( `ctags -R` )
"       `BTags [QUERY]`   | Tags in the current buffer
"       `Marks`           | Marks
"       `Windows`         | Windows
"       `Locate PATTERN`  |  `locate`  command output
"       `History`         |  `v:oldfiles`  and open buffers
"       `History:`        | Command history
"       `History/`        | Search history
"       `Snippets`        | Snippets ({UltiSnips}{8})
"       `Commits`         | Git commits (requires {fugitive.vim}{9})
"       `BCommits`        | Git commits for the current buffer
"       `Commands`        | Commands
"       `Maps`            | Normal mode mappings
"       `Helptags`        | Help tags [1]
"       `Filetypes`       | File types
let g:fzf_nvim_statusline = 0 " disable statusline overwriting

nnoremap <silent> <leader><space> :Files<CR>
nnoremap <silent> <leader>fb :Buffers<CR>
nnoremap <silent> <leader>fw :Windows<CR>
nnoremap <silent> <leader>fl :BLines<CR>
nnoremap <silent> <leader>fT :BTags<CR>
nnoremap <silent> <leader>ft :Tags<CR>
nnoremap <silent> <leader>f? :History<CR>

nnoremap <silent> <leader>gl :Commits<CR>
nnoremap <silent> <leader>ga :BCommits<CR>
nnoremap <silent> <leader>ft :Filetypes<CR>

Plugin 'itchyny/lightline.vim'                             " {{{3
" # Light and configurable statusline/tabline for vim
"       see |lightline|
let g:lightline = {
      \ 'component_function': {
      \   'filetype': 'MyFiletype',
      \   'fileformat': 'MyFileformat',
      \ }
      \ }

function! MyFiletype()
    return winwidth(0) > 70 ? (strlen(&filetype) ? &filetype . ' ' . WebDevIconsGetFileTypeSymbol() : 'no ft') : ''
endfunction

function! MyFileformat()
    return winwidth(0) > 70 ? (&fileformat . ' ' . WebDevIconsGetFileFormatSymbol()) : ''
endfunction

Plugin 'kshenoy/vim-signature'                             " {{{3
" # Plugin to add/remove/display marks
"       see |Signature|
"       mx           Toggle mark 'x' and display it in the leftmost column
"       dmx          Remove mark 'x' where x is a-zA-Z
"       m/           Open location list and display marks from current buffer
"       m?           Open location list and display markers from current buffer
"       m,           Place the next available mark
"       m.           If no mark on line, place the next available mark. Otherwise,
"                    remove (first) existing mark.
"       m-           Delete all marks from the current line
"       m<Space>     Delete all marks from the current buffer

Plugin 'mhinz/vim-startify'                                " {{{3
" # Start screen for vim
"       see |startify|
let g:startify_bookmarks=[
            \ '~/.vim/vimrc',
            \ '~/.bashrc',
            \ '~/.bash_profile',
            \ '~/.xbindkeysrc',
            \ '/usr/share/X11/locale/en_US.UTF-8/Compose',
            \ '~/.inputrc'
            \ ]


" }}}2
" ### TEXT EDITOR                                          " {{{2
" ###

Plugin 'godlygeek/tabular'                                 " {{{3
" # Line up text
"       see |tabular|
"       :Tabularize /pattern/format          Line up on pattern with format
"       format
"         l -> left aligned
"         r -> right aligned
"         c -> centered
"         _\d  -> number of spaces before the next field

Plugin 'tpope/vim-surround'                                " {{{3
" Vim surround plugin
"       see |surround|
"       ds<char>         delete surrounding with char
"       cs<old><new>     change surrounding from old to new
"       ys<to><sur>      surround `text-objects` with sur
"       v_S<sur>         surround visual mapping

Plugin 'mattn/emmet-vim'                                   " {{{3
" # Emmet for vim
"       see |emmet|
"       i_C-y,        |emmet-expand-word|
"       i_C-u,        |emmet-update-tag|
"       v_C-y,        |emmet-wrap-with-abbrevation|
"       and a lot more
let g:user_emmet_leader_key="<C-,>"


" }}}2
" ### VCS / GIT                                            " {{{2
" ###

Plugin 'tpope/vim-fugitive'                                " {{{3
" # Complement to command line git
"       see |fugitive|
"       see |fugitive-commands|

Plugin 'airblade/vim-gitgutter'                            " {{{3
" # Show a git diff in the gutter (support repeat.vim)
"       see |gitgutter|
"       ]c             Jump to next change
"       [c             Jump to previous change
"       to: ic         inner change
"       to: ac         a change
"       <leader>hs     Stage the hunk
"       <leader>hu     Unstage the hunk
"       <leader>hp     Preview hunk
"       :GitGutterFold Fold unchanged lines


" }}}2
" ### APPEARANCE                                           " {{{2
" ###

Plugin 'ryanoasis/vim-devicons'                            " {{{3
" # Adds file type glyphs/icons to popular Vim plugins
"       see |devicons|


" }}}2
" ### INTEGRATION                                          " {{{2
" ###
Plugin 'tmux-plugins/vim-tmux'                             " {{{3
" # Filetype Plugin for .tmux.conf
nnoremap <silent> <c-6> :TmuxNavigatePrevious<cr>

Plugin 'christoomey/vim-tmux-navigator'                    " {{{3
" # Use CTRL-[hjkl] to switch between vim/tmux panes

Plugin 'laktak/tome'                                       " {{{3
" # Shell Playbooks in VIM
"nmap <Leader>p <Plug>(TomePlayLine)
"nmap <Leader>P <Plug>(TomePlayParagraph)
"xmap <Leader>p <Plug>(TomePlaySelection)



" }}}2
" ### INITIALIZE VUNDLE END                                " {{{2
" ###
" All of your Plugins must be added before the following line
call vundle#end()            " required
set autoindent               " copy indent from current buffer
filetype plugin indent on    " required


" }}}1
" ###### SETTINGS                                          " {{{1
" ######


" ### APPEARANCE                                           " {{{3
" ###
set showtabline=1                 " Show the tab line (0→NEVER, 1→ON DEMAND, 2→ALWAYS)
set number                        " always show line numbers
set relativenumber                " show line number relative to current one
set cursorline                    " highlight the screen line of the cursor
set linespace=3                   " Number of pixels between lines
set signcolumn=yes                " always show the sign column
set foldcolumn=5                  " show folds in five solumns
set showbreak=↪\ \ \              " u21aa → RIGHTWARDS ARROW WITH HOOK
set listchars=eol:¶               " u00b6 → PARAGRAPH
set listchars+=tab:»-             " >>    → RIGHT POINTING DOUBLE ANGLE QUOTATION MARK
set listchars+=trail:·            " .M    → MIDDLE DOT
set listchars+=extends:→          " ->    → RIGHTWARDS ARROR
set listchars+=precedes:←         " <-    → LEFTWARDS ARROW
set listchars+=nbsp:·             " .M    → MIDDLE DOT
set list                          " Switch on list mode ... don't forget the list command
set laststatus=2                  " always show the last statusline

autocmd ColorScheme * highlight! Normal ctermbg=NONE


" ### BEHAVIOUR                                            " {{{3
" ###
set softtabstop=4
set shiftwidth=4                  " number of spaces for auto-indent
set expandtab                     " use spaces instead of tabs
set modeline                      " Check for modelines in buffers
set grepprg=ack                   " use silver searcher instead of grep.
set cryptmethod=blowfish2         " encrypt undo files safely
set lazyredraw                    " Do not redraw during macros, etc.
set scrolloff=3                   " Minimal number of lines to keep above/below cursor
set visualbell                    " dont beep
set noerrorbells                  " dont beep
set shortmess=I                   " No startup message
set hlsearch                      " Highlight matches of search pattern
set incsearch                     " Enable incremental search
set wildmenu                      " enhance command-line completionmode
set wildmode=longest:full


" ### EDITING                                              " {{{3
" ###
set showmatch                     " show matching bracket when inserting bracket
" set undodir
" set undofile



" }}}1
" ###### AUTOCOMMANDS                                      " {{{1
" ######


" }}}2
" ###### FILETYPE VIM                                      " {{{2
" ######
 augroup u_ft_vim " {{{3
     au!
     au FileType vim setlocal iskeyword+=-
 augroup end " }}}
 " }}}2


 " }}}2
" ###### FILETYPE VIM-HELP                                 " {{{2
" ######
 augroup u_ft_help " {{{3
     au!
     au FileType help setlocal iskeyword+=-
 augroup end "}}}


" }}}1
" ###### MAPPINGS                                          " {{{1
" ######

" see   |key-notation|
"       |key-mapping|


" }}}2
" ###### SMALL IMPROVEMENTS                                " {{{2
" ######
"
" This makes gj/gk move by virtual lines when used without a count, and by
" physical lines when used with a count. This is perfect in tandem with
" relative numbers.
noremap <silent> <expr> j (v:count == 0 ? 'gj' : 'j')
noremap <silent> <expr> k (v:count == 0 ? 'gk' : 'k')

" Stay in visual mode when indenting. You will never have to run gv after
" performing an indentation.
vnoremap < <gv
vnoremap > >gv
" }}}


" }}}2
" ###### SMALL FEATURES                                    " {{{2
" ######

" Use alt-h/l to switch between tabs
nnoremap <M-h> :tabp<CR>
nnoremap <M-l> :tabn<CR>
nnoremap h :tabp<CR>
nnoremap l :tabn<CR>
" Use alt-H/L to move between tabs
nnoremap <M-H> :tabmove -1<CR>
nnoremap <M-L> :tabmove +1<CR>
nnoremap H :tabmove -1<CR>
nnoremap L :tabmove +1<CR>


" Quickly select the text that was just pasted. This allows you to, e.g.,
" indent it after pasting.
nnoremap gV `[v`]

" Make Y yank everything from the cursor to the end of the line. This makes Y
" act more like C or D because by default, Y yanks the current line (i.e. the
" same as yy).
nnoremap Y y$

" Remove ANSI color escape codes for the edited file. This is handy when
" piping colored text into Vim.

" Remove All Codes
nnoremap <Leader>rac :%s/<C-v><Esc>\[\(\d\{1,2}\(;\d\{1,2}\)\{0,2\}\)\?[m\|K]//g<CR>
vnoremap <Leader>rac :s/<C-v><Esc>\[\(\d\{1,2}\(;\d\{1,2}\)\{0,2\}\)\?[m\|K]//g<CR>

" Remove All Whitespace
nnoremap <Leader>raw :%s/ \+$//e<CR>
vnoremap <Leader>raw :s/ \+$//e<CR>

" Change All Tabs
nnoremap <Leader>cat :%s/\t/        /e<CR>
vnoremap <Leader>cat :s/\t/        /e<CR>



" }}}1
" ###### GVIM                                              " {{{1
" ######

" }}}2
if has('gui_running')                                      " {{{2
    set guioptions-=L             " Disable left-hand scrollbar
    set guioptions-=M             " Disable sourcing of $VIMRUNTIME/menu.vim
    set guioptions-=T             " Disable toolbar
    set guioptions-=a             " disable autoselect ... messes up the selection history
    set guioptions-=e             " disable tabpages
    set guioptions-=m             " Disable menubar
    set guioptions-=r             " Disable right-hand scrollbar
    set guifont=Hack\ Nerd\ Font\ Mono\ 10
    set nomousehide
end

colorscheme lunaperche
set background=dark               " dark/light ... to chose colors for display

