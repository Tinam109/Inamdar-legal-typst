[CmdletBinding(SupportsShouldProcess = $true)]
param(
  [ValidateRange(1, 365)]
  [int]$MaxAgeDays = 1
)

$workspacePath = [IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..'))
$buildPath = [IO.Path]::GetFullPath((Join-Path $workspacePath 'build'))
$workspacePrefix = $workspacePath.TrimEnd([IO.Path]::DirectorySeparatorChar) + [IO.Path]::DirectorySeparatorChar

if (-not $buildPath.StartsWith($workspacePrefix, [StringComparison]::OrdinalIgnoreCase)) {
  throw "Refusing to clean a build directory outside the workspace."
}

if (-not (Test-Path -LiteralPath $buildPath -PathType Container)) {
  exit 0
}

$cutoff = (Get-Date).AddDays(-$MaxAgeDays)

Get-ChildItem -LiteralPath $buildPath -File -Filter '*.pdf' |
  Where-Object { $_.LastWriteTime -lt $cutoff } |
  ForEach-Object {
    if ($PSCmdlet.ShouldProcess($_.FullName, "Delete PDF older than $MaxAgeDays day(s)")) {
      Remove-Item -LiteralPath $_.FullName -Force
    }
  }
