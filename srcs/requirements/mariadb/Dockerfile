FROM alpine:3.23

LABEL org.opencontainers.image.authors=dbarba-v@student.42madrid.com

RUN apk add --no-cache mariadb mariadb-client gettext

RUN mkdir -p /run/mysqld /var/lib/mysql /var/log/mariadb \
	&& chown -R mysql:mysql /run/mysqld /var/lib/mysql /etc/mysql/mariadb.conf.d/ /var/log/

WORKDIR /mariadb-docker

COPY --link . .

RUN chmod +x /mariadb-docker/tools/setup.sh
RUN chmod +x /mariadb-docker/tools/healthcheck.sh

ENTRYPOINT ["/bin/sh", "/mariadb-docker/tools/setup.sh"]

EXPOSE 3306
