# Provenance — Discourse (`v2026.10.2-CE-ubuntu24.04-r1`)

Every item below is copied from a record in this archive; the record is named in brackets.

## Source

- Upstream repository: https://github.com/discourse/discourse
- Revision built: `v2026.10.2` (commit `fb51a71e2e1422fd0cf7e59c5cbbaf60f719e1f9`)
- Source tree: `d32209c9318c7aa96acaff549d471442b2170c2d2a93e054bbb8007d5dfe5780` over 27284 files [`docs/provenance/SOURCE_TREE_HASH.json`]
- Community Edition only: enterprise code is removed or refused before the build (CE audit at acquire).

## Build

- Method: `source-rebuild-ruby`; base image `ubuntu:24.04`
- Compiled with `--network=none` from vendored source, dependencies and base images; BuildKit pinned to `moby/buildkit:v0.31.2` (shipped in `toolchain/`).
- SOURCE_DATE_EPOCH: `1795311367` [`SOURCE_DATE_EPOCH.txt`]
- Frozen inputs: [`docs/provenance/FREEZE_MANIFEST.json`], build recipe: [`docs/provenance/BUILD_RECIPE.json`].

## Output

- Published image: `readystack/discourse:v2026.10.2-CE-ubuntu24.04-r1` — index digest `sha256:1ed5a3eec8a54b2cc02b00e0d5775e2da5eb65d4778b68be93a3c88cee2006e6` [`docs/provenance/LOCKED_DIGEST.txt`]
- linux/amd64 image digest `sha256:e17f4e88d9ed192b1e6457f026a56fd1034d20734e82ff64c3e964eca280a4ed` — reproduced from this archive before publishing [`docs/provenance/REPRO_VERIFICATION.json`].

## Attestations and signature

- SBOM + SLSA provenance attached to the image: attached: an SPDX SBOM and SLSA v1 provenance [`docs/provenance/SCOUT_VERDICT.json`]
- cosign signature by the ReadyStack release key: verified before publishing. Check it: `cosign verify --key https://readystack.dev/keys/cosign.pub readystack/discourse:v2026.10.2-CE-ubuntu24.04-r1`

## Pinned inputs, and why

- 22 pinned inputs, each with where it came from, why this one, how it was checked and when it was decided: `docs/PINS.md` [`docs/provenance/PINS.json`] (upstream source 2, base and build images 1, image digests 1, language runtimes and toolchains 2, dependency versions readystack sets 5, files the vendor stage downloads 1, pins in the kit's dockerfiles 5, readystack's build engine 1, dependencies upstream chose 2, services the release checks run beside 2).

## Build trail

- How this release passed through the ReadyStack harness, record by record (every chain, drive, stage, review round, defect and check, each naming the record it is copied from): `ReadyStack-discourse-v2026.10.2-CE-ubuntu24.04-r1.trail.json`, published beside this archive and signed with the release key (`ReadyStack-discourse-v2026.10.2-CE-ubuntu24.04-r1.trail.json.sigstore`), and readable at https://readystack.dev/products/discourse/trail/v2026.10.2-CE-ubuntu24.04-r1.

