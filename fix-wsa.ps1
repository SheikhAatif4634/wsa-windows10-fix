$files = Get-ChildItem -Path $PSScriptRoot -Recurse -Filter "AppxManifest.xml"
if (-not $files) {
    Write-Host "AppxManifest.xml nahi mila. Script ko WSA wale folder me rakho." -ForegroundColor Red
    Pause
    exit
}
foreach ($file in $files) {
    $text = Get-Content $file.FullName -Raw
    $newText = $text -replace '10\.0\.22000\.\d+', '10.0.19041.0'
    if ($text -ne $newText) {
        Set-Content $file.FullName $newText
        Write-Host "Fix ho gaya: $($file.FullName)" -ForegroundColor Green
    }
}
Write-Host "Done. Ab installer chalao."
Pause
