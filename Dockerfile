
FROM php:8.3-apache

# Dependensi sistem untuk ekstensi PHP
RUN apt-get update && apt-get install -y --no-install-recommends \
    libicu-dev \
    libzip-dev \
    libpng-dev \
    libjpeg62-turbo-dev \
    libfreetype6-dev \
    libcurl4-openssl-dev \
    unzip \
    git \
    && docker-php-ext-configure gd --with-freetype --with-jpeg \
    && docker-php-ext-install -j"$(nproc)" \
        intl \
        mysqli \
        pdo_mysql \
        mbstring \
        gd \
        zip \
        curl \
    && a2enmod rewrite \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Instal Composer
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

# Arahkan Apache ke folder public CodeIgniter
ENV APACHE_DOCUMENT_ROOT=/var/www/html/public

RUN sed -ri "s!/var/www/html!${APACHE_DOCUMENT_ROOT}!g" \
    /etc/apache2/sites-available/*.conf \
    /etc/apache2/apache2.conf

# Aktifkan AllowOverride All agar .htaccess berfungsi
RUN printf '%s\n' \
    '<Directory /var/www/html/public>' \
    '    AllowOverride All' \
    '    Require all granted' \
    '</Directory>' \
    > /etc/apache2/conf-available/sipakup.conf \
    && a2enconf sipakup

WORKDIR /var/www/html

# Salin source code
COPY . .

# Instal dependency production dan atur izin writable
RUN composer install \
    --no-dev \
    --no-interaction \
    --prefer-dist \
    --optimize-autoloader \
    && mkdir -p \
        writable/cache \
        writable/logs \
        writable/session \
        writable/debugbar \
        writable/uploads \
    && chown -R www-data:www-data writable \
    && chmod -R 775 writable

EXPOSE 80