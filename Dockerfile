FROM caddy:2.11.9-builder-alpine AS builder

# Keep the upstream module path while using the DNSPod DNS-01 fix.
RUN xcaddy build v2.11.9 \
  --with github.com/caddy-dns/dnspod=github.com/kairyou/caddy-dns-dnspod@a83de5bbd749c80694a6d3857413473a411bccfa \
  --with github.com/caddy-dns/alidns@v1.0.29 \
  --with github.com/caddy-dns/gandi@v1.2.1 \
  --with github.com/caddy-dns/cloudflare@v0.2.4

# install caddy
FROM caddy:2.11.9-alpine

RUN apk add --no-cache \
  tzdata \
  curl

COPY --from=builder /usr/bin/caddy /usr/bin/caddy

# validate install
# RUN caddy list-modules
RUN caddy version
RUN caddy environ

# EXPOSE 80 443 2019
WORKDIR /srv

RUN echo "" > /srv/index.html

# ENTRYPOINT ["caddy"]
# CMD ["run", "--config", "/etc/caddy/Caddyfile", "--adapter", "caddyfile"]
