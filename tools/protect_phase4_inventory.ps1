[CmdletBinding()]
param([string]$Repository = (Get-Location).Path)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
Set-Location -LiteralPath $Repository
$sensitive = 'phase4-heating-actuators.txt'
$tracked = @(& git ls-files -- $sensitive)
if ($LASTEXITCODE -ne 0) { throw 'Unable to inspect Git tracking state.' }
if ($tracked.Count -gt 0) {
    throw "$sensitive is already tracked. Remove it from the index before continuing."
}
$exclude = Join-Path $Repository '.git\info\exclude'
$content = if (Test-Path -LiteralPath $exclude) {
    [IO.File]::ReadAllText($exclude)
} else { '' }
$rule = '/' + $sensitive
if (($content -split "`r?`n") -notcontains $rule) {
    $content = $content.Replace("`r`n", "`n").Replace("`r", "`n").TrimEnd("`n")
    if ($content) { $content += "`n" }
    $content += $rule + "`n"
    [IO.File]::WriteAllText($exclude, $content, [Text.UTF8Encoding]::new($false))
}
$ignored = (& git check-ignore -- $sensitive)
if ($LASTEXITCODE -ne 0) { throw "$sensitive is not ignored." }
Write-Host "$sensitive is untracked and locally ignored." -ForegroundColor Green
