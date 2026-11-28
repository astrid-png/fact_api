
FROM php:8.3-apache

RUN apt-get update && apt-get install -y \
    git unzip libxml2-dev libzip-dev \
    libonig-dev libicu-dev libpng-dev \
    && docker-php-ext-install \
    pdo_mysql bcmath mbstring soap zip intl gd \
    && rm -rf /var/lib/apt/lists/*

RUN a2enmod rewrite

WORKDIR /var/www/html

COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

COPY . .

RUN composer install --no-dev --prefer-dist \
    --no-interaction --optimize-autoloader

RUN mkdir -p storage/framework/cache \
    storage/framework/sessions storage/framework/views \
    storage/logs bootstrap/cache \
    && chown -R www-data:www-data storage bootstrap/cache

RUN sed -i 's!/var/www/html!/var/www/html/public!g' \
    /etc/apache2/sites-available/000-default.conf

RUN sed -i 's/Listen 80/Listen 10000/' /etc/apache2/ports.conf \
    && sed -i 's/:80>/:10000>/' \
    /etc/apache2/sites-available/000-default.conf

EXPOSE 10000

CMD php -r '$p=getenv("MYSQL_ATTR_SSL_CA"); echo "CERTIFICADO: ".($p && is_readable($p) && @openssl_x509_read(file_get_contents($p)) ? "OK":"ERROR").PHP_EOL; $s=@fsockopen(getenv("DB_HOST"),(int)getenv("DB_PORT"),$n,$e,5); echo "CONEXION TCP AIVEN: ".($s ? "OK" : "ERROR ".$n." ".$e).PHP_EOL; if($s)fclose($s);' && exec apache2-foreground

