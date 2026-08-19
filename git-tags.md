# Guía rápida de tags para commits en Git

# Tipos de commits (tags)
feat:       Agrega una nueva funcionalidad al proyecto.
fix:        Corrige un bug o error en el código.
docs:       Cambios en la documentación (README, comentarios, wiki).
style:      Cambios de formato, estilo o limpieza de código (sin afectar funcionalidad).
refactor:   Refactorización de código (mejora estructura sin cambiar comportamiento).
perf:       Cambios que mejoran el rendimiento.
test:       Agregar o corregir tests.
build:      Cambios en el sistema de construcción, dependencias o scripts.
ci:         Cambios en configuración de integración continua (CI/CD).
chore:      Tareas generales de mantenimiento que no afectan la app (actualizaciones de librerías, limpieza de archivos).
revert:     Revertir un commit anterior.
wip:        Work in Progress, trabajo en progreso (no listo para producción).

# Sufijos opcionales
+:          Añade algo importante a un tag existente.
-:          Elimina o revierte algo.
!:          Cambio que rompe compatibilidad (breaking change).

# Ejemplos de commits
feat: agregar pantalla de login
fix: corregir validación de email
docs: actualizar README con instrucciones de setupb
style: aplicar formato Prettier a todos los archivos
refactor: extraer lógica de pagos a un servicio independiente
perf: optimizar query de usuarios
test: agregar test para endpoint de registro
build: actualizar versión de Node en Dockerfile
ci: configurar pipeline en GitHub Actions
chore: limpiar archivos temporales
revert: revertir commit 123abc
wip: implementación inicial del carrito de compras

# Tips de uso
- Siempre escribir en **imperativo**: "Agregar", "Corregir", "Actualizar".
- Mantener los mensajes claros y concisos (50-72 caracteres en el título).
- Usar cuerpo del commit para explicar **el porqué** si es necesario.
- Separar commits por tipo de cambio: funcionalidad, corrección, docs, refactor, etc.
