# Shared by packaging and installer tests. Never downloads tools on a developer's PC.
function Find-Iscc([string]$Path = "") {
  if (-not $Path) { $Path = $env:ISCC }
  if (-not $Path) {
    $command = Get-Command ISCC.exe -ErrorAction SilentlyContinue
    if ($command) { $Path = $command.Source }
  }
  if (-not $Path) {
    foreach ($base in @($env:ProgramFiles, ${env:ProgramFiles(x86)}, (Join-Path $env:LOCALAPPDATA "Programs"))) {
      if ($base) {
        foreach ($folder in "Inno Setup 7", "Inno Setup 6") {
          $candidate = Join-Path $base "$folder/ISCC.exe"
          if (-not $Path -and (Test-Path -LiteralPath $candidate -PathType Leaf)) { $Path = $candidate }
        }
      }
    }
  }
  if (-not $Path) { throw "Inno Setup 6.7 or 7 is required. Install it or pass -Iscc <path-to-ISCC.exe>." }
  $resolved = (Get-Command $Path -ErrorAction Stop).Source
  # Inno Setup 6 has no --version; its banner names the major version only, so
  # pecofence.iss rejects releases older than 6.7.
  $previous = $ErrorActionPreference
  $ErrorActionPreference = "Continue" # ISCC 6 writes its usage text to stderr
  $banner = (& $resolved '/?' 2>&1 | ForEach-Object { "$_" }) -join "`n"
  $ErrorActionPreference = $previous
  if ($banner -notmatch 'Inno Setup 6 Command-Line Compiler') {
    $version = & $resolved --version
    if ($LASTEXITCODE -ne 0 -or "$version" -notmatch '^7\.') { throw "Expected Inno Setup 6.7 or 7, got: $version" }
  }
  return $resolved
}
