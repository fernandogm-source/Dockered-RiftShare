# 1. PostgreSQL 18 oficial sobre Alpine
FROM postgres:18-alpine

# 2. Metadatos para GitHub (fase 6)
LABEL org.opencontainers.image.source=https://github.com/fernandogm-source/Dockered-RiftShare

# 3. Scripts que se ejecutan solo la primera vez (volumen vacío), en orden alfabético
COPY 01-esquema.sql 02-datos.sql /docker-entrypoint-initdb.d/