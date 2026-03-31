FROM php:8.2-apache

RUN apt-get update && apt-get install -y \
    git curl libpng-dev libjpeg-dev libfreetype6-dev libonig-dev \
    libxml2-dev libzip-dev libicu-dev zip unzip \
    && docker-php-ext-configure gd --with-freetype --with-jpeg \
    && docker-php-ext-install mysqli pdo pdo_mysql mbstring zip gd intl \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/* \
    && a2enmod rewrite expires headers

COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

RUN sed -i 's|DocumentRoot /var/www/html|DocumentRoot /var/www/html/app/web|g' \
    /etc/apache2/sites-available/000-default.conf

RUN mkdir -p /var/www/html/app \
    && chown -R www-data:www-data /var/www/html/app

WORKDIR /var/www/html/app

USER www-data