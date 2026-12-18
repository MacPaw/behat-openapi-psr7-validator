FROM us-docker.pkg.dev/macpaw-devops/nix/base/php:8.5.14-r0

RUN apk add --no-cache git linux-headers $PHPIZE_DEPS \
    && pecl install pcov \
    && docker-php-ext-enable pcov

COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

WORKDIR /app
