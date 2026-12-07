[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)][string]$ManifestPath,
    [string]$Repository = (Get-Location).Path
)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
Set-Location -LiteralPath $Repository
if (-not (Test-Path -LiteralPath '.git')) { throw 'Run from the repository root.' }
$manifest = Get-Content -LiteralPath $ManifestPath -Raw | ConvertFrom-Json
$head = (& git rev-parse --short=12 HEAD).Trim()
if ($LASTEXITCODE -ne 0 -or $head -ne $manifest.base_commit) { throw "Expected commit $($manifest.base_commit), found $head." }
$dirty = @(& git status --short --untracked-files=no)
if ($LASTEXITCODE -ne 0 -or $dirty.Count -gt 0) { throw 'Tracked working-tree changes exist.' }
$repoFull = [IO.Path]::GetFullPath($Repository).TrimEnd([IO.Path]::DirectorySeparatorChar) + [IO.Path]::DirectorySeparatorChar
$stage = Join-Path ([IO.Path]::GetTempPath()) ('ha-patch-stage-' + [guid]::NewGuid().ToString('N'))
$backup = Join-Path ([IO.Path]::GetTempPath()) ('ha-patch-backup-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $stage,$backup -Force | Out-Null
$validated = @()
try {
    foreach ($entry in $manifest.files) {
        $relative = ([string]$entry.path).Replace('\','/')
        if ([string]::IsNullOrWhiteSpace($relative) -or [IO.Path]::IsPathRooted($relative) -or $relative.Contains('../')) { throw "Unsafe target path: $relative" }
        $target = [IO.Path]::GetFullPath((Join-Path $Repository $relative))
        if (-not $target.StartsWith($repoFull,[StringComparison]::OrdinalIgnoreCase)) { throw "Target escapes repository: $relative" }
        $bytes = [Convert]::FromBase64String([string]$entry.gzip_base64)
        $input = [IO.MemoryStream]::new($bytes)
        $gzip = [IO.Compression.GzipStream]::new($input,[IO.Compression.CompressionMode]::Decompress)
        $output = [IO.MemoryStream]::new(); $gzip.CopyTo($output); $gzip.Dispose(); $input.Dispose()
        $content = $output.ToArray(); $output.Dispose()
        $sha = [BitConverter]::ToString([Security.Cryptography.SHA256]::Create().ComputeHash($content)).Replace('-','').ToLowerInvariant()
        if ($sha -ne ([string]$entry.sha256).ToLowerInvariant()) { throw "Payload hash mismatch: $relative" }
        $staged = Join-Path $stage $relative; New-Item -ItemType Directory -Path (Split-Path $staged -Parent) -Force | Out-Null; [IO.File]::WriteAllBytes($staged,$content)
        $validated += [pscustomobject]@{ Relative=$relative; Target=$target; Staged=$staged; Existed=(Test-Path -LiteralPath $target -PathType Leaf) }
    }
    if ($validated.Count -eq 0) { throw 'Manifest contains no files.' }
    $duplicates = $validated.Relative | Group-Object | Where-Object Count -gt 1
    if ($duplicates) { throw "Duplicate manifest path: $($duplicates.Name -join ', ')" }
    foreach ($item in $validated) {
        if ($item.Existed) { $saved=Join-Path $backup $item.Relative; New-Item -ItemType Directory -Path (Split-Path $saved -Parent) -Force | Out-Null; Copy-Item -LiteralPath $item.Target -Destination $saved -Force }
    }
    try {
        foreach ($item in $validated) { New-Item -ItemType Directory -Path (Split-Path $item.Target -Parent) -Force | Out-Null; Copy-Item -LiteralPath $item.Staged -Destination $item.Target -Force }
        & (Join-Path $Repository 'tools\finalize_patch_transform.ps1') -Repository $Repository -ExpectedFiles $validated.Relative -TransformScript ([string]$manifest.transform_script)
    }
    catch {
        foreach ($item in $validated) {
            $saved=Join-Path $backup $item.Relative
            if ($item.Existed) { Copy-Item -LiteralPath $saved -Destination $item.Target -Force }
            elseif (Test-Path -LiteralPath $item.Target) { Remove-Item -LiteralPath $item.Target -Force }
        }
        throw
    }
}
finally { Remove-Item -LiteralPath $stage,$backup -Recurse -Force -ErrorAction SilentlyContinue }
