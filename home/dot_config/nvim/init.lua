-- Neovim do devenv (docs/neovim.md). O que é nativo do Neovim 0.14 primeiro;
-- plugin só quando o nativo não cobre: temas, busca, explorer, LSP, treesitter,
-- formatar, completar e o Claude.

-- Nativo (lua/config/): opções e atalhos sem plugin. As opções vêm primeiro,
-- porque definem o <leader>.
require("config.options")
require("config.cursor")
require("config.keymaps")
require("config.navigation")

-- Alguns plugins (lazydev, oil, claudecode...) ainda chamam as vim.uri_* pelo
-- nome antigo, que sai no 0.15: aqui ele aponta para a função nova. Apague
-- quando `rg 'vim\.uri_'` nos plugins não achar mais nada que a config use.
for old, new in pairs({
  uri_from_bufnr = "from_buf",
  uri_from_fname = "from_fname",
  uri_to_bufnr = "to_buf",
  uri_to_fname = "to_fname",
}) do
  vim[old] = vim.uri[new]
end

-- Plugins (lua/plugins/): um arquivo por assunto, com a config e os atalhos
-- dele. O tema vem primeiro, porque os outros tiram as cores dele.
require("plugins.theme")
require("plugins.search")
require("plugins.notes")
require("plugins.explorer")
require("plugins.lsp")
require("plugins.treesitter")
require("plugins.diagnostics")
require("plugins.format")
require("plugins.completion")
require("plugins.csv")
require("plugins.claude")
