local configs = require("nvchad.configs.lspconfig")

-- 1. Simply add your new monorepo servers to this array
local servers = { 
  "html", 
  "cssls", 
  "clangd", 
  "jdtls",
  "svelte",       -- Added for Svelte
  "tailwindcss", -- Added for Tailwind v4
  "eslint",      -- Added for inline linting/monorepo rules
  "vtsls",        -- Added for high-performance TypeScript/Drizzle ORM support
  "r_language_server"
}

-- Loop and initialize them via the modern Neovim 0.11+ API
for _, lsp in ipairs(servers) do
  -- Inherit NvChad's default completion signatures and callbacks
  local opts = {
    on_attach = configs.on_attach,
    on_init = configs.on_init,
    capabilities = configs.capabilities,
  }

  -- Target clangd specifically to fix its utf-16 offset encoding conflict
  if lsp == "clangd" then
    opts.capabilities = vim.tbl_deep_extend("force", opts.capabilities or {}, {
      offsetEncoding = { "utf-16" },
    })
  end

  -- Modern Neovim 0.11+ API: Configure and turn on the server configuration
  vim.lsp.config(lsp, opts)
  vim.lsp.enable(lsp)
end
