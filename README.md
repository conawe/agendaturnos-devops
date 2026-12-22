# AgendaTurnos · DevOps Semana 8

Proyecto académico de la Unidad 3. Implementa un portal web **estático** de información y solicitud simulada de horas médicas, servido por **Nginx mediante Docker**, con pipeline CI/CD en GitHub Actions y monitoreo local mediante logs y métricas.

> No es un servicio médico real. El formulario no envía ni almacena información y no existe API ni base de datos.

## Requisitos de la evaluación cubiertos

- Portal estático con especialidades, horarios simulados, formulario no funcional y estado general.
- `http://localhost:8080` y ruta obligatoria `http://localhost:8080/verificacion.html`.
- Dockerfile y `compose.yaml` reproducibles.
- Healthcheck, límites formativos de CPU/memoria y rotación de logs.
- Pipeline `.github/workflows/ci-cd.yml` con jobs separados `build`, `test` y `deploy`.
- Activación por `push`, `pull_request` y ejecución manual.
- `deploy` depende de `test` y solo avanza desde `main` (o ejecución manual sobre main).
- Evidencia de respuesta 404 para una ruta inexistente.
- Scripts PowerShell para carga controlada, estabilidad y tres mediciones comparables.

## Estructura

```text
agendaturnos-devops/
├── .github/workflows/ci-cd.yml
├── evidencias/README.md
├── nginx/default.conf
├── scripts/
│   ├── generar-carga.ps1
│   ├── mediciones-desempeno.ps1
│   └── pruebas-estabilidad.ps1
├── src/
│   ├── app.js
│   ├── index.html
│   ├── styles.css
│   └── verificacion.html
├── .dockerignore
├── .env.example
├── .gitignore
├── compose.yaml
├── Dockerfile
└── README.md
```

## Ejecución local

```powershell
Copy-Item .env.example .env
docker compose config
docker compose up -d --build
docker compose ps
```

Abrir:

- Portal: http://localhost:8080
- Verificación: http://localhost:8080/verificacion.html

## Monitoreo requerido por la evaluación

### Logs y ruta inexistente

```powershell
.\scripts\pruebas-estabilidad.ps1
```

También puede revisarse directamente:

```powershell
docker logs --tail 50 --timestamps agendaturnos-web
```

### Tres mediciones comparables

```powershell
.\scripts\mediciones-desempeno.ps1
```

El script guarda en `evidencias/mediciones-docker-stats.txt`:

1. Servicio recién iniciado.
2. Después de 30 solicitudes.
3. Después de 15 segundos sin nuevas solicitudes.

Las columnas incluyen nombre, CPU, memoria usada/límite, porcentaje de memoria, red, BLOCK I/O y PIDs.

## Flujo CI/CD exigido

1. Publicar primero `main` en un repositorio GitHub público.
2. Crear una rama de trabajo, por ejemplo `feature/ajuste-agenda`.
3. Realizar un cambio pequeño y abrir un Pull Request hacia `main`.
4. Confirmar una ejecución exitosa del PR: `build` y `test` deben aprobarse; `deploy` debe quedar omitido por condición.
5. Fusionar el Pull Request.
6. Confirmar una segunda ejecución exitosa originada por el push a `main`: `build`, `test` y `deploy` deben aprobarse.

## Seguridad y DevSecOps inicial

- El puerto se publica únicamente en `127.0.0.1`, no en todas las interfaces del equipo.
- `permissions: contents: read` limita el token automático del workflow.
- `.env` no se versiona; `.env.example` solo contiene valores no sensibles.
- Nginx incorpora cabeceras HTTP básicas de seguridad y oculta su versión.
- `no-new-privileges:true` evita elevación adicional de privilegios dentro del contenedor.
- La rotación `json-file` limita el crecimiento de logs.
- El pipeline conserva evidencia diagnóstica con `if: always()` y limpia recursos al finalizar.

## Cierre

```powershell
docker compose down
```

Los valores de logs y métricas del informe deben corresponder a la ejecución real obtenida en el computador local; no deben inventarse ni inferirse desde ejemplos.
