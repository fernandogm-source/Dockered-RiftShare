# 1. Imagen base: Alpine con Node.js 26 ya instalado
FROM node:26-alpine
LABEL org.opencontainers.image.source=https://github.com/fernandogm-source/Dockered-RiftShare

# 2. Carpeta de trabajo dentro de la imagen (backend/ va dentro de /app)
WORKDIR /app/backend

# 3. Primero solo los archivos de dependencias, e instalarlas
COPY backend/package.json backend/package-lock.json ./
RUN npm ci --omit=dev

# 4. Después, el código del backend y el frontend
COPY backend/src ./src
COPY frontend /app/frontend

# 5. Ejecutar con un usuario sin privilegios (no root)
USER node

# 6. Documentar el puerto en el que escucha la app
EXPOSE 3000

# 7. Comando que se ejecuta al arrancar el contenedor
CMD ["node", "src/app.js"]