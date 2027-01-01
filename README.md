# Jellyfin for Debian 13 (trixie-slim)

[![Daily CI](https://github.com/dgcosenza/jellyfin-docker/actions/workflows/daily.yml/badge.svg)](https://github.com/dgcosenza/jellyfin-docker/actions/workflows/daily.yml)
[![OpenSSF Scorecard Workflow](https://github.com/dgcosenza/jellyfin-docker/actions/workflows/scorecard.yml/badge.svg)](https://github.com/dgcosenza/jellyfin-docker/actions/workflows/scorecard.yml)
[![Gitleaks Secret Scan](https://github.com/dgcosenza/jellyfin-docker/actions/workflows/gitleaks.yml/badge.svg)](https://github.com/dgcosenza/jellyfin-docker/actions/workflows/gitleaks.yml)
[![Public Content Check](https://github.com/dgcosenza/jellyfin-docker/actions/workflows/public-check.yml/badge.svg)](https://github.com/dgcosenza/jellyfin-docker/actions/workflows/public-check.yml)
[![Static Security](https://github.com/dgcosenza/jellyfin-docker/actions/workflows/static-security.yml/badge.svg)](https://github.com/dgcosenza/jellyfin-docker/actions/workflows/static-security.yml)
[![OpenSSF Scorecard](https://api.scorecard.dev/projects/github.com/dgcosenza/jellyfin-docker/badge)](https://scorecard.dev/viewer/?uri=github.com/dgcosenza/jellyfin-docker)
[![OpenSSF Best Practices](https://www.bestpractices.dev/projects/18145/badge)](https://www.bestpractices.dev/projects/18145)

[![Trivy + Grype CVEs](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fjellyfin%2Fcves.json&logo=trivy&logoColor=white)](https://github.com/dgcosenza/jellyfin-docker/security/code-scanning)
[![Supply Chain: Cosign + SLSA L3 + SBOM](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fjellyfin%2Fsupply-chain.json)](https://github.com/dgcosenza/jellyfin-docker/attestations)
[![Rootless Runtime](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fjellyfin%2Frootless.json&logo=linux&logoColor=white)](https://github.com/dgcosenza/jellyfin-docker/blob/main/Dockerfile)
[![SBOM: SPDX + CycloneDX](https://img.shields.io/badge/SBOM-SPDX%20%2B%20CycloneDX-0A7BBB?logo=spdx&logoColor=white)](https://github.com/dgcosenza/jellyfin-docker/releases/latest)
[![Base OS](https://img.shields.io/badge/base-Debian%2013%20(trixie--slim)-A81D33?logo=debian&logoColor=white)](https://github.com/dgcosenza/jellyfin-docker/blob/main/Dockerfile)
[![Architectures](https://img.shields.io/badge/arch-amd64%20%7C%20arm64-007ec6?logo=linux&logoColor=white)](https://github.com/dgcosenza/jellyfin-docker#supported-architectures)
[![Healthcheck: CI Verified](https://img.shields.io/badge/healthcheck-CI%20verified-brightgreen?logo=docker&logoColor=white)](https://github.com/dgcosenza/jellyfin-docker#healthcheck)
[![Renovate Enabled](https://img.shields.io/badge/renovate-enabled-1A1F6C?logo=renovate&logoColor=white)](https://github.com/dgcosenza/jellyfin-docker/blob/main/renovate.json)
[![Dependabot Enabled](https://img.shields.io/badge/dependabot-enabled-025E8C?logo=dependabot&logoColor=white)](https://github.com/dgcosenza/jellyfin-docker/blob/main/.github/dependabot.yml)
[![Daily Rebuilds](https://img.shields.io/badge/rebuilds-daily-2088FF?logo=githubactions&logoColor=white)](https://github.com/dgcosenza/jellyfin-docker/actions/workflows/daily.yml)

[![Latest Release](https://img.shields.io/github/v/release/dgcosenza/jellyfin-docker?label=version&logo=github)](https://github.com/dgcosenza/jellyfin-docker/releases/latest)
[![Release Date](https://img.shields.io/github/release-date/dgcosenza/jellyfin-docker?label=released&logo=github)](https://github.com/dgcosenza/jellyfin-docker/releases/latest)
[![Last Commit](https://img.shields.io/github/last-commit/dgcosenza/jellyfin-docker?logo=github)](https://github.com/dgcosenza/jellyfin-docker/commits/main)
[![Docker Pulls](https://img.shields.io/docker/pulls/dgcosenza/jellyfin?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/jellyfin)
[![Docker Image Size](https://img.shields.io/docker/image-size/dgcosenza/jellyfin/latest?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/jellyfin)
[![Registries: Docker Hub + GHCR + GitLab](https://img.shields.io/badge/registries-Docker%20Hub%20%2B%20GHCR%20%2B%20GitLab-2496ED?logo=docker&logoColor=white)](https://github.com/dgcosenza/jellyfin-docker/pkgs/container/jellyfin)
[![Packaging License: MIT](https://img.shields.io/badge/packaging-MIT-blue?logo=opensourceinitiative&logoColor=white)](https://github.com/dgcosenza/jellyfin-docker/blob/main/LICENSE)
[![Upstream License](https://img.shields.io/badge/upstream-GPL--2.0--only-green?logo=opensourceinitiative&logoColor=white)](https://github.com/jellyfin/jellyfin/blob/master/LICENSE)
[![GitHub Issues](https://img.shields.io/github/issues/dgcosenza/jellyfin-docker?logo=github)](https://github.com/dgcosenza/jellyfin-docker/issues)
[![FNX Labs Catalog](https://img.shields.io/badge/catalog-FNX%20Labs-0b1020?logo=githubpages&logoColor=white)](https://dgcosenza.github.io/)
[![Retention Policy](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fcatalog%2Fretention.json)](https://dgcosenza.github.io/#retention-policy)

> **What it is for (Media & Smart Home):** 100% free, open-source media server that organizes and streams your movies, TV shows, music, and live TV to browsers, TVs, and mobile apps with VAAPI hardware transcoding.

A hardened, multi-arch, rootless **Debian 13 (`trixie-slim`)** container image of [Jellyfin](https://jellyfin.org/) - 100% open-source media server installed from the official GPG-verified Jellyfin Debian 13 repository with `jellyfin-ffmpeg8` and VAAPI drivers. Maintained by **Daniel G. Cosenza from FNX Labs**.

- **Docker Hub:** [`dgcosenza/jellyfin`](https://hub.docker.com/r/dgcosenza/jellyfin)
- **GitHub Container Registry (GHCR):** [`ghcr.io/dgcosenza/jellyfin`](https://github.com/dgcosenza/jellyfin-docker/pkgs/container/jellyfin) (identical signed multi-arch digest)
- **GitLab Container Registry:** [`registry.gitlab.com/dgcosenza/containers/jellyfin`](https://gitlab.com/dgcosenza/containers/container_registry) (identical signed digest)
- **Source Repository:** [`dgcosenza/jellyfin-docker`](https://github.com/dgcosenza/jellyfin-docker)
- **Upstream Application:** [`jellyfin/jellyfin`](https://jellyfin.org/) (`GPL-2.0-only`)

---

## Overview

`dgcosenza/jellyfin` packages official GPG-verified Jellyfin Debian 13 packages natively for `linux/amd64` and `linux/arm64`:

- **Rootless & read-only rootfs ready:** Runs as `USER jellyfin` (`1000:1000`) under `tini`, verified with `--read-only --cap-drop ALL --security-opt no-new-privileges:true`.
- **Hardware transcoding ready:** Includes `jellyfin-ffmpeg8` and `mesa-va-drivers`; pass `--device /dev/dri:/dev/dri` plus your host `render` group ID when using GPU acceleration.
- **Hardened supply chain:** Zero fixable CVEs (Trivy + Grype on SPDX SBOM), Dive `>= 95%`, Cosign OIDC signatures, SPDX + CycloneDX SBOMs, and SLSA Build L3 provenance.

---

## Current Versions

<!-- versions:start -->
| Component | Resolved Version |
| --- | --- |
| Jellyfin | `12.4` |
| Base OS | `Debian 13.8 (trixie-slim)` |
| Architectures | `linux/amd64, linux/arm64` |
| Compressed size (per arch) | `amd64: 343.4 MB, arm64: 304.5 MB` |
| Last verified build (UTC) | `2027-01-01` |
| Published multi-arch digest | `dgcosenza/jellyfin@sha256:6c36c3887cf8df295af6af0b849cc58f735277713821a7523f1740db0b6be9a1` |
| GHCR mirror | `ghcr.io/dgcosenza/jellyfin@sha256:6c36c3887cf8df295af6af0b849cc58f735277713821a7523f1740db0b6be9a1` |
| GitLab mirror | `registry.gitlab.com/dgcosenza/containers/jellyfin@sha256:6c36c3887cf8df295af6af0b849cc58f735277713821a7523f1740db0b6be9a1` |
| Supply chain | Cosign OIDC signed + SPDX & CycloneDX SBOM attestations + SLSA Build L3 provenance |
| Security gate (Trivy + Grype on SBOM) | **0 fixable findings of any severity** (36 upstream-unfixed) |

Currently tracked upstream-unfixed findings (no fix released): `CVE-2025-69720`, `CVE-2026-113351`, `CVE-2026-115506`, `CVE-2026-117610`, `CVE-2026-118370`, `CVE-2026-119373`, `CVE-2026-119374`, `CVE-2026-119379`, `CVE-2026-119586`, `CVE-2026-12064` (+26 more in CI artifacts).
<!-- versions:end -->

---

## Supported Tags & Tag Policy

Identical OCI digests are published to **Docker Hub** (`dgcosenza/jellyfin`), **GHCR** (`ghcr.io/dgcosenza/jellyfin`), and **GitLab Container Registry** (`registry.gitlab.com/dgcosenza/containers/jellyfin`), accompanied by an automated signed [GitHub Release](https://github.com/dgcosenza/jellyfin-docker/releases):

| Tag | Policy | Description |
| --- | --- | --- |
| `<version>-<YYYYMMDD>` (e.g. `12.4-20261214`) | **Immutable** | Date-stamped daily rebuild. |
| `sha-<short>` | **Immutable** | Packaging Git commit tag. |
| `<version>` (e.g. `12.4`) | Moving | Latest Debian 13 rebuild of that Jellyfin release. |
| `12` | Moving | Latest verified Jellyfin 12.x build. |
| `latest` | Moving | Latest verified Jellyfin build. |

**Retention policy:** Floating/series tags (`latest`, version series) and GitHub Releases are kept indefinitely; current + 2 prior upstream versions are protected; daily `*-YYYYMMDD` snapshots are retained for **30 days** (min 14) and `sha-*` tags for **14 days** (min 7), pruned weekly on Sundays - see the [FNX Labs Retention & Cleanup Policy](https://dgcosenza.github.io/#retention-policy).

**Production pinning:** Pin by immutable digest:

```yaml
image: dgcosenza/jellyfin:12.4@sha256:<digest>
# or via GitHub Container Registry (identical digest):
image: ghcr.io/dgcosenza/jellyfin:12.4@sha256:<digest>
# or via GitLab Container Registry (identical digest):
image: registry.gitlab.com/dgcosenza/containers/jellyfin:12.4@sha256:<digest>
```

---

## Supported Architectures

| Architecture | Status | Verification |
| --- | --- | --- |
| `linux/amd64` | **Published & natively tested** | Smoke-tested (`/health` + `/System/Info/Public` under `--read-only --cap-drop ALL`), Dive-gated, and scanned on x86_64 runners. |
| `linux/arm64` | **Published & natively tested** | Smoke-tested (`/health` + `/System/Info/Public` under `--read-only --cap-drop ALL`), Dive-gated, and scanned on ARM64 runners. |

---

## Quick Start

```bash
docker run -d --name jellyfin \
  --restart unless-stopped \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /tmp:noexec,nosuid,size=64m \
  -v jellyfin_config:/config \
  -v jellyfin_cache:/cache \
  -v /path/to/media:/media:ro \
  -p 8096:8096 \
  dgcosenza/jellyfin:latest
```

### Hardened Docker Compose

See [`docker-compose.example.yml`](https://github.com/dgcosenza/jellyfin-docker/blob/main/docker-compose.example.yml) for a hardened compose configuration.

---

## Configuration

### Ports & Volumes

| Resource | Details | Purpose |
| --- | --- | --- |
| `8096/tcp` | HTTP Web UI & API | Jellyfin server (`/health`, `/System/Info/Public`) |
| `/config` | Owner `jellyfin:jellyfin` (`1000:1000`) | Server configuration, metadata, and SQLite database |
| `/cache` | Owner `jellyfin:jellyfin` (`1000:1000`) | Transcoding & image cache |
| `/media` | Mount `:ro` recommended | Media libraries |

---

## Healthcheck

```dockerfile
HEALTHCHECK --interval=30s --timeout=10s --start-period=45s --retries=3 \
    CMD ["sh", "-c", "curl -fsS http://127.0.0.1:8096/health | grep -qx Healthy"]
```

---

## Supply-Chain Verification

Every published digest across Docker Hub, GHCR, and GitLab Container Registry is keyless-signed with **Sigstore Cosign** (GitHub OIDC), attested with **SPDX** and **CycloneDX** SBOMs, and backed by **SLSA Build L3** provenance (`actions/attest-build-provenance`).

```bash
cosign verify \
  --certificate-identity-regexp="^https://github\.com/dgcosenza/jellyfin-docker/\.github/workflows/daily\.yml@refs/heads/main$" \
  --certificate-oidc-issuer="https://token.actions.githubusercontent.com" \
  ghcr.io/dgcosenza/jellyfin:latest

gh attestation verify oci://ghcr.io/dgcosenza/jellyfin:latest --owner dgcosenza
```

---

## Security

- **Preflight gates:** Every push and PR runs **Hadolint** (warning+), **ShellCheck**, **Zizmor**, **Gitleaks**, and **public-content/attribution/license** checks.
- **Zero fixable CVEs:** Every architecture must pass **Trivy** (`--ignore-unfixed`, all severities) and **Grype** on the Syft SPDX SBOM (`--only-fixed --fail-on negligible`) with **0 fixable findings**, plus a strict **Dive** efficiency gate (`>= 95%`, `<= 5%` wasted).
- **Cryptographic parity:** Pushed GHCR manifest `rootfs.diff_ids` are verified against the exact locally scanned image before signing and tag promotion.
- See [`SECURITY.md`](https://github.com/dgcosenza/jellyfin-docker/blob/main/SECURITY.md) for vulnerability reporting.

---

## Build Locally

```bash
git clone https://github.com/dgcosenza/jellyfin-docker.git
cd jellyfin-docker

docker buildx build \
  --platform linux/amd64 \
  --load \
  --build-arg IMAGE_CREATED="$(date -u +%Y-%m-%dT%H:%M:%SZ)" \
  --build-arg IMAGE_REVISION="$(git rev-parse HEAD)" \
  -t dgcosenza/jellyfin:local \
  .

./tests/smoke.sh dgcosenza/jellyfin:local
```

---

## License

- **Packaging, Dockerfile, scripts, and CI workflows:** [MIT License](https://github.com/dgcosenza/jellyfin-docker/blob/main/LICENSE) - copyright **Daniel G. Cosenza from FNX Labs**.
- **Upstream application (Jellyfin):** `GPL-2.0-only` - see [`THIRD-PARTY-NOTICES.md`](https://github.com/dgcosenza/jellyfin-docker/blob/main/THIRD-PARTY-NOTICES.md) and [upstream license](https://github.com/jellyfin/jellyfin/blob/master/LICENSE).
