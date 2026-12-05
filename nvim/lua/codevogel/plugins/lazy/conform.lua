return {
  "conform.nvim",
  event = "BufWritePre",
  after = function()
    require("conform").setup({
      formatters_by_ft = {
        lua = { "stylua" },
        nix = { "nixfmt" },
        sh = { "beautysh" },
        markdown = { "prettierd", "markdownlint-cli2" },
        gdscript = { "gdformat" },
        svelte = { "prettierd" },
        ts = { "prettierd" },
        js = { "prettierd" },
        cs = { "csharpier" },
        yaml = { "prettierd" },
      },
      formatters = {
        gdscript = {
          prepend_args = { "--line-length=100" },
        },
      },
    })

    vim.api.nvim_create_autocmd("BufWritePre", {
      pattern = "*",
      callback = function(args)
        -- csharpier spawns a .NET process per run (~0.5s startup), so give it more time
        local ft = vim.bo[args.buf].filetype
        require("conform").format({
          bufnr = args.buf,
          timeout_ms = ft == "cs" and 3000 or 500,
          lsp_format = "fallback",
        })
      end,
    })
  end,
}
