# Release Notes

## v0.1.0 - First bootable custom WSL kernel

Release date:

- March 13, 2026

Highlights:

- built a custom WSL kernel from Microsoft's `WSL2-Linux-Kernel` repository
- matched the running WSL kernel line with branch `user/chessturo/6.6.87.2`
- pinned the upstream source repository in the project as a submodule reference
- produced a bootable custom kernel image:
  - `6.6.87.2-microsoft-standard-WSL2+`
- packaged kernel modules into a WSL-compatible `modules.vhdx`
- split the `modules.vhdx` into GitHub-compatible LFS parts because the full file exceeds GitHub's `2 GiB` per-file limit
- captured the Microsoft source config and the running kernel config
- added scripts to activate and remove the custom kernel from Windows
- documented the full flow from Ubuntu on WSL to Windows boot verification

Included artifacts:

- [bzImage-6.6.87.2-microsoft-standard-WSL2+](C:/Users/ManishKL/Documents/Playground/wsl-custom-kernel/artifacts/bzImage-6.6.87.2-microsoft-standard-WSL2+)
- [modules-6.6.87.2-microsoft-standard-WSL2+.vhdx.part-00](C:/Users/ManishKL/Documents/Playground/wsl-custom-kernel/artifacts/modules-6.6.87.2-microsoft-standard-WSL2+.vhdx.part-00)
- [modules-6.6.87.2-microsoft-standard-WSL2+.vhdx.part-01](C:/Users/ManishKL/Documents/Playground/wsl-custom-kernel/artifacts/modules-6.6.87.2-microsoft-standard-WSL2+.vhdx.part-01)
- [config-wsl-6.6.87.2-source](C:/Users/ManishKL/Documents/Playground/wsl-custom-kernel/configs/config-wsl-6.6.87.2-source)
- [config-running-6.6.87.2-microsoft-standard-WSL2+](C:/Users/ManishKL/Documents/Playground/wsl-custom-kernel/configs/config-running-6.6.87.2-microsoft-standard-WSL2+)

Verification:

- activated through `%UserProfile%\.wslconfig`
- restarted WSL with `wsl --shutdown`
- confirmed the running kernel with `wsl -d Ubuntu-24.04 uname -r`

Known constraints:

- `.wslconfig` requires escaped Windows backslashes
- the artifact paths in the activation script are machine-specific by default
- large binaries should be stored with Git LFS when pushing to GitHub
