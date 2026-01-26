require("lazydev").setup()

local capabilities = nil

if pcall(require, "cmp_nvim_lsp") then
  capabilities = require("cmp_nvim_lsp").default_capabilities()
end

local servers = {
  lua_ls = true,
  nixd = true,
  phpactor = true,
  gopls = true,
  tailwindcss = true,
}

-- Set global capabilities for all LSP servers
vim.lsp.config("*", {
  capabilities = capabilities,
})

-- Configure and enable each LSP server.
for name, config in pairs(servers) do
  if config == true then
    config = {}
  end

  -- Only call vim.lsp.config if there are server-specific settings.
  if next(config) ~= nil then
    vim.lsp.config(name, lsp_config)
  end

  vim.lsp.enable(name)
end

vim.diagnostic.config { virtual_text = true }
