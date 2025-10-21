Write-Host  "  ============================================" -ForegroundColor Cyan
Write-Host  "  =     Dariov Office Installer (HR)         =" -ForegroundColor Cyan
Write-Host  "  ============================================" -ForegroundColor Cyan
Write-Host  ""

Write-Host " 1) Pokrecem instalaciju" -ForegroundColor Green
Write-Host " 2) Izlazim" -ForegroundColor Red

$odgovor = Read-Host "`n Biraj operaciju (1-2)"

if ($odgovor -ne "1") {
    exit
}
if ($odgovor -eq "1") {
    if (Test-Path "C:\Program Files\Microsoft Office" -PathType Container) {
    if ((Get-ChildItem "C:\Program Files\Microsoft Office" -Recurse | Measure-Object).Count -gt 0) {
        Write-Host " MS office je vec instaliran!" -ForegroundColor Yellow
        Pause
        exit
    }
}

    mkdir "C:\Office_instalacija"
    Invoke-WebRequest -Uri "https://raw.githubusercontent.com/Batman123n/Office-installation-script/refs/heads/main/config.xml" -OutFile "C:\Office_instalacija\config.xml"
    Invoke-WebRequest -Uri "https://github.com/Batman123n/Office-installation-script/raw/refs/heads/main/setup_office.exe" -OutFile "C:\Office_instalacija\setup_office.exe"
    Write-Host " Ako zelis neke odredene aplikacije, idi u C:\Office_instalacija i uredi config.xml. :)" -ForegroundColor Green
    Pause
    Start-Process -FilePath "C:\Office_instalacija\setup_office.exe" -ArgumentList "/configure C:\Office_instalacija\config.xml" -Verb RunAs -Wait
    Remove-Item "C:\Office_instalacija" -Recurse -Force
}