# DATIEO

Preparación de documentos previa al chunking de un RAG: canónico + enrutado por tipo (pgvector, PostgreSQL, PostGIS, storage).

## Arranque
```bash
cp .env.example .env
make up          # db (PostGIS+pgvector), redis, web, worker
make migrate
docker compose exec web python manage.py createsuperuser
```
Panel: http://localhost:8000/ · Estado de extensiones: `/health/` · Admin: `/admin/` · Tests: `make test` · Skills: `make skills`.

## Estructura
`apps/documentos` (Documento, IndiceElemento, schemas del canónico) · `apps/texto` (pgvector) · `apps/tablas` ·
`apps/geoespacial` (PostGIS) · `apps/imagenes` · `apps/busqueda` · `apps/agentes/{base,ingesta}`.
Ver `docs/PROCESOS.md`.

## Añadir una skill
Crea la clase en `apps/agentes/<agente>/skills/`, define `nombre`, `entrada`, `salida`, `ejecutar()` y decórala con `@registrar_skill`.
Añade el paso al `pipeline` del agente y un test.

## Estado
Fases 0 y 1 hechas. Implementadas: `detectar_formato`, `calcular_hash`, `extraer_docx`, `extraer_pdf`, `generar_canonico`, `enrutar_elementos`. Pendientes con contrato: `extraer_xlsx`, `extraer_imagen`, `extraer_geo`, `detectar_coordenadas` (Fase 2).

Tests: `make test` (los de integración necesitan la base PostgreSQL con PostGIS y pgvector de `docker compose`).
