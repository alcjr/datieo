up:        ; docker compose up -d --build
migrate:   ; docker compose exec web python manage.py migrate
shell:     ; docker compose exec web python manage.py shell
test:      ; docker compose exec web pytest
schema:    ; docker compose exec web python manage.py exportar_esquema_canonico docs/canonico.schema.json
skills:    ; docker compose exec web python manage.py listar_skills
