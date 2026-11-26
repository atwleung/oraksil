# Oraksil Component Baseline

## Overview

This document records the consolidated source code and the
observed Osaka runtime baseline as of November 27, 2026.

The Osaka deployment successfully demonstrated multiplayer
Thundercade gaming on November 24, 2026.

## Source Code Baseline

| Component | Repository | Branch | Commit |
|---|---|---|---|
| Azumma | https://github.com/atwleung/azumma | master | 08a16910886da50976b346b8db36ce158d195359 |
| Esekki | https://github.com/atwleung/esekki | master | f7ead9164b3ee78aaffee4dc05ead5a3d0f81c41 |
| Orakki | https://github.com/atwleung/orakki | master | d4add81a4d16a14fd66463bd4d73cf13d7e66172 |
| Gipan | https://github.com/atwleung/gipan | master | 4a392b91cacf13058f8eb4e4ac76c22b3615f194 |

These repositories are independently maintained rather than
Git submodules.

## Consolidated Improvements

### Azumma
- Configurable CORS origin.
- Automatic creation timestamps for signaling records.
- Increased coin allowance for arcade demonstrations.

### Esekki
- Prevention of duplicate keyboard event listeners.
- Coin allowance aligned with Azumma.
- Dedicated Osaka deployment Dockerfile.

### Orakki
- Sendonly media transceivers for recvonly WebRTC offers.
- Debian Buster archive repository configuration.

### Gipan
- Existing source baseline retained.
- Osaka currently uses the upstream prebuilt image.

## Deployment Environments

### Yushan (M4 Mac)

- docker-compose.yushan.yml
- start-arcade.sh
- stop-arcade.sh

### Osaka (Linode Compute)

- docker-compose.osaka.yml
- start_arcade.sh
- stop_arcade.sh
- Caddyfile.osaka.example

The actual Caddyfile.osaka and .env.osaka contain private
deployment configuration and must not be committed.

ROM files and persistent service data are managed separately.

## Osaka Runtime Baseline

All observed running images use the amd64 architecture.

| Component | Configured Image | Image Created (UTC) |
|---|---|---|
| Azumma | oraksil/azumma:osaka | 2026-11-22 |
| Esekki | oraksil/esekki:osaka | 2026-11-22 |
| Orakki | oraksil/orakki:osaka | 2026-11-18 |
| Gipan | sangwonl/gipan:latest | 2022-01-04 |
| MySQL | mysql:8.2.0 | 2023-12-18 |
| RabbitMQ | rabbitmq:3.8.5-management | 2020-07-24 |
| Caddy | caddy:2 | 2026-11-05 |
| Coturn | instrumentisto/coturn:latest | 2021-01-14 |

### Observed Image IDs

```text
Azumma:
sha256:e760d0a102b9dde99cd3e32a106145572a141ceb1adaee3a00e41f09761f4ccd

Esekki:
sha256:c1382ba509b137071f6ea01255b119d1e2b68c920da2139e336948c1cb3828e4

Orakki:
sha256:338b386f33aeaf9d2efea48a0170fdd468d838f24f6a6185af47bbc32160c381

Gipan:
sha256:97afdfd96319524a11cd5ac45c0b8ae05ccf4bf666c2ad6961ef595bcdbd1d2c

MySQL:
sha256:212fe73edca5df6ff14826d5eb975c914bfb91f82a2e923f9050568f99525da1

RabbitMQ:
sha256:03be9fdeeb0efaff757ddd7ee75d3711f8d298a018d7cc9bca3fe78f7722d9e6

Caddy:
sha256:4851e54a46b206517c574821bb5cc67f170d2156041e9fbc4c9193b45e84a75b

Coturn:
sha256:6c25f154177c9e9fccc3ba6f28455ad3b0a869f00be0562853a327b5f7b6069a
```

## Reproducibility Limitations

- The source baseline and runtime baseline are recorded separately.
- The exact relationship between running images and Git commits
  has not been independently verified.
- Explicit OCI source revision metadata is unavailable.
- Docker reports repository digests, but their availability
  from remote registries has not been verified.
- Locally built images should be archived before rebuilding.
- Gipan currently uses an upstream prebuilt image with a mutable tag.
- The signaling timestamp correction was applied to the running
  Osaka database. Automatic migration execution remains unverified.
- Node.js 12 and Debian Buster are legacy build dependencies.
- The demonstration coin allowance is currently hardcoded.
- A clean deployment from the consolidated repositories has
  not yet been tested.

## Future Development

- Dynamic game selection.
- Dynamic emulator provisioning.
- Linode Kubernetes Engine (LKE).
- Geographically distributed game sessions.
- GPU-accelerated video encoding using NVIDIA NVENC.
- Immutable container image references.
- Git revision metadata in container builds.
- Modernization of legacy dependencies.
