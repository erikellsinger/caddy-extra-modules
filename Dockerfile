# syntax=docker/dockerfile:1
# Caddy with extra modules, built from the official upstream builder image.
# The version is controlled by the VERSION file at the repo root and is
# bumped automatically by .github/workflows/bump-version.yml.
ARG CADDY_VERSION=2.11.9

FROM caddy:${CADDY_VERSION}-builder AS builder
RUN xcaddy build "${CADDY_VERSION}" \
      --with github.com/caddyserver/replace-response \
      --with github.com/mholt/caddy-ratelimit \
      --output /tmp/caddy-custom

FROM caddy:${CADDY_VERSION}
COPY --from=builder /tmp/caddy-custom /usr/bin/caddy-new
RUN mv /usr/bin/caddy-new /usr/bin/caddy
