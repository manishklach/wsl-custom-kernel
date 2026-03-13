[CmdletBinding()]
param(
    [string]$KernelPath = "C:\Users\ManishKL\Documents\Playground\wsl-custom-kernel\artifacts\bzImage-6.6.87.2-microsoft-standard-WSL2+",
    [string]$KernelModulesPath = "C:\Users\ManishKL\Documents\Playground\wsl-custom-kernel\artifacts\modules-6.6.87.2-microsoft-standard-WSL2+.vhdx"
)

$wslConfigPath = Join-Path $HOME ".wslconfig"

if (-not (Test-Path $KernelPath)) {
    throw "Kernel image not found: $KernelPath"
}

if (-not (Test-Path $KernelModulesPath)) {
    throw "Kernel modules VHDX not found: $KernelModulesPath. Run scripts\\assemble_modules_vhdx.ps1 first."
}

if (Test-Path $wslConfigPath) {
    $timestamp = Get-Date -Format "yyyyMMdd-HHmmss"
    Copy-Item $wslConfigPath "$wslConfigPath.bak.$timestamp"
}

$escapedKernelPath = $KernelPath.Replace('\', '\\')
$escapedKernelModulesPath = $KernelModulesPath.Replace('\', '\\')

$content = @"
[wsl2]
kernel=$escapedKernelPath
kernelModules=$escapedKernelModulesPath
"@

Set-Content -Path $wslConfigPath -Value $content -Encoding ascii

wsl --shutdown

Write-Host "Updated $wslConfigPath"
Write-Host "WSL has been shut down. Start it again to boot the custom kernel."
