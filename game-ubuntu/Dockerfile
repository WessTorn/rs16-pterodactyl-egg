FROM ubuntu:26.04

LABEL org.opencontainers.image.title="ReStrike for Pterodactyl" \
      org.opencontainers.image.description="Ubuntu 26.04 runtime for the ReStrike dedicated server on Linux amd64" \
      org.opencontainers.image.source="https://github.com/WessTorn/rs16-pterodactyl-egg"

# The upstream Linux x86_64 cs-server requires GLIBC_2.43 in libm.
RUN test "$(dpkg --print-architecture)" = amd64 \
    && apt-get update \
    && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
        bash ca-certificates libstdc++6 tini \
    && rm -rf /var/lib/apt/lists/* \
    && useradd --create-home --home-dir /home/container --shell /bin/bash container

ENV HOME=/home/container
WORKDIR /home/container
COPY --chmod=755 entrypoint.sh /entrypoint.sh
USER container

ENTRYPOINT ["/usr/bin/tini", "--", "/entrypoint.sh"]
