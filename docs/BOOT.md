# Boot And Verification

This document covers how the custom kernel is activated from Windows and how to verify or roll it back.

## Where WSL Reads The Custom Kernel Settings

WSL reads global settings from:

```text
%UserProfile%\.wslconfig
```

For this project, the file is:

```text
C:\Users\ManishKL\.wslconfig
```

## Important Windows Path Detail

In `.wslconfig`, backslashes must be escaped. For example:

```ini
[wsl2]
kernel=C:\\Users\\ManishKL\\Documents\\Playground\\wsl-custom-kernel\\artifacts\\bzImage-6.6.87.2-microsoft-standard-WSL2+
kernelModules=C:\\Users\\ManishKL\\Documents\\Playground\\wsl-custom-kernel\\artifacts\\modules-6.6.87.2-microsoft-standard-WSL2+.vhdx
```

If you use plain single backslashes, WSL can reject the file with an invalid escape error.

## Activate The Custom Kernel

Run from Windows PowerShell:

```powershell
Set-Location C:\Users\ManishKL\Documents\Playground\wsl-custom-kernel
powershell -ExecutionPolicy Bypass -File .\scripts\assemble_modules_vhdx.ps1
powershell -ExecutionPolicy Bypass -File .\scripts\apply_wsl_custom_kernel.ps1
```

The script:

1. validates that the checked-in `bzImage` and `modules.vhdx` exist
2. backs up any existing `%UserProfile%\.wslconfig`
3. writes the `kernel=` and `kernelModules=` entries
4. runs `wsl --shutdown`

If the assembled `modules.vhdx` is missing, run:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\assemble_modules_vhdx.ps1
```

## Verify The Running Kernel

After WSL starts again:

```powershell
wsl -d Ubuntu-24.04 uname -r
```

Verified result from this run:

```text
6.6.87.2-microsoft-standard-WSL2+
```

That `+` suffix confirms the local custom build rather than the stock packaged WSL kernel.

## Does This Require A Full Windows Reboot

No. Restarting the WSL VM is enough:

```powershell
wsl --shutdown
```

## Roll Back To The Default WSL Kernel

Run:

```powershell
Set-Location C:\Users\ManishKL\Documents\Playground\wsl-custom-kernel
powershell -ExecutionPolicy Bypass -File .\scripts\remove_wsl_custom_kernel.ps1
```

Then verify:

```powershell
wsl -d Ubuntu-24.04 uname -r
```

Expected rollback result:

```text
6.6.87.2-microsoft-standard-WSL2
```
