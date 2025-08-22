FROM alpine:latest

RUN apk update && apk add --no-cache vim curl busybox-extras bind-tools net-tools && \
    adduser -D -g 'appuser' appuser && \
    rm -rf /var/cache/apk/*

USER appuser

CMD ["/bin/sh","-c","tail -f /dev/null"]
