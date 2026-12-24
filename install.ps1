$zip = Get-ChildItem -Path $PSScriptRoot -Filter "*.zip" | Select-Object -First 1
if (-not $zip) {
    Write-Host "ZIP file nahi mili. Original ZIP isi folder me rakho." -ForegroundColor Red
    Pause
    exit
}

$folder = Join-Path $PSScriptRoot "WSA"
Write-Host "1. Extract ho raha hai, rukna..."
Expand-Archive -Path $zip.FullName -DestinationPath $folder -Force

Write-Host "2. Windows 10 wala fix lag raha hai..."
$manifest = Get-ChildItem -Path $folder -Recurse -Filter "AppxManifest.xml"
foreach ($file in $manifest) {
    $text = Get-Content $file.FullName -Raw
    $newText = $text -replace '10\.0\.22000\.\d+', '10.0.19041.0'
    Set-Content $file.FullName $newText
}

Write-Host "3. Installer khul raha hai..."
$setup = Get-ChildItem -Path $folder -Recurse -Include "*.exe","*.msix","*.appx" | Select-Object -First 1
if ($setup) {
    Start-Process $setup.FullName
} else {
    Write-Host "Installer nahi mila, WSA folder khol ke khud chalao." -ForegroundColor Yellow
    Start-Process explorer.exe $folder
}
Pause
