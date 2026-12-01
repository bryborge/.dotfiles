" ============================================================================
" ~/.vimrc
" ============================================================================
set nocompatible
let mapleader = " "

" Bootstrap vim-plug ---------------------------------------------------------

let vim_dir = '~/.vim'
if empty(glob(vim_dir . '/autoload/plug.vim'))
	silent execute '!curl -fLo '.vim_dir.'/autoload/plug.vim --create-dirs '
		\ . 'https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'
	autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
endif

" Plugin settings ------------------------------------------------------------

if !empty(glob(vim_dir . '/autoload/plug.vim'))
	call plug#begin(vim_dir . '/plugged')

	" Finding stuff
	Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
	Plug 'junegunn/fzf.vim'

	" Git
	Plug 'tpope/vim-fugitive'
	Plug 'airblade/vim-gitgutter'

	" Languages
	Plug 'prabirshrestha/vim-lsp'
	Plug 'mattn/vim-lsp-settings'

	" Look and Feel
	Plug 'morhetz/gruvbox'
	Plug 'preservim/nerdtree'
	Plug 'sheerun/vim-polyglot'

	call plug#end()
endif

let NERDTreeShowHidden=1

" Core settings --------------------------------------------------------------

syntax on

set background=dark
set colorcolumn=80,120
set nowrap
set number
set ruler
set showmode
set shiftwidth=4
set softtabstop=4
set tabstop=4
set visualbell

silent! colorscheme gruvbox

" Keymappings ----------------------------------------------------------------

" Git
nnoremap <leader>gs :Git<CR>
nnoremap <leader>gb :Git blame<CR>
nnoremap <leader>gd :Gdiffsplit<CR>

" Nerdtree
nnoremap <leader>n :NERDTreeToggle<CR>

" fvf
nnoremap <leader>f :Files<CR>
nnoremap <leader>g :GFiles<CR>

