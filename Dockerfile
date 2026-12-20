# Use alpine because it is extremely small (~5MB) and includes POSIX /bin/sh,
# avoiding the ~70MB+ overhead of a Debian/Ubuntu base image.
FROM alpine:3.20

WORKDIR /app

COPY hello.sh /app/hello.sh

RUN chmod +x /app/hello.sh

CMD ["/app/hello.sh"]