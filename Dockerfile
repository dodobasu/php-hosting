FROM php:8.2-fpm

RUN apt-get update && apt-get install -y nginx curl\n    && rm -rf /var/lib/apt/lists/*

COPY php/ /var/www/html/
COPY nginx/default.conf /etc/nginx/conf.d/default.conf

CMD ["/bin/bash", "-c", "service nginx start && php-fpm"]
