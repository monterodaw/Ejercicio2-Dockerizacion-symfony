#!/bin/sh
set -e
mkdir -p /etc/nginx/certs
if [ ! -f /etc/nginx/certs/server.crt ]; then
  echo "[proxy] Generando certificado autofirmado..."
  openssl req -x509 -nodes -days 365 -newkey rsa:2048 -keyout /etc/nginx/certs/server.key -out /etc/nginx/certs/server.crt -subj "/C=ES/ST=Andalucia/L=Sevilla/O=ProyectoSymfony/CN=localhost"
else
  echo "[proxy] Certificado ya existe, reutilizándolo."
fi
exec nginx -g "daemon off;"
