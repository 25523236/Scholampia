# tahap 1: build frontend Vue jadi file statis
FROM node:22-alpine AS build
WORKDIR /app
COPY frontend/package*.json ./
RUN npm ci
COPY frontend/ .
ENV VITE_API_URL=/backend/api
RUN npm run build

# tahap 2: apache + php, isinya hasil build tadi plus backend
FROM php:8.3-apache
RUN docker-php-ext-install pdo_mysql
COPY docker/app/apache.conf /etc/apache2/sites-available/000-default.conf
COPY --from=build /app/dist /var/www/html
# yang dicopy api sama config aja, biar file .sql nggak bisa dibuka dari browser
COPY backend/api /var/www/html/backend/api
COPY backend/config /var/www/html/backend/config
