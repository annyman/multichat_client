# syntax=docker/dockerfile:1

FROM alpine:3.20 AS builder

RUN apk add --no-cache build-base ncurses-dev

WORKDIR /src

# Copy only what is needed to compile. Never copy the whole context, so .env
# and .git can never end up in an image layer.
COPY include/ ./include/
COPY src/ ./src/

RUN cc -std=c11 -Wall -Wextra -Wpedantic -O2 -Iinclude \
        src/*.c -o /usr/local/bin/multichat_client -lncursesw \
    && strip /usr/local/bin/multichat_client


FROM alpine:3.20 AS runtime

RUN apk add --no-cache ncurses-libs ncurses-terminfo-base

COPY --from=builder /usr/local/bin/multichat_client /usr/local/bin/multichat_client

ENV TERM=xterm-256color

LABEL org.opencontainers.image.source="https://github.com/annyman/multichat_client"

ENTRYPOINT ["/usr/local/bin/multichat_client"]
