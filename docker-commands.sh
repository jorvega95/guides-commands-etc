#!/bin/bash
# ============================
#   Docker + Django Cheat Sheet
# ============================

# ----------------------------
# 1️⃣ Levantar contenedores
# ----------------------------
# Levantar sin reconstruir (uso diario)
docker-compose up -d

# Levantar y reconstruir (cambiaste Dockerfile o requirements.txt)
docker-compose up --build -d

# Ver logs en tiempo real
docker-compose logs -f web

# ----------------------------
# 2️⃣ Detener contenedores
# ----------------------------
# Detener sin borrar volúmenes
docker-compose down

# Detener y borrar volúmenes (útil si cambias credenciales o reset DB)
docker-compose down -v

# ----------------------------
# 3️⃣ Ejecutar comandos Django
# ----------------------------
# Entrar a un contenedor web
docker-compose exec web bash

#Ejecutar un comando sin entrar al contenedor
docker-compose exec web bash -c "cd apps && python ../manage.py startapp users"

# Ejecutar en un contenedor temporal
docker-compose run web python manage.py <comando>

# Ejecutar en un contenedor ya corriendo
docker-compose exec web python manage.py <comando>

# Ejemplos prácticos
docker-compose exec web python manage.py migrate
docker-compose exec web python manage.py createsuperuser
docker-compose exec web python manage.py shell

# ----------------------------
# 4️⃣ Otros comandos útiles
# ----------------------------
# Ver contenedores activos
docker ps

# Ver todos los contenedores (activos y parados)
docker ps -a

# Borrar contenedores parados
docker container prune

# Entrar al contenedor web
docker-compose exec web bash

# ----------------------------
# 5️⃣ Flujo típico de desarrollo diario
# ----------------------------
# 1. Levantar contenedores
docker-compose up -d

# 2. Migraciones y superusuario
docker-compose exec web python manage.py migrate
docker-compose exec web python manage.py createsuperuser

# 3. Hacer cambios en el código (volumen montado refleja los cambios automáticamente)

# 4. Ver logs en vivo
docker-compose logs -f web

# 5. Cuando terminas
docker-compose down
