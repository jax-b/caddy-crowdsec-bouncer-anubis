FROM caddy:builder AS builder

RUN xcaddy build \
    --with github.com/hslatman/caddy-crowdsec-bouncer/http \
    --with github.com/hslatman/caddy-crowdsec-bouncer/appsec \
    --with github.com/hui1601/caddy-anubis \
    --replace 'github.com/TecharoHQ/anubis=github.com/hui1601/anubis@v1.25.0-embed'

FROM caddy:latest

COPY --from=builder /usr/bin/caddy /usr/bin/caddy