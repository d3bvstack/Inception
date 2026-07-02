FROM alpine:3.23
ARG WP_WEBROOT

LABEL org.opencontainers.image.authors=dbarba-v@student.42madrid.com

RUN apk add --no-cache \
		ca-certificates \
		curl \
		gnupg \
		lsb-release \
		php83-fpm \
		php83 \
		php83-curl \
		php83-xml \
		php83-dom \
		php83-simplexml \
		php83-intl \
		php83-mysqli \
		php83-pdo_mysql \
		php83-mbstring \
		php83-zip \
		php83-pecl-imagick \
		ghostscript \
		imagemagick \
		openssl \
		gettext-envsubst \
		netcat-openbsd

RUN mkdir -p /var/www ${WP_WEBROOT} \
	&& chown -R www-data:www-data /var/www ${WP_WEBROOT}

WORKDIR /wordpress-php-docker

COPY --link . .

RUN chmod +x /wordpress-php-docker/tools/setup.sh

ENTRYPOINT ["/bin/bash", "/wordpress-php-docker/tools/setup.sh"]

EXPOSE 9000