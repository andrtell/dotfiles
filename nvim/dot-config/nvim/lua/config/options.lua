local opt = vim.opt

opt.breakindent    = true
opt.clipboard      = "unnamedplus"
opt.completeopt    = { "menuone", "noselect", "popup" }
opt.confirm        = true
opt.gdefault       = true
opt.ignorecase     = true
opt.laststatus     = 3
opt.linebreak      = true
opt.mouse          = "a"
opt.scrolloff      = 15
opt.shortmess      = "ItasCFc"
opt.showcmd        = true
opt.showmode       = false
opt.smartcase      = true
opt.splitbelow     = true
opt.splitright     = true
opt.statusline     = " %{mode(1)} | %f %m%r %= %{&filetype} | %n | %{&fenc} | %3l : %2c  "
opt.termguicolors  = true
opt.timeoutlen     = 300
opt.undofile       = true
opt.updatetime     = 250
opt.winborder      = "single"
