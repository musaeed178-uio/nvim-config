return {
  {
    "neovim/nvim-lspconfig",
    ---@class PluginLspOpts
    opts = {
      -- Inlay hints draw fake text (like "Format: " or "r:") inline next to
      -- real code. Turn them off so files read cleanly in every language.
      inlay_hints = { enabled = false },
      ---@type lspconfig.options
      servers = {
        -- pyright will be automatically installed with mason and loaded with lspconfig
        pyright = {},
        clangd = {
          cmd = {
            "clangd",
            "--background-index",
            "--pch-storage=disk",
            "--all-scopes-completion=true",
            "--pretty",
            "--header-insertion=iwyu",
            "--completion-style=detailed",
            "--function-arg-placeholders",
            "--fallback-style=llvm",
            "--query-driver=C:/Users/musae/scoop/apps/mingw-mstorsjo-llvm-ucrt/*/bin/clang*",
          },
          init_options = {
            fallbackFlags = {},
          },
        },
      },
    },
  },
}
