param(
  [Parameter(Mandatory)]
  [string] $BuildDirectory
)

# Read the snapshot compiled by rmtools, even if the branch has moved since the build.
$header = Join-Path $BuildDirectory '*-src-*\main\php_version.h'
$version = @(Select-String -Path $header -Pattern '^#define\s+PHP_VERSION\s+"([^"]+)"')
if ($version.Count -ne 1) {
  throw "Expected one PHP_VERSION definition in $header, found $($version.Count)."
}

$version[0].Matches[0].Groups[1].Value
