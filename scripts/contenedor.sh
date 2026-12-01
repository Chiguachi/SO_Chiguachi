#!/bin/bash
set -e

# Eliminar el contenedor anterior si existe
if docker container inspect estado-c >/dev/null 2>&1; then
    docker rm -f estado-c
fi

# Crear contenedor seguro
docker run -d \
  --name estado-c \
  --restart unless-stopped \
  --user 65534:65534 \
  --cap-drop ALL \
  --security-opt no-new-privileges \
  --read-only \
  --memory 128m \
  --cpus 0.5 \
  --pids-limit 64 \
  -p 127.0.0.1:8081:8080 \
  --tmpfs /tmp:rw,noexec,nosuid,nodev,size=16m \
  python:3.12-alpine \
  python3 -c '
from http.server import BaseHTTPRequestHandler, HTTPServer

class Estado(BaseHTTPRequestHandler):
    def do_GET(self):
        self.send_response(200)
        self.send_header("Content-Type", "text/html; charset=utf-8")
        self.end_headers()
        self.wfile.write(b"<html><body><h1>Servidor en produccion</h1><p>Contenedor estado-c funcionando correctamente.</p></body></html>")

HTTPServer(("0.0.0.0", 8080), Estado).serve_forever()
'

echo "Contenedor estado-c creado correctamente."

