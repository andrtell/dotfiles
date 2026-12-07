return {
  settings = {
    Lua = {
      runtime = {
        version = _VERSION,
      },
      diagnostics = {
        globals = { "vim", "require" },
      },
    },
  },
}
