return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        gopls = {
          settings = {
            gopls = {
              -- Match staticcheck in golangci-lint.
              analyses = {
                ST1000 = false,
                ST1003 = false,
                ST1016 = false,
                ST1020 = false,
                ST1021 = false,
                ST1022 = false,
              },
            },
          },
        },
      },
    },
  },
}
