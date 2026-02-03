param (
    [string]$TargetDir = ".",
    [switch]$Content
)

$ErrorActionPreference = "Stop"

function Get-Tree {
    param (
        [string]$Path,
        [string]$Prefix = ""
    )

    $output = ""
    try {
        $items = Get-ChildItem -Path $Path -ErrorAction SilentlyContinue | Sort-Object Name
    }
    catch {
        return ""
    }

    $count = $items.Count
    $i = 0

    foreach ($item in $items) {
        $i++
        $isLast = ($i -eq $count)
        
        if ($isLast) {
            $connector = "\--- "
            $childPrefix = "    "
        } else {
            $connector = "+--- "
            $childPrefix = "|   "
        }

        $output += "$Prefix$connector$($item.Name)`n"

        if ($item.PSIsContainer) {
            $output += Get-Tree -Path $item.FullName -Prefix ("$Prefix$childPrefix")
        }
    }
    return $output
}

function Get-FileContent {
    param ([string]$Path)
    $filename = Split-Path -Leaf $Path
    try {
        # Read file content, skip binary files if possible or just try reading as text
        $content = Get-Content -Path $Path -Raw -ErrorAction SilentlyContinue
        if ($null -eq $content) { return "" }
        return "`n--- START OF FILE: $filename ---`n$content`n--- END OF FILE: $filename ---`n"
    }
    catch {
        return "`n[Error reading file: $filename]`n"
    }
}

# Resolve absolute path
if (-not (Test-Path $TargetDir)) {
    Write-Host "Error: Path '$TargetDir' does not exist." -ForegroundColor Red
    exit 1
}
$AbsPath = Convert-Path $TargetDir
$DirName = Split-Path -Leaf $AbsPath

# Generate Output
Write-Host "Generating structure for: $AbsPath" -ForegroundColor Cyan

$finalOutput = "$DirName/`n"
$finalOutput += Get-Tree -Path $AbsPath

if ($Content) {
    Write-Host "Adding file contents..." -ForegroundColor Cyan
    $finalOutput += "`n`n" + ("=" * 20) + "`nFile Contents:`n" + ("=" * 20) + "`n"
    
    $files = Get-ChildItem -Path $AbsPath -Recurse -File -ErrorAction SilentlyContinue
    foreach ($file in $files) {
        $finalOutput += Get-FileContent -Path $file.FullName
    }
}

# Copy to Clipboard
try {
    Set-Clipboard -Value $finalOutput
    Write-Host "Successfully copied to clipboard!" -ForegroundColor Green
    if ($Content) {
        Write-Host "(Includes file contents)" -ForegroundColor Yellow
    }
}
catch {
    Write-Host "Failed to copy to clipboard. Error: $_" -ForegroundColor Red
}
