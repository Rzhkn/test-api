FROM php:8.1-cli

RUN apt-get update && apt-get install -y \
	git \
	unzip \
	libzip-dev \
	libpq-dev \
	&& docker-php-ext-install zip pdo pdo_mysql

COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

WORKDIR /var/www
