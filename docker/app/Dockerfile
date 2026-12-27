# Dockerfile: resep membuat image container `app`. dibaca dari atas ke bawah, tiap baris = satu langkah.
# dibagi dua tahap (multi-stage): tahap 1 buat membangun frontend, tahap 2 jadi container yang dijalankan.

# ===== TAHAP 1: build frontend Vue jadi file statis (HTML/CSS/JS) =====
FROM node:22-alpine AS build
# semua perintah di bawah dijalankan di folder /app di dalam container
WORKDIR /app
# salin package.json dulu (belum seluruh kode) supaya hasil `npm ci` bisa di-cache Docker.
# selama package.json nggak berubah, build ulang jadi cepat
COPY frontend/package*.json ./
# pasang semua library sesuai package-lock.json
RUN npm ci
# baru salin seluruh kode frontend
COPY frontend/ .
# alamat backend untuk versi Docker: relatif, karena frontend dan PHP ada di alamat yang sama (satu container)
ENV VITE_API_URL=/backend/api
# hasil build keluar di folder /app/dist
RUN npm run build

# ===== TAHAP 2: Apache + PHP, isinya hasil build tadi + backend =====
FROM php:8.3-apache
# ekstensi PHP supaya bisa ngomong ke MySQL lewat PDO
RUN docker-php-ext-install pdo_mysql
# nyalakan modul Apache: expires + headers = atur lama cache browser, deflate = kompres (gzip) file
RUN a2enmod expires headers deflate
# zona waktu PHP = WIB
RUN echo "date.timezone=Asia/Jakarta" > /usr/local/etc/php/conf.d/zona-waktu.ini
# pengaturan Apache (routing halaman Vue, cache, keamanan)
COPY docker/app/apache.conf /etc/apache2/sites-available/000-default.conf
# hasil build frontend jadi isi website
COPY --from=build /app/dist /var/www/html
# yang dicopy cuma api sama config, biar file .sql nggak bisa dibuka dari browser
COPY backend/api /var/www/html/backend/api
COPY backend/config /var/www/html/backend/config

# folder tempat PHP nyimpen berkas upload (risk_check.php). dibikin sekarang dan dikasih ke www-data (user Apache),
# kalau nggak, PHP nggak punya izin bikin folder di dalam /var/www/html dan upload poster gagal.
RUN mkdir -p /var/www/html/backend/storage && chown -R www-data:www-data /var/www/html/backend/storage
