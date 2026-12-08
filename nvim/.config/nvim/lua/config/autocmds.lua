-- netrw
vim.g.netrw_banner    = 0
vim.g.netrw_keepdir   = 0
vim.g.netrw_list_hide = "\\(^\\|\\s\\s\\)\\zs\\.\\S\\+"

do
  local e = "Filetype"
  local p = { "netrw" }
  local g = vim.api.nvim_create_augroup("netrw", { clear = true })

  local f = function()
    local opts = { silent = true, buffer = true, remap = true }
    local keys = {
      { "n", "<esc>", ":Sayonara!<cr>", opts },
      { "n", "h",     "-",              opts },
      { "n", "l",     "<cr>",           opts },
      { "n", ".",     "gh",             opts },
      { "n", "H",     "h",              opts },
    }
    for _, t in ipairs(keys) do vim.keymap.set(unpack(t)) end
  end

  vim.api.nvim_create_autocmd(e, { pattern = p, group = g, callback = f })
end

-- go
do
  local e = "BufWritePre"
  local p = { "*.go" }
  local g = vim.api.nvim_create_augroup("golang", { clear = true })

  local f = function()
    local params = vim.lsp.util.make_range_params(nil, "utf-16")

    params.context = {
      only = { "source.organizeImports" },
    }

    local timeout = 1000

    local result = vim.lsp.buf_request_sync(0, "textDocument/codeAction", params, timeout)

    for cid, res in pairs(result or {}) do
      for _, r in pairs(res.result or {}) do
        if r.edit then
          local enc = (vim.lsp.get_client_by_id(cid) or {}).offset_encoding or "utf-16"
          vim.lsp.util.apply_workspace_edit(r.edit, enc)
        end
      end
    end

    vim.lsp.buf.format({ async = false })
  end

  vim.api.nvim_create_autocmd(e, { pattern = p, group = g, callback = f })
end
