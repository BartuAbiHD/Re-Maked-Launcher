# Signs catalog/catalog.toml. Run after every catalog change, then commit both files.
# The private key never goes into the repository.
param([string]$Key = "$env:USERPROFILE\.re-maked-launcher\catalog-signing-key.pem")
$ErrorActionPreference = 'Stop'
$catalog = Join-Path $PSScriptRoot '..\catalog\catalog.toml'
$openssl = (Get-Command openssl -ErrorAction SilentlyContinue).Source
if (-not $openssl) { $openssl = Join-Path $env:ProgramFiles 'Git\usr\bin\openssl.exe' }
$raw = New-TemporaryFile
try {
    & $openssl pkeyutl -sign -inkey $Key -rawin -in $catalog -out $raw.FullName
    if ($LASTEXITCODE -ne 0) { throw 'signing failed' }
    [IO.File]::WriteAllText("$catalog.sig", [Convert]::ToBase64String([IO.File]::ReadAllBytes($raw.FullName)) + "`n")
} finally {
    Remove-Item $raw.FullName
}
Write-Output "Signed $catalog"
