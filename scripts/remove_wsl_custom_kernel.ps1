[CmdletBinding()]
param()

$wslConfigPath = Join-Path $HOME ".wslconfig"

if (Test-Path $wslConfigPath) {
    $content = Get-Content $wslConfigPath
    $filtered = $content | Where-Object {
        $_ -notmatch '^\s*kernel=' -and $_ -notmatch '^\s*kernelModules='
    }

    $filtered = $filtered | Where-Object { $_.Trim().Length -gt 0 }

    if ($filtered.Count -eq 0) {
        Remove-Item $wslConfigPath
        Write-Host "Removed $wslConfigPath"
    } else {
        Set-Content -Path $wslConfigPath -Value $filtered -Encoding ascii
        Write-Host "Removed custom kernel settings from $wslConfigPath"
    }
} else {
    Write-Host "No .wslconfig file found."
}

wsl --shutdown
Write-Host "WSL has been shut down."
