$ErrorActionPreference = 'Stop'

$sourceRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$backupRoot = Join-Path (Split-Path -Parent $sourceRoot) 'Masterarbeit DLR Backups'
$timestamp = Get-Date -Format 'yyyyMMdd-HHmmss'
$destination = Join-Path $backupRoot $timestamp
$logPath = Join-Path $backupRoot 'backup.log'

New-Item -ItemType Directory -Path $destination -Force | Out-Null
$excludedDirectories = @((Join-Path $sourceRoot '.git'), (Join-Path $sourceRoot 'node_modules'))
$excludedFiles = @('*.aux', '*.log', '*.bbl', '*.blg', '*.toc', '*.lof', '*.lot', '*.out', '*.fls', '*.fdb_latexmk', '*.synctex*', 'main.pdf', 'Abschlussarbeit.pdf')
$arguments = @($sourceRoot, $destination, '/E', '/COPY:DAT', '/DCOPY:DAT', '/R:2', '/W:2', '/NFL', '/NDL', '/NP', '/XF') + $excludedFiles + @('/XD') + $excludedDirectories

& robocopy.exe @arguments | Out-Null
$copyCode = $LASTEXITCODE
Add-Content -LiteralPath $logPath -Value "$(Get-Date -Format o) snapshot=$destination robocopy_exit=$copyCode"
if ($copyCode -ge 8) { exit $copyCode }

# Keep the 48 newest timestamped snapshots.
$snapshots = Get-ChildItem -LiteralPath $backupRoot -Directory | Where-Object Name -Match '^\d{8}-\d{6}$' | Sort-Object Name -Descending
if ($snapshots.Count -gt 48) {
    $snapshots | Select-Object -Skip 48 | Remove-Item -Recurse -Force
}
