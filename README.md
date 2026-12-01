# Proyecto Symfony - Ejercicio 2

## Despliegue con Docker

### Requisitos previos
- **Docker Engine** y plugin **Docker Compose** instalados.
- Puertos `80` y `443` libres en el equipo anfitrión.

### Cómo crear el archivo `.env.docker`
1. Crea el fichero `.env.docker` copiando la plantilla incluida en el repositorio:
   ```bash
   cp .env.docker.dist .env.docker
   ```
2. Abre `.env.docker` y cambia las contraseñas de MariaDB (`MARIADB_PASSWORD` y `MARIADB_ROOT_PASSWORD`), el valor de `APP_SECRET` (puedes generar uno aleatorio con `php -r "echo bin2hex(random_bytes(16)), PHP_EOL;"`) y actualiza la contraseña dentro de `DATABASE_URL`.

### Comandos para arrancar y parar
- **Construir las imágenes y arrancar los contenedores en segundo plano:**
  ```bash
  docker compose up -d --build
  ```
- **Parar los contenedores (manteniendo la base de datos y los archivos subidos):**
  ```bash
  docker compose down
  ```
- **Parar los contenedores y borrar también los volúmenes (elimina datos y certificados):**
  ```bash
  docker compose down -v
  ```

### URL de acceso
Abre en tu navegador: **`https://localhost/contacto`**  
*(Al usar un certificado autofirmado, acepta la advertencia de seguridad del navegador para entrar).*
