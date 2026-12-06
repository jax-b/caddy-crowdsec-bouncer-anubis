ARG CADDY_VERSION=latest

FROM caddy:${CADDY_VERSION}-builder AS builder

ARG BOUNCER_VERSION=latest
ARG ANUBIS_VERSION=latest

RUN xcaddy build \
    --with github.com/hslatman/caddy-crowdsec-bouncer/http@${BOUNCER_VERSION} \
    --with github.com/hslatman/caddy-crowdsec-bouncer/appsec@${BOUNCER_VERSION} \
    --with github.com/hui1601/caddy-anubis@${ANUBIS_VERSION} \
    --replace 'github.com/TecharoHQ/anubis=github.com/hui1601/anubis@v1.25.0-embed'

FROM caddy:${CADDY_VERSION}

COPY --from=builder /usr/bin/caddy /usr/bin/caddy