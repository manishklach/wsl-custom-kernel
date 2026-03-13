# Source Layout

The exact kernel source used for this project is pinned as a git submodule at:

- `source/WSL2-Linux-Kernel`

Repository:

- `https://github.com/microsoft/WSL2-Linux-Kernel.git`

Pinned branch for this workflow:

- `user/chessturo/6.6.87.2`

Important note:

- this kernel tree does not check out cleanly onto this Windows NTFS workspace
- initialize and work with the submodule from WSL instead of Windows when you need the full source tree checked out

Typical WSL flow:

```bash
git submodule update --init --recursive
cd source/WSL2-Linux-Kernel
git rev-parse HEAD
```
