---
name: ghostty-ssh
description: Ghostty TERM over SSH handled by ssh-env, never install terminfo remotely
metadata:
  type: feedback
---
User won't install anything (incl. terminfo) on remote servers. Ghostty config (~/.config/ghostty/config, not in repo) uses `shell-integration-features = ssh-env`, so ssh falls back to xterm-256color; no global TERM override in zsh.
**Why:** servers aren't theirs to modify. **How to apply:** never suggest ssh-terminfo or tic on remotes.
