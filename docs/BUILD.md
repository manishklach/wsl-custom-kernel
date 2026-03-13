# Build Instructions

This is the exact flow used to build the custom WSL kernel from Ubuntu running inside WSL on Windows.

## Environment

- Date: March 13, 2026
- Windows host path: `C:\Users\ManishKL\Documents\Playground`
- WSL distro: `Ubuntu-24.04`
- Starting kernel: `6.6.87.2-microsoft-standard-WSL2`

## Why This Source Tree

For WSL, the simplest reliable approach is to build from Microsoft's WSL kernel repository and to stay on the same kernel line as the currently running WSL kernel.

Repository:

- [microsoft/WSL2-Linux-Kernel](https://github.com/microsoft/WSL2-Linux-Kernel)

Branch used:

- `user/chessturo/6.6.87.2`

Pinned in this repository as:

- `source/WSL2-Linux-Kernel`

## Packages Installed In Ubuntu

```bash
sudo apt update
sudo apt install -y build-essential flex bison dwarves libssl-dev libelf-dev cpio qemu-utils git
```

## Clone The Matching WSL Kernel Branch

```bash
mkdir -p ~/wsl-kernel-work
cd ~/wsl-kernel-work
git clone --depth 1 --branch user/chessturo/6.6.87.2 https://github.com/microsoft/WSL2-Linux-Kernel.git
cd WSL2-Linux-Kernel
```

If you cloned this GitHub repo first, you can instead initialize the pinned source submodule from WSL:

```bash
git submodule update --init --recursive
cd source/WSL2-Linux-Kernel
```

## Build The Kernel

```bash
make KCONFIG_CONFIG=Microsoft/config-wsl olddefconfig
make -j"$(nproc)" KCONFIG_CONFIG=Microsoft/config-wsl
```

This produces the bootable kernel image at:

```text
arch/x86/boot/bzImage
```

## Install Modules Into A Staging Directory

```bash
rm -rf ~/wsl-kernel-work/modules
make INSTALL_MOD_PATH="$HOME/wsl-kernel-work/modules" modules_install
```

## Determine The Built Kernel Release

```bash
make -s kernelrelease KCONFIG_CONFIG=Microsoft/config-wsl
```

Expected result for this build:

```text
6.6.87.2-microsoft-standard-WSL2+
```

## Generate `modules.vhdx`

Microsoft ships a helper script for packaging the installed modules into a VHDX that WSL can mount.

```bash
sudo ./Microsoft/scripts/gen_modules_vhdx.sh \
  "$HOME/wsl-kernel-work/modules" \
  "6.6.87.2-microsoft-standard-WSL2+" \
  "/mnt/c/Users/ManishKL/Documents/Playground/wsl-custom-kernel/artifacts/modules-6.6.87.2-microsoft-standard-WSL2+.vhdx"
```

## Copy The Kernel Image Into The Repository

```bash
cp arch/x86/boot/bzImage \
  /mnt/c/Users/ManishKL/Documents/Playground/wsl-custom-kernel/artifacts/bzImage-6.6.87.2-microsoft-standard-WSL2+
```

## Config Files Captured In This Repository

- [config-wsl-6.6.87.2-source](C:/Users/ManishKL/Documents/Playground/wsl-custom-kernel/configs/config-wsl-6.6.87.2-source)
  - the Microsoft source config entrypoint used for the build
- [config-running-6.6.87.2-microsoft-standard-WSL2+](C:/Users/ManishKL/Documents/Playground/wsl-custom-kernel/configs/config-running-6.6.87.2-microsoft-standard-WSL2+)
  - the exact config exported from the running custom kernel via `/proc/config.gz`

## Build Artifacts Captured In This Repository

- [bzImage-6.6.87.2-microsoft-standard-WSL2+](C:/Users/ManishKL/Documents/Playground/wsl-custom-kernel/artifacts/bzImage-6.6.87.2-microsoft-standard-WSL2+)
- [modules-6.6.87.2-microsoft-standard-WSL2+.vhdx.part-00](C:/Users/ManishKL/Documents/Playground/wsl-custom-kernel/artifacts/modules-6.6.87.2-microsoft-standard-WSL2+.vhdx.part-00)
- [modules-6.6.87.2-microsoft-standard-WSL2+.vhdx.part-01](C:/Users/ManishKL/Documents/Playground/wsl-custom-kernel/artifacts/modules-6.6.87.2-microsoft-standard-WSL2+.vhdx.part-01)

## Why The Repository Stores Split Module Files

The final `modules.vhdx` is larger than GitHub's `2 GiB` per-file LFS limit. To preserve the exact modules payload in the repository, the VHDX is split into Git LFS parts and reassembled locally before boot activation.

## Rebuild With The Included Script

From Ubuntu on WSL:

```bash
cd /mnt/c/Users/ManishKL/Documents/Playground/wsl-custom-kernel
bash scripts/build_wsl_kernel.sh
```
