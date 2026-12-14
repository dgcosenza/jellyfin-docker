# syntax=docker/dockerfile:1.7

ARG DEBIAN_BASE=debian:trixie-slim@sha256:8aa5a7bf5a1955bddbe7d74fcdd0b91ab30e74362a8b73af672b0481b35b44a0
ARG JELLYFIN_VERSION=12.4
# Official Jellyfin Team signing key fingerprint
ARG JELLYFIN_GPG_FPR=4918AABC486CA052358D778D49023CD01DE21A7B

ARG IMAGE_CREATED=""
ARG IMAGE_REVISION=""
ARG IMAGE_SOURCE="https://github.com/dgcosenza/jellyfin-docker"

# ---- Stage 1: install GPG-verified official Jellyfin on Debian 13 ----------
FROM ${DEBIAN_BASE} AS os-base

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG JELLYFIN_VERSION
ARG JELLYFIN_GPG_FPR
ARG DEBIAN_FRONTEND=noninteractive

RUN set -eux; \
    apt-get update; \
    apt-get -y --no-install-recommends upgrade; \
    apt-get install -y --no-install-recommends \
        ca-certificates \
        curl \
        fonts-noto-core \
        gpgv \
        libfontconfig1 \
        libfreetype6 \
        mesa-va-drivers \
        tini \
        tzdata; \
    savedAptMark="$(apt-mark showmanual)"; \
    apt-get install -y --no-install-recommends gpg; \
    install -d -m 0755 /etc/apt/keyrings; \
    KEY_TMP="$(mktemp)"; \
    curl -fsSL "https://repo.jellyfin.org/jellyfin_team.gpg.key" -o "${KEY_TMP}"; \
    FPR="$(gpg --show-keys --with-colons "${KEY_TMP}" | awk -F: '/^fpr:/ { print $10; exit }')"; \
    if [ "${FPR}" != "${JELLYFIN_GPG_FPR}" ]; then \
        echo "ERROR: Jellyfin GPG fingerprint mismatch: got ${FPR}, expected ${JELLYFIN_GPG_FPR}" >&2; \
        exit 1; \
    fi; \
    gpg --batch --dearmor -o /etc/apt/keyrings/jellyfin.gpg "${KEY_TMP}"; \
    chmod 0644 /etc/apt/keyrings/jellyfin.gpg; \
    rm -f "${KEY_TMP}"; \
    ARCH="$(dpkg --print-architecture)"; \
    printf 'Types: deb\nURIs: https://repo.jellyfin.org/debian\nSuites: trixie\nComponents: main\nArchitectures: %s\nSigned-By: /etc/apt/keyrings/jellyfin.gpg\n' "${ARCH}" \
        > /etc/apt/sources.list.d/jellyfin.sources; \
    apt-get update; \
    apt-get install -y --no-install-recommends "jellyfin=${JELLYFIN_VERSION}+deb13"; \
    apt-mark auto '.*' >/dev/null; \
    printf '%s\n' "${savedAptMark}" | xargs -r apt-mark manual >/dev/null; \
    apt-mark manual jellyfin jellyfin-server jellyfin-web >/dev/null; \
    apt-get purge -y --auto-remove -o APT::AutoRemove::RecommendsImportant=false gpg; \
    apt-get clean; \
    rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/* /var/lib/jellyfin /var/cache/jellyfin /var/log/jellyfin; \
    if id -u jellyfin >/dev/null 2>&1; then userdel jellyfin || true; fi; \
    if getent group jellyfin >/dev/null 2>&1; then groupdel jellyfin || true; fi; \
    groupadd --gid 1000 jellyfin; \
    useradd --uid 1000 --gid 1000 --home-dir /config --no-create-home --shell /usr/sbin/nologin jellyfin; \
    install -d -o jellyfin -g jellyfin -m 0750 /config /cache /media; \
    VER="$(/usr/bin/jellyfin --version 2>&1 || true)"; \
    echo "${VER}" | grep -q "Jellyfin"; \
    test -x /usr/lib/jellyfin-ffmpeg/ffmpeg; \
    /usr/lib/jellyfin-ffmpeg/ffmpeg -version >/dev/null

# ---- Stage 2: flattened runtime image (zero Dive waste) --------------------
FROM scratch

ARG JELLYFIN_VERSION
ARG IMAGE_CREATED
ARG IMAGE_REVISION
ARG IMAGE_SOURCE

# hadolint ignore=DL3067
COPY --from=os-base / /

ENV PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin \
    TZ=Etc/UTC \
    HOME=/config \
    DOTNET_SYSTEM_GLOBALIZATION_INVARIANT=0 \
    JELLYFIN_DATA_DIR=/config \
    JELLYFIN_CACHE_DIR=/cache \
    JELLYFIN_CONFIG_DIR=/config/config \
    JELLYFIN_LOG_DIR=/config/log \
    JELLYFIN_WEB_DIR=/usr/share/jellyfin/web \
    JELLYFIN_FFMPEG=/usr/lib/jellyfin-ffmpeg/ffmpeg

WORKDIR /config
VOLUME ["/config", "/cache", "/media"]
EXPOSE 8096/tcp

USER jellyfin

HEALTHCHECK --interval=30s --timeout=10s --start-period=45s --retries=3 \
    CMD ["sh", "-c", "curl -fsS http://127.0.0.1:8096/health | grep -qx Healthy"]

ENTRYPOINT ["/usr/bin/tini", "--", "/usr/bin/jellyfin"]
CMD ["--datadir", "/config", "--cachedir", "/cache", "--webdir", "/usr/share/jellyfin/web", "--ffmpeg", "/usr/lib/jellyfin-ffmpeg/ffmpeg"]

LABEL org.opencontainers.image.title="Jellyfin Media Server (Debian 13)" \
      org.opencontainers.image.description="Hardened, rootless multi-arch Jellyfin Media Server from the official GPG-verified Debian 13 (trixie) repository with jellyfin-ffmpeg8 and VAAPI support, maintained by Daniel G. Cosenza from FNX Labs." \
      org.opencontainers.image.url="https://hub.docker.com/r/dgcosenza/jellyfin" \
      org.opencontainers.image.source="${IMAGE_SOURCE}" \
      org.opencontainers.image.documentation="${IMAGE_SOURCE}#readme" \
      org.opencontainers.image.version="${JELLYFIN_VERSION}" \
      org.opencontainers.image.revision="${IMAGE_REVISION}" \
      org.opencontainers.image.created="${IMAGE_CREATED}" \
      org.opencontainers.image.licenses="GPL-2.0-only AND MIT" \
      org.opencontainers.image.vendor="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.authors="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.base.name="debian:trixie-slim" \
      io.github.dgcosenza.jellyfin.upstream_version="${JELLYFIN_VERSION}"
