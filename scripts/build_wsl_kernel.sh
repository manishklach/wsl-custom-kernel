#!/usr/bin/env bash
set -euo pipefail

REPO_URL="${REPO_URL:-https://github.com/microsoft/WSL2-Linux-Kernel.git}"
REPO_BRANCH="${REPO_BRANCH:-user/chessturo/6.6.87.2}"
WORK_ROOT="${WORK_ROOT:-$HOME/wsl-kernel-work}"
SOURCE_DIR="${SOURCE_DIR:-$WORK_ROOT/WSL2-Linux-Kernel}"
PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ARTIFACT_DIR="${ARTIFACT_DIR:-$PROJECT_DIR/artifacts}"
MODULE_STAGING_DIR="${MODULE_STAGING_DIR:-$WORK_ROOT/modules}"

echo "Using WSL kernel repo: $REPO_URL"
echo "Using branch: $REPO_BRANCH"
echo "Source dir: $SOURCE_DIR"
echo "Artifact dir: $ARTIFACT_DIR"

mkdir -p "$WORK_ROOT"
mkdir -p "$ARTIFACT_DIR"

if [[ ! -d "$SOURCE_DIR/.git" ]]; then
  git clone --depth 1 --branch "$REPO_BRANCH" "$REPO_URL" "$SOURCE_DIR"
else
  git -C "$SOURCE_DIR" fetch --depth 1 origin "$REPO_BRANCH"
  git -C "$SOURCE_DIR" checkout -B custom-wsl-kernel FETCH_HEAD
fi

cd "$SOURCE_DIR"

make KCONFIG_CONFIG=Microsoft/config-wsl olddefconfig
make -j"$(nproc)" KCONFIG_CONFIG=Microsoft/config-wsl

rm -rf "$MODULE_STAGING_DIR"
make INSTALL_MOD_PATH="$MODULE_STAGING_DIR" modules_install

KERNEL_RELEASE="$(make -s kernelrelease KCONFIG_CONFIG=Microsoft/config-wsl)"
KERNEL_IMAGE_OUT="$ARTIFACT_DIR/bzImage-$KERNEL_RELEASE"
MODULE_VHDX_OUT="$ARTIFACT_DIR/modules-$KERNEL_RELEASE.vhdx"

cp arch/x86/boot/bzImage "$KERNEL_IMAGE_OUT"
sudo ./Microsoft/scripts/gen_modules_vhdx.sh "$MODULE_STAGING_DIR" "$KERNEL_RELEASE" "$MODULE_VHDX_OUT"

echo
echo "Build complete."
echo "Kernel release: $KERNEL_RELEASE"
echo "Kernel image:   $KERNEL_IMAGE_OUT"
echo "Modules VHDX:   $MODULE_VHDX_OUT"
