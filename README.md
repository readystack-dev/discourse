# Discourse: ReadyStack build kit

The offline build kit for the Docker image `readystack/discourse:v2026.10.2-CE-ubuntu24.04-r1`. It holds what the image is built from (upstream source, base images, toolchain, pinned dependencies) and the documents, so the image can be rebuilt with no network access (`docker build --network=none`).

- Release: [v2026.10.2-CE-ubuntu24.04-r1](https://github.com/readystack-dev/discourse/releases/tag/v2026.10.2-CE-ubuntu24.04-r1)
- Image: [`docker.io/readystack/discourse:v2026.10.2-CE-ubuntu24.04-r1`](https://hub.docker.com/r/readystack/discourse/tags), manifest digest `sha256:e17f4e88d9ed192b1e6457f026a56fd1034d20734e82ff64c3e964eca280a4ed`
- Product page: https://readystack.dev/products/discourse
- Defects: this repository's Issues (defects recorded from 25 November 2026 on) and https://readystack.dev/defects.html?product=discourse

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
