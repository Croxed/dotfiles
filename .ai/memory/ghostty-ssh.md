---
name: ghostty-ssh
description: Ghostty TERM over SSH handled by ssh-env, never install terminfo remotely
metadata:
  type: feedback
---
Never install anything on remote servers (they aren't the user's to modify): no ssh-terminfo, no `tic`.
Ghostty's `ssh-env` makes ssh fall back to xterm-256color; don't override TERM globally in zsh.
