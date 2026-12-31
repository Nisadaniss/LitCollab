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
    & $mavenCommand.Source spring-boot:run
} else {
    $knownMaven = Join-Path $env:ProgramFiles 'JetBrains\IntelliJ IDEA Community Edition 2025.2.4\plugins\maven\lib\maven3\bin\mvn.cmd'
    if (-not (Test-Path -LiteralPath $knownMaven -PathType Leaf)) {
        throw 'Maven was not found. Install Maven or set PATH to the IntelliJ bundled Maven directory.'
    }
    & $knownMaven spring-boot:run
}
