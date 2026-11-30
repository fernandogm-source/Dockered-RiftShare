# RiftShare: catálogo de cartas de Riftbound con Docker

Aplicación web (Express 5 + PostgreSQL) con catálogo, colección, perfil y panel de administración.

Imágenes publicadas en GitHub Container Registry:
- `ghcr.io/fernandogm-source/riftshare-app:1.0`: la aplicación
- `ghcr.io/fernandogm-source/riftshare-postgres:1.0`: PostgreSQL 18 con el catálogo inicial

## Requisitos

Solo Docker Desktop (con Docker Compose). No hace falta instalar Node.js ni PostgreSQL.

## Puesta en marcha

```powershell
git clone https://github.com/fernandogm-source/dockered-riftshare.git
cd riftshare-docker
Copy-Item .env.example .env   # edita .env y pon tu propia contraseña y JWT_SECRET
docker compose pull
docker compose up -d
```

Abre http://localhost:3000

## Parar

```powershell
docker compose down      # para y borra los contenedores (los datos se conservan)
docker compose down -v   # además BORRA los datos (vuelve el catálogo inicial)
```
