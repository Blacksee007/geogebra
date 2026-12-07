param(
    [ValidateSet('web', 'desktop', 'check')]
    [string]$Mode = 'web'
)

$ErrorActionPreference = 'Stop'
Push-Location $PSScriptRoot
try {
    switch ($Mode) {
        'web' { & .\gradlew.bat -p source/web :web:run '-Pgbind=127.0.0.1' --console=plain }
        'desktop' { & .\gradlew.bat -p source/desktop :desktop:run --console=plain }
        'check' { & .\gradlew.bat -p source/web :web:compileJava --console=plain }
    }
    if ($LASTEXITCODE -ne 0) { throw "Gradle ist mit Fehlercode $LASTEXITCODE beendet worden." }
} finally {
    Pop-Location
}
