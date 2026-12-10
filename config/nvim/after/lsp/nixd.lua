-- nixd writes info logs to stderr, which neovim records as errors in lsp.log.
-- In after/ because nvim-lspconfig's lsp/nixd.lua sets cmd too, and the last
-- file on the runtimepath wins.
return {
  cmd = { "nixd", "--log=error" },
  -- nixd asks for this section and logs an error if it gets null. An empty
  -- dict, as {} would be sent as a JSON array
  settings = { nixd = vim.empty_dict() },
}
