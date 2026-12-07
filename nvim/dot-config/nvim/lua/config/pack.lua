-- Plugins are installed under stdpath("data")/site/pack/core/opt, with the
-- lockfile at stdpath("config")/nvim-pack-lock.json.

vim.pack.add({
  { src = "https://github.com/mason-org/mason-lspconfig.nvim.git" },
  { src = "https://github.com/mason-org/mason.nvim.git" },
  { src = "https://github.com/neovim/nvim-lspconfig" },
  { src = "https://github.com/nvim-treesitter/nvim-treesitter.git" },
  { src = "https://github.com/saghen/blink.cmp.git", version = "v1.10.2" },
  { src = "https://github.com/mhinz/vim-sayonara" },
  { src = "https://github.com/nvim-neo-tree/neo-tree.nvim", version = vim.version.range("3") },
  { src = "https://github.com/MunifTanjim/nui.nvim" },
  { src = "https://github.com/nvim-tree/nvim-web-devicons" },
  { src = "https://github.com/nvim-lua/plenary.nvim" },
  { src = "https://github.com/Mofiqul/vscode.nvim.git" },
})

do
  local roots = vim.api.nvim_get_runtime_file("editor-support/vim", false)

  if #roots > 0 then
    vim.opt.runtimepath:append(roots[1])
  end
end

do
  local stale = vim.iter(vim.pack.get())
    :filter(function(x) return not x.active end)
    :map(function(x) return x.spec.name end)
    :totable()

  if next(stale) then
    vim.pack.del(stale)
  end
end
