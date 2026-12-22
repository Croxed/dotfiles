# zsh pitfalls
- In .zshrc keep `bindkey -e` before init.zsh and custom bindkeys after it, or plugins (e.g. fzf.zsh) steal keys.
- The plugin chain drops PATH's `typeset -U`; keep the re-apply at the end of .zshrc.
- Ctrl-R is the custom z4h-fzf-history; user disliked atuin there. Atuin stays for history recording and its MCP server.
- Startup baseline: ~80ms (`/usr/bin/time zsh -ic exit`).
