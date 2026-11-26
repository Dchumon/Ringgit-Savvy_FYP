$ErrorActionPreference = 'Stop'
Push-Location (Join-Path $PSScriptRoot '..')
try {
    flutter gen-l10n
    if ($LASTEXITCODE -ne 0) { throw 'Flutter localization generation failed.' }
    node tools/generate_localization_bridge.cjs
    if ($LASTEXITCODE -ne 0) { throw 'Saved-text bridge generation failed.' }
    node tools/localization_inventory.cjs --check
    if ($LASTEXITCODE -ne 0) { throw 'Translation coverage check failed.' }
} finally {
    Pop-Location
}
