# Neovim config
- mason-lspconfig automatic_enable enables every Mason-installed server; `servers` in lsp.lua only registers custom configs, and must do so before that.
- vim.lsp.enable() already re-fires FileType for open buffers; don't add a manual replay.
- Headless check: `nvim --headless file -c 'lua vim.defer_fn(function() ... vim.cmd"qa!" end, 5000)'` (wrap in pcall or it hangs on error).
