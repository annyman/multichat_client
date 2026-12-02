# multichat_client

Terminal chat client for `multichat_server`. Written in C11 with `ncursesw`, it connects over TCP port `8080`, prompts for a server address and username, then opens a full-screen chat interface.

## Docker

Build the image:

```sh
docker build -t multichat_client:latest .
```

Run the client:

```sh
docker run -it --rm multichat_client:latest
```

The client prompts for the server IP. The default is `127.0.0.1`; the port is fixed at `8080`.

If the server runs on the Docker host, use host networking:

```sh
docker run -it --rm --network host multichat_client:latest
```

## Pull from GHCR

```sh
docker pull ghcr.io/annyman/multichat_client:latest
docker run -it --rm ghcr.io/annyman/multichat_client:latest
```

## Build without Docker

Requires a C11 compiler and the ncurses wide-character development files. `just` is optional.

```sh
just build
./build/multichat_client
```

Without `just`:

```sh
cc -std=c11 -Wall -Wextra -Wpedantic -O2 -Iinclude src/*.c \
    -o multichat_client -lncursesw
./multichat_client
```

## Usage

- `Enter` sends the current message.
- `PgUp` / `PgDn` or the arrow keys scroll history.
- `Backspace` edits the input line.
- `close` or `Ctrl-C` exits.
