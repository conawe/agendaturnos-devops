$ErrorActionPreference = "Stop"
$service = "agendaturnos"
$containerId = (docker compose ps -q $service).Trim()
if (-not $containerId) { throw "No se encontró el contenedor. Ejecuta docker compose up -d --build primero." }

New-Item -ItemType Directory -Force -Path evidencias | Out-Null
$out = "evidencias/mediciones-docker-stats.txt"

function Measure-Stats($label) {
    Add-Content $out ""
    Add-Content $out ("=== {0} | {1} ===" -f $label, (Get-Date -Format o))
    docker stats --no-stream --format "table {{.Name}}\t{{.CPUPerc}}\t{{.MemUsage}}\t{{.MemPerc}}\t{{.NetIO}}\t{{.BlockIO}}\t{{.PIDs}}" $containerId | Tee-Object -FilePath $out -Append
}

Clear-Content $out -ErrorAction SilentlyContinue
Measure-Stats "M1 - servicio recien iniciado"

Write-Host "Generando 30 solicitudes..." -ForegroundColor Cyan
1..30 | ForEach-Object { curl.exe --silent --output NUL http://localhost:8080/ }
Measure-Stats "M2 - despues de 30 solicitudes"

Write-Host "Esperando 15 segundos sin nuevas solicitudes..." -ForegroundColor Cyan
Start-Sleep -Seconds 15
Measure-Stats "M3 - despues de periodo sin carga"

Write-Host "Mediciones guardadas en $out" -ForegroundColor Green
