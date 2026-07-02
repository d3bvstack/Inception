FROM alpine:3.23
LABEL org.opencontainers.image.authors=dbarba-v@student.42madrid.com

RUN apk add --no-cache nginx openssl.

WORKDIR /nginx-docker

COPY --link . .

RUN chown -R www-data:www-data /var/lib/nginx /var/log/nginx
RUN chmod +x /nginx-docker/tools/setup.sh

ENTRYPOINT ["/bin/bash", "/nginx-docker/tools/setup.sh"]

EXPOSE 443