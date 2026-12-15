# caddy-extra-modules

Automatically built Caddy image with extra modules compiled in, on top of the
official upstream image. Built by CI from the official `caddy:<version>-builder`
image, so the only delta from upstream is the module list.

## Modules

- [caddyserver/replace-response](https://github.com/caddyserver/replace-response) — enables the `replace` directive
- [mholt/caddy-ratelimit](https://github.com/mholt/caddy-ratelimit) — enables the `rate_limit` directive

## Usage

```yaml
services:
  caddy:
    image: ghcr.io/erikellsinger/caddy-extra-modules:2.11
