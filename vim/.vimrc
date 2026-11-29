set encoding=utf-8
inoremap <silent> jk <ESC>   
vnoremap <silent> jk <ESC>   
" ファイルを上書きする前にバックアップを作ることを無効化
set nowritebackup
" ファイルを上書きする前にバックアップを作ることを無効化
set nobackup
" スワップファイルを作成しない
set noswapfile
" 編集中のファイルが変更されたら自動で読み直す
set autoread
" vim の矩形選択で文字が無くても右へ進める, 通常は行末の文字までしか動かないカーソルが、文字の「もう1マス先（末尾）」まで進める
set virtualedit=block, onemore
" 折り返し時に表示行単位での移動できるようにする
nnoremap j gj
nnoremap k gk
" 挿入モードでバックスペースで削除できるようにする
set backspace=indent,eol,start
" wildmenuオプションを有効(vimバーからファイルを選択できる)
set wildmenu
" 全角文字専用の設定
set ambiwidth=double
" clipboard有効化
set clipboard+=autoselect,unnamedplus,unnamed

"----------------------------------------
" 検索
"----------------------------------------
" 検索するときに大文字小文字を区別しない
set ignorecase
" 小文字で検索すると大文字と小文字を無視して検索
set smartcase
" 検索がファイル末尾まで進んだら、ファイル先頭から再び検索
set wrapscan
" インクリメンタル検索 (検索ワードの最初の文字を入力した時点で検索が開始)
set incsearch
" 検索結果をハイライト表示
set hlsearch
" ESC連打でハイライト解除
nmap <Esc><Esc> :nohlsearch<CR><Esc>
"----------------------------------------
" 表示設定
"----------------------------------------
" ウィンドウの幅より長い行は折り返して次の行に続けて表示
set wrap
" ビープ音を消す
set belloff=all
" 対応する括弧やブレースを表示
set showmatch matchtime=1
" ウィンドウの右下にまだ実行していない入力中のコマンドを表示
set showcmd
" ステータスラインを常に表示
set laststatus=2
" コマンドラインの補完
set wildmode=list:longest
" 省略されずに表示
set display=lastline
" 行末のスペースを可視化
set listchars=tab:^\ ,trail:~
" コマンドラインの履歴を10000件保存する
set history=10000
" インデント幅
set shiftwidth=2
" タブキー押下時に挿入される文字幅を指定
set softtabstop=2
" ファイル内にあるタブ文字の表示幅
set tabstop=2
" yでコピーした時にクリップボードに入る
set guioptions+=a
" メニューバーを非表示にする
set guioptions-=m
" 右スクロールバーを非表示
set guioptions+=R
" 対応する括弧を強調表示
set showmatch
" 改行時に入力された行の末尾に合わせて次の行のインデントを増減する
set smartindent
" 不可視文字を可視化
set list
set listchars=tab:»·,trail:·,eol:↲,extends:»,precedes:«,nbsp:%

" 検索にマッチした行以外を折りたたむ(フォールドする)機能
set nofoldenable
" タイトルを表示
set title
" 行番号の表示
set number
" ヤンクでクリップボードにコピー
set clipboard=unnamed,autoselect
" シンタックスハイライト
syntax on
" すべての数を10進数として扱う
set nrformats=
" 行をまたいで移動
set whichwrap=b,s,h,l,<,>,[,],~
" マウス操作を有効化（スクロールや選択が可能に）
set mouse=a

" カッコの自動補完設定
inoremap { {<CR>}<Left>
inoremap ( ()<Left>
inoremap [ []<Left>

" quotationの自動保補完設定
inoremap ' ''<Left>
inoremap " ""<Left>

" どのモードでも常に固定ブロック型（非点滅）にする例
let &t_SI = "\e[2 q"
let &t_SR = "\e[2 q"
let &t_EI = "\e[2 q"

" bufferの切り替え
nnoremap <silent> <C-j> :bprev<CR>
nnoremap <silent> <C-k> :bnext<CR>
" バッファが編集中でもその他のファイルを開けるようにする
set hidden

" auto reload .vimrc
augroup source-vimrc
  autocmd!
  autocmd BufWritePost *vimrc source $MYVIMRC | set foldmethod=marker
  autocmd BufWritePost *gvimrc if has('gui_running') source $MYGVIMRC
augroup END


" HTML/XML閉じタグ自動補完
augroup MyXML
  autocmd!
  autocmd Filetype xml inoremap <buffer> </ </<C-x><C-o>
  autocmd Filetype html inoremap <buffer> </ </<C-x><C-o>
augroup END
