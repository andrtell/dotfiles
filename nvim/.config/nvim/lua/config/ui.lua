require("blink.cmp").setup({
  completion = {
    ghost_text = {
      enabled = true,
    },
    menu = {
      draw = {
        columns = { { "label" } },
      },
    },
  },
  keymap = {
    ["<Tab>"] = {
      function(cmp)
        if cmp.snippet_active() then return cmp.accept()
        else return cmp.select_and_accept() end
      end,
      "snippet_forward",
      "fallback",
    },
    ["<C-k>"] = {
      function(cmp)
        if cmp.snippet_active() then return cmp.accept()
        else return cmp.select_and_accept() end
      end,
      "snippet_forward",
      "fallback",
    },
  },
})

require("neo-tree").setup({
  windows = {
    position = "right",
    width = 30,
  },
})

vim.cmd("colorscheme vscode")
