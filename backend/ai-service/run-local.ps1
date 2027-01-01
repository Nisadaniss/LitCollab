$ErrorActionPreference = 'Stop'
if (-not $env:GOOGLE_APPLICATION_CREDENTIALS -or -not (Test-Path -LiteralPath $env:GOOGLE_APPLICATION_CREDENTIALS)) {
    throw 'GOOGLE_APPLICATION_CREDENTIALS geçerli hizmet hesabı JSON dosyasını göstermeli.'
}
$enteredKey = $false
if (-not $env:GEMINI_API_KEY) {
    $secureKey = Read-Host 'Gemini API anahtarı' -AsSecureString
    $pointer = [Runtime.InteropServices.Marshal]::SecureStringToBSTR($secureKey)
    try { $env:GEMINI_API_KEY = [Runtime.InteropServices.Marshal]::PtrToStringBSTR($pointer); $enteredKey = $true }
    finally { [Runtime.InteropServices.Marshal]::ZeroFreeBSTR($pointer) }
}
try {
    Set-Location $PSScriptRoot
    & node server.mjs
    if ($LASTEXITCODE -ne 0) { throw 'AI servisi durdu.' }
} finally {
    if ($enteredKey) { Remove-Item Env:GEMINI_API_KEY -ErrorAction SilentlyContinue }
}
