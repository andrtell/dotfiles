local keys = {
  { "i", "jk",    "<esc>" },
  { "n", "<c-h>", "<c-w><c-h>" },
  { "n", "<c-l>", "<c-w><c-l>" },
  { "n", "<c-j>", "<c-w><c-j>" },
  { "n", "<c-k>", "<c-w><c-k>" },
  { "n", "*",     "g*" },
  { "n", "<bs>",  ":nohl<cr>" },
  { "n", "-",     ":Ex<cr>" },
  { "n", "[b",    ":bprevious<cr>" },
  { "n", "]b",    ":bnext<cr>" },
  { "n", "<F2>",  ":so %<cr>" },
  { "n", "<F4>",  ":e $HOME/.config/nvim/init.lua<cr>" },
  { "n", "gd",    vim.lsp.buf.definition },
  { "n", "\\",    ":Neotree right<cr>" },

  { "n", "<leader>r", ":FlutterRun<cr>" },
}

for _, t in ipairs(keys) do
  vim.keymap.set(unpack(t))
end
