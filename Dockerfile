FROM php:8.3-apache

RUN a2dismod mpm_event && a2enmod mpm_prefork

COPY my-app/ /var/www/html/
COPY docker-entrypoint.sh /docker-entrypoint.sh
RUN chmod +x /docker-entrypoint.sh

EXPOSE 80
CMD ["/docker-entrypoint.sh"]
