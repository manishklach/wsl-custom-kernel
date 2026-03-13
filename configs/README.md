# Config Snapshots

This folder keeps two config snapshots:

- `config-wsl-6.6.87.2-source`
  - the Microsoft WSL kernel source config used as the build entrypoint
- `config-running-6.6.87.2-microsoft-standard-WSL2+`
  - the exact config exported from the running custom kernel using `/proc/config.gz`

Keeping both is useful because the source config shows the intended build baseline, while the running config captures the effective kernel that actually booted in WSL.
