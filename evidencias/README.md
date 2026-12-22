# Evidencias de evaluación

Esta carpeta se utiliza solo para resultados generados durante las pruebas. Los archivos de métricas, logs y capturas están ignorados por Git para evitar publicar información accidentalmente.

Evidencias mínimas a obtener:

1. Workflow YAML comentado.
2. Ejecución exitosa por Pull Request (build + test; deploy omitido por condición).
3. Ejecución exitosa por push a `main` (build + test + deploy).
4. `docker compose up -d --build` y `docker compose ps`.
5. Portal en `http://localhost:8080`.
6. `http://localhost:8080/verificacion.html`.
7. `docker logs` luego de acceder a `/`, `/verificacion.html` y `/ruta-inexistente`.
8. Tres mediciones comparables de `docker stats --no-stream`.
9. Cuatro mejoras vinculadas con la evidencia real.

No inventar valores. El análisis final debe utilizar los resultados observados en el equipo local.
