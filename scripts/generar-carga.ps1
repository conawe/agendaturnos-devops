$ErrorActionPreference = "Stop"
$BaseUrl = "http://localhost:8080"

Write-Host "Generando 30 solicitudes controladas a AgendaTurnos..." -ForegroundColor Cyan
1..30 | ForEach-Object {
    $result = curl.exe --silent --output NUL --write-out "%{http_code} %{time_total}" "$BaseUrl/"
    Write-Host ("Solicitud {0:D2}: {1}" -f $_, $result)
}
Write-Host "Carga controlada finalizada." -ForegroundColor Green
