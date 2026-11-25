# Discourse: ReadyStack build kit

The offline build kit for the Docker image `readystack/discourse:v2026.10.2-CE-ubuntu24.04-r1`. It holds what the image is built from (upstream source, base images, toolchain, pinned dependencies) and the documents, so the image can be rebuilt with no network access (`docker build --network=none`).

- Release: [v2026.10.2-CE-ubuntu24.04-r1](https://github.com/readystack-dev/discourse/releases/tag/v2026.10.2-CE-ubuntu24.04-r1)
- Image: [`docker.io/readystack/discourse:v2026.10.2-CE-ubuntu24.04-r1`](https://hub.docker.com/r/readystack/discourse/tags), manifest digest `sha256:e17f4e88d9ed192b1e6457f026a56fd1034d20734e82ff64c3e964eca280a4ed`
- Product page: https://readystack.dev/products/discourse
- Source and build recipe: https://readystack.dev/products/discourse/recipe
- Build trail: https://readystack.dev/products/discourse/trail/v2026.10.2-CE-ubuntu24.04-r1
- Defects: this repository's Issues (defects recorded from 25 November 2026 on) and https://readystack.dev/defects.html?product=discourse

## The image

Requires PostgreSQL 13 or newer WITH the pgvector extension 0.8.0 or newer, and Redis 7: the core Discourse AI plugin's migrations create the vector extension, so a PostgreSQL without pgvector fails the first start. One container runs Discourse's own web server (Pitchfork) as a non-root user on port 3000; its master process also starts and supervises one Sidekiq background worker (UNICORN_SIDEKIQS=1). PostgreSQL and Redis are external and provided by you. No nginx: put your own TLS reverse proxy in front.

## Who uses Discourse and why

Organisations, open-source projects and online communities that want a discussion forum under their own control.

Discourse is a community discussion platform. Members start topics and reply in threads, talk in built-in chat, and the site can be customised with themes and plugins.

A typical use: A software project moves user questions out of private email into a public Discourse forum. Questions and answers stay visible as topics, so the next person with the same problem finds the earlier answer, and maintainers use chat for quick conversations.

From the upstream project's own description: https://github.com/discourse/discourse.

## This release

- Docker Scout policy grade at release: **A** (94%), graded 2026-11-22 with `docker scout policy` (CLI 1.26.0, docker-default configuration).
  - Docker Scout counts 163 packages with copyleft licences (AGPL, CDDL, GPL, LGPL, MPL), 153 of them operating-system packages (it counts only packages whose licence it can read; the SBOM lists every component). AGPL: fonts-urw-base35.
- Signed with ReadyStack's release key (fingerprint `04daa92344a52dbc`): https://readystack.dev/keys/cosign.pub.
- Runs as a non-root user (`discourse`).
- Attestations on the image: an SPDX SBOM and SLSA provenance v1.
- Rebuilt from this kit with network egress blocked on 2026-11-22; the rebuilt image digest is the published one.
- Base: Ubuntu 24.04.

The current grade, measured again every day, is on https://readystack.dev/products/discourse.

Discourse is distributed under its upstream licence (GPL-2.0-or-later); the kit contains upstream's source under that licence, and each vendored component under its own.

## Download

From the [v2026.10.2-CE-ubuntu24.04-r1 release](https://github.com/readystack-dev/discourse/releases/tag/v2026.10.2-CE-ubuntu24.04-r1): `ReadyStack-discourse-v2026.10.2-CE-ubuntu24.04-r1.tar.gz` (778.9 MB), SHA-256 `53cdc186d5914934f026f86e1b1f00b81874ca3841b0c3fe2f5909bad96951ed`.

```sh
sha256sum --check --ignore-missing SHA256SUMS
```

## Verify and rebuild

The rebuild statement is signed with the ReadyStack release key. Check the signature before you rely on it:

```sh
cosign verify-blob --key https://readystack.dev/keys/cosign.pub \
  --bundle ReadyStack-discourse-v2026.10.2-CE-ubuntu24.04-r1.rebuild.json.sigstore ReadyStack-discourse-v2026.10.2-CE-ubuntu24.04-r1.rebuild.json
```

Unpack with `-p` so file modes are kept, then follow the kit's own README.md and docs/REBUILD.md:

```sh
tar -xpzf ReadyStack-discourse-v2026.10.2-CE-ubuntu24.04-r1.tar.gz
cd v2026.10.2-CE-ubuntu24.04-r1
less README.md docs/REBUILD.md
```

The build trail (`ReadyStack-discourse-v2026.10.2-CE-ubuntu24.04-r1.trail.json`, signed the same way, and its Markdown copy) records how this release was built and checked.

## This repository

`recipe/` holds the kit's recipe files (Dockerfiles, build scripts, pins) as published at https://readystack.dev/products/discourse/recipe. The complete kit is the release download. Each release is a tag here.

— ReadyStack · https://readystack.dev
