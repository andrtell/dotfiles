do
  local e = "FileType"

  local p = {
    "c",
    "lua",
    "go", "templ",
    "javascript", "json",
    "typescript", "tsx",
    "html", "css",
    "scheme",
  }

  local g = vim.api.nvim_create_augroup("treesitter", { clear = true })

  local f = function()
    vim.treesitter.start()
  end

  vim.api.nvim_create_autocmd(e, { pattern = p, group = g, callback = f })
end
