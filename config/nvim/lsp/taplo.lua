-- taplo writes info logs to stderr, which neovim records as errors in lsp.log
return {
  cmd_env = { RUST_LOG = "error" },
}
