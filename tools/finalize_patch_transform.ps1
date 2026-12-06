[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [string[]]$ExpectedFiles,

    [string]$TransformScript,

    [string]$Repository = (Get-Location).Path
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Write-NormalizedUtf8LfFile {
    param([Parameter(Mandatory = $true)][string]$Path)

    $extension = [System.IO.Path]::GetExtension($Path).ToLowerInvariant()
    if ($extension -notin @('.yaml', '.yml', '.md', '.ps1', '.py', '.sh', '.service')) {
        return
    }

    $content = [System.IO.File]::ReadAllText($Path)
    $content = $content.Replace("`r`n", "`n").Replace("`r", "`n")
    $lines = $content.Split("`n") | ForEach-Object { $_.TrimEnd(' ', "`t") }
    $normalized = (($lines -join "`n").TrimEnd("`n")) + "`n"
    [System.IO.File]::WriteAllText($Path, $normalized, [System.Text.UTF8Encoding]::new($false))
}

Set-Location -LiteralPath $Repository
if (-not (Test-Path -LiteralPath '.git')) {
    throw 'Run this helper from the repository root.'
}

foreach ($relativePath in $ExpectedFiles) {
    $path = Join-Path $Repository $relativePath
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) {
        throw "Expected transformed file is missing: $relativePath"
    }
    Write-NormalizedUtf8LfFile -Path $path
}

$diffCheck = @(& git -c core.safecrlf=false diff --check 2>&1)
if ($LASTEXITCODE -ne 0) {
    Write-Host 'git diff --check reported:' -ForegroundColor Red
    $diffCheck | ForEach-Object { Write-Host $_ -ForegroundColor Red }
    throw 'Text-format validation failed. Do not apply the patch again. Correct the listed file and rerun this helper.'
}

$normalizedTransformScript = if ($TransformScript) {
    $TransformScript.Replace('\', '/')
}
else {
    $null
}

$normalizedExpectedFiles = @(
    $ExpectedFiles |
        ForEach-Object {
            $_.Replace('\', '/')
        }
)

$changed = @(
    & git status --short --untracked-files=all |
        ForEach-Object { $_.Substring(3).Replace('\', '/') } |
        Where-Object {
            -not $TransformScript -or $_ -ne $normalizedTransformScript
        }
)
if ($LASTEXITCODE -ne 0) {
    throw 'Unable to read transformed file list.'
}
$compare = @(Compare-Object @($changed | Sort-Object) @($normalizedExpectedFiles | Sort-Object))
if ($compare.Count -ne 0) {
    Write-Host "Actual files  : $($changed -join ', ')" -ForegroundColor Red
    Write-Host "Expected files: $($normalizedExpectedFiles -join ', ')" -ForegroundColor Red
    throw 'Unexpected transformed file list. Do not commit.'
}

if ($TransformScript) {
    $scriptPath = Join-Path $Repository $TransformScript
    if (Test-Path -LiteralPath $scriptPath) {
        Remove-Item -LiteralPath $scriptPath -Force
    }
}

Write-Host 'Transformation finalized successfully.' -ForegroundColor Green
Write-Host 'Normalized : UTF-8 without BOM, LF, no trailing whitespace, exactly one final LF'
Write-Host "Changed    : $($ExpectedFiles -join ', ')"
