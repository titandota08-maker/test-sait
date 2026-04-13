$files = @(
    'index.html',
    'style.css',
    'auth.js',
    'active-records.html',
    'booking.html',
    'card-example.html',
    'monobank-confirm.html',
    'payment.html',
    'payment-success.html'
)

$images = @(
    'olgamaster.png',
    'MarinaMaster.png',
    'gallery-1.jpg',
    'gallery-2.jpg',
    'gallery-3.webp',
    'gallery-4.jpg',
    'gallery-5.jpg'
)

$all = $files + $images

foreach ($file in $all) {
    $source = Join-Path -Path (Resolve-Path "..\") -ChildPath $file
    if (Test-Path $source) {
        Copy-Item -Path $source -Destination . -Force
        Write-Host "Copied: $file"
    } else {
        Write-Warning "Missing source file: $file"
    }
}

Write-Host "Deploy package prepared in $(Get-Location)"
