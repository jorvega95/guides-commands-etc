# 1. Abre una terminal (Git Bash, PowerShell, etc.)
# Reemplaza tu correo personal en el siguiente comando

ssh-keygen -t ed25519 -C "tucorreo@personal.com"

# -t ed25519: Tipo de clave (ed25519 es más moderna y segura que RSA)
# -C "correo": Comentario útil para identificar la clave (aparece en GitHub)
# Presiona Enter para guardar en la ruta por defecto (~/.ssh/id_ed25519),
# o escribe una ruta personalizada (ej: ~/.ssh/id_github_personal)

# 2. El sistema te preguntará:
# "Enter passphrase (empty for no passphrase):"
# Puedes dejarlo vacío (solo presiona Enter), o escribir una passphrase segura.
# Luego te pedirá confirmarla.

# 3. Agrega la clave SSH a tu agente (opcional pero recomendado)

# Inicia el agente SSH en segundo plano (solo si tienes passphrase):
eval "$(ssh-agent -s)"

# Agrega la clave privada al agente (usa el nombre que hayas elegido):
ssh-add ~/.ssh/id_ed25519

# 4. Copia la clave pública al portapapeles
# (Mac: pbcopy, Linux: xclip, Windows: clip)

# En Windows (Git Bash):
cat ~/.ssh/id_ed25519.pub | clip

# En Linux:
xclip -sel clip < ~/.ssh/id_ed25519.pub

# En macOS:
pbcopy < ~/.ssh/id_ed25519.pub

# 5. Ve a tu cuenta de GitHub y agrega la clave:
# - Ir a https://github.com/settings/keys
# - Click en "New SSH Key"
# - Pega la clave pública
# - Asigna un título que identifique tu máquina (ej: "Laptop Personal")

# 6. (Opcional) Configura el archivo SSH si tienes varias cuentas

# Edita o crea el archivo de configuración:
nano ~/.ssh/config

# Ejemplo de configuración para cuenta personal:
Host github.com
  HostName github.com
  User git
  IdentityFile ~/.ssh/id_ed25519
  IdentitiesOnly yes

# Guarda y cierra (Ctrl+O, Enter, Ctrl+X en nano)

# 7. Verifica que todo funcione:

ssh -T git@github.com

# Si todo está bien, verás algo como:
# Hi jorvega95! You've successfully authenticated, but GitHub does not provide shell access.

