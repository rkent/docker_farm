# Hermes agent extended with the himalaya CLI email client
FROM nousresearch/hermes-agent:stable

ARG HIMALAYA_VERSION=v1.2.0

RUN apt-get update \
    && apt-get install -y --no-install-recommends nano \
    && rm -rf /var/lib/apt/lists/*

# Install the static himalaya binary from the official GitHub release.
# Config is read from $HOME/.config/himalaya/config.toml (or set HIMALAYA_CONFIG).
RUN set -eux; \
    arch="$(uname -m)"; \
    curl -fsSL -o /tmp/himalaya.tgz \
      "https://github.com/pimalaya/himalaya/releases/download/${HIMALAYA_VERSION}/himalaya.${arch}-linux.tgz"; \
    tar -xzf /tmp/himalaya.tgz -C /usr/local/bin himalaya; \
    chmod 755 /usr/local/bin/himalaya; \
    rm /tmp/himalaya.tgz; \
    himalaya --version
