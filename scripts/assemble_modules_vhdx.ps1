[CmdletBinding()]
param(
    [string]$ArtifactsDir = "C:\Users\ManishKL\Documents\Playground\wsl-custom-kernel\artifacts",
    [string]$BaseName = "modules-6.6.87.2-microsoft-standard-WSL2+.vhdx"
)

$outputPath = Join-Path $ArtifactsDir $BaseName
$parts = Get-ChildItem -Path $ArtifactsDir -Filter "$BaseName.part-*" | Sort-Object Name

if (-not $parts -or $parts.Count -eq 0) {
    throw "No VHDX parts found in $ArtifactsDir"
}

if (Test-Path $outputPath) {
    Remove-Item $outputPath -Force
}

$destination = [System.IO.File]::Create($outputPath)
try {
    foreach ($part in $parts) {
        $bytes = [System.IO.File]::ReadAllBytes($part.FullName)
        $destination.Write($bytes, 0, $bytes.Length)
    }
}
finally {
    $destination.Dispose()
}

Write-Host "Assembled $outputPath from $($parts.Count) part files."
