# Neovim config
- ~/.config/nvim -> ~/.dotfiles/.config/nvim; kickstart-derived, uses built-in vim.pack (nvim 0.12 via bob).
- LSP: mason-lspconfig automatic_enable=true enables all Mason-installed servers; `servers` table in lsp.lua only registers custom configs (vim.lsp.config) before that.
- vim.lsp.enable() already re-fires FileType for open buffers; don't add a manual replay.
- Headless check: `nvim --headless file -c 'lua vim.defer_fn(function() ... vim.cmd"qa!" end, 5000)'` (wrap in pcall or it hangs on error).
