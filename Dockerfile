ARG CADDY_VERSION=2.11.9

FROM caddy:${CADDY_VERSION}-builder AS builder
ENV XCADDY_SETCAP=0
RUN xcaddy build "${CADDY_VERSION}" \
      --with github.com/caddyserver/replace-response \
      --with github.com/mholt/caddy-ratelimit \
      --output /usr/bin/caddy \
 && [ -z "$(getcap /usr/bin/caddy)" ]

FROM caddy:${CADDY_VERSION}
COPY --from=builder /usr/bin/caddy /usr/bin/caddy
