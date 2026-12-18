# Jedi Outcast SaberMod server: SaberMod (GPL, built from source) on top of danpowell88/jk2mv-server (JK2MV).
# No game data is included.
ARG SABERMOD_REF=3.0-rcE

FROM debian:trixie-slim AS build
ARG SABERMOD_REF
RUN apt-get update && \
    apt-get install -y --no-install-recommends ca-certificates git make gcc libc6-dev zip unzip bison && \
    rm -rf /var/lib/apt/lists/*
RUN git clone --branch "${SABERMOD_REF}" https://github.com/aufau/SaberMod.git /src
WORKDIR /src
# The packaging rules use pushd/popd, so run make with bash.
RUN make SHELL=/bin/bash serverside && \
    mkdir -p /out && cd /out && \
    unzip -q /src/base/SaberMod-*.zip -d /out && ls -la /out/SaberMod

FROM ghcr.io/danpowell88/jk2mv-server:latest
LABEL org.opencontainers.image.title="Jedi Outcast SaberMod server (JK2MV + SaberMod)" \
      org.opencontainers.image.source="https://github.com/danpowell88/sabermod-server"
USER root
COPY --from=build /out/SaberMod /opt/sabermod
COPY sabermod-entrypoint.sh server.cfg /opt/sabermod-docker/
RUN chmod 755 /opt/sabermod-docker/sabermod-entrypoint.sh
ENV MODE="Saber Only/Duel" \
    GAMETYPE=3 \
    START_MAP=duel_temple \
    HOSTNAME="SaberMod Duel"
USER jk2
ENTRYPOINT ["/opt/sabermod-docker/sabermod-entrypoint.sh"]
