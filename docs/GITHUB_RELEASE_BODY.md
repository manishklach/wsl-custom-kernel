# v0.1.0 - First bootable custom WSL kernel

This release captures a full Windows-first workflow for building and booting a custom WSL2 kernel from Ubuntu on WSL using Microsoft's WSL kernel source.

## Highlights

- built from Microsoft's `WSL2-Linux-Kernel` repository
- matched the running WSL kernel line using branch `user/chessturo/6.6.87.2`
- pinned the exact source repository in the project layout for reproducibility
- produced and checked in a bootable custom kernel image:
  - `6.6.87.2-microsoft-standard-WSL2+`
- produced a WSL-compatible `modules.vhdx`
- preserved the modules payload in GitHub-safe split LFS parts because the full VHDX exceeds GitHub's `2 GiB` per-file limit
- captured both the source config and the running kernel config
- added PowerShell scripts to activate and remove the custom kernel on Windows
- documented the complete flow from package install to boot verification

## Included Files

- `artifacts/bzImage-6.6.87.2-microsoft-standard-WSL2+`
- `artifacts/modules-6.6.87.2-microsoft-standard-WSL2+.vhdx.part-00`
- `artifacts/modules-6.6.87.2-microsoft-standard-WSL2+.vhdx.part-01`
- `configs/config-wsl-6.6.87.2-source`
- `configs/config-running-6.6.87.2-microsoft-standard-WSL2+`
- `scripts/build_wsl_kernel.sh`
- `scripts/apply_wsl_custom_kernel.ps1`
- `scripts/remove_wsl_custom_kernel.ps1`

## Verified Result

After writing `%UserProfile%\.wslconfig` and restarting WSL with `wsl --shutdown`, the running kernel reported:

```text
6.6.87.2-microsoft-standard-WSL2+
```

## Notes

- no full Windows reboot is required
- `.wslconfig` must use escaped Windows backslashes
- large binary artifacts are tracked with Git LFS
- reassemble the split module parts locally before applying the custom kernel
