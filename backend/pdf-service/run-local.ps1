$ErrorActionPreference = 'Stop'

if (-not $env:GOOGLE_APPLICATION_CREDENTIALS) {
    throw 'Set GOOGLE_APPLICATION_CREDENTIALS to a Firebase service-account JSON path outside this repository.'
}
if (-not (Test-Path -LiteralPath $env:GOOGLE_APPLICATION_CREDENTIALS -PathType Leaf)) {
    throw 'The GOOGLE_APPLICATION_CREDENTIALS file does not exist.'
}

$env:SERVER_ADDRESS = '127.0.0.1'
$env:SERVER_PORT = '8080'
if (-not $env:PDF_STORAGE_ROOT) { $env:PDF_STORAGE_ROOT = './private-pdf-storage/files' }
if (-not $env:PDF_TEMP_ROOT) { $env:PDF_TEMP_ROOT = './private-pdf-storage/tmp' }

$mavenCommand = Get-Command mvn.cmd -ErrorAction SilentlyContinue
if ($mavenCommand) {
    $maven = $mavenCommand.Source
} else {
    $candidates = Get-ChildItem (Join-Path $env:ProgramFiles 'JetBrains') -Directory -ErrorAction SilentlyContinue |
        ForEach-Object { Join-Path $_.FullName 'plugins\maven\lib\maven3\bin\mvn.cmd' } |
        Where-Object { Test-Path -LiteralPath $_ -PathType Leaf }
    $maven = $candidates | Select-Object -First 1
    if (-not $maven) { throw 'Maven bulunamadı. Maven kurun veya IntelliJ Maven yolunu PATH içine ekleyin.' }
}
& $maven spring-boot:run
if ($LASTEXITCODE -ne 0) { throw 'PDF servisi başlatılamadı.' }
