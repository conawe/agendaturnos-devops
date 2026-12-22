$ErrorActionPreference = "Continue"
Write-Host "1) Página principal" -ForegroundColor Cyan
curl.exe -i http://localhost:8080/
Write-Host "`n2) Ruta de verificación" -ForegroundColor Cyan
curl.exe -i http://localhost:8080/verificacion.html
Write-Host "`n3) Ruta inexistente (se espera HTTP 404)" -ForegroundColor Cyan
curl.exe -i http://localhost:8080/ruta-inexistente
Write-Host "`n4) Logs recientes" -ForegroundColor Cyan
docker logs --tail 30 --timestamps agendaturnos-web
