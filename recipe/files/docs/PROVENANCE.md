# Provenance — Discourse (`v2026.11.0-CE-ubuntu24.04-r4`)

Every item below is copied from a record in this archive; the record is named in brackets.

## Source

- Upstream repository: https://github.com/discourse/discourse
- Revision built: `v2026.11.0` (commit `d452f325649fb2daae49cdc103180b10a3bd0f14`)
- Source tree: `3c141b67bc8bc875346fdf6d8e8cf21018e14e9eeef9c27197867b6b5a4384e5` over 28394 files [`docs/provenance/SOURCE_TREE_HASH.json`]
- Community Edition only: enterprise code is removed or refused before the build (CE audit at acquire).

## Build

- Method: `source-rebuild-ruby`; base image `ubuntu:24.04`
- Compiled with `--network=none` from vendored source, dependencies and base images; BuildKit pinned to `moby/buildkit:v0.31.2` (shipped in `toolchain/`).
- SOURCE_DATE_EPOCH: `1796822769` [`SOURCE_DATE_EPOCH.txt`]
- Frozen inputs: [`docs/provenance/FREEZE_MANIFEST.json`], build recipe: [`docs/provenance/BUILD_RECIPE.json`].

## Output

- Published image: `readystack/discourse:v2026.11.0-CE-ubuntu24.04-r4` — index digest `sha256:d1142ea529cadc6bd54071d137c86072d8094c1046cd0c0f4a4899895adf9d60` [`docs/provenance/LOCKED_DIGEST.txt`]
- linux/amd64 image digest `sha256:6cb9a1208e948b0e7a122b5be6c70b1b1c1ef608a78e5a7a22ea1083389da3ed` — reproduced from this archive before publishing [`docs/provenance/REPRO_VERIFICATION.json`].

## Attestations and signature

- SBOM + SLSA provenance attached to the image: attached: an SPDX SBOM and SLSA v1 provenance [`docs/provenance/SCOUT_VERDICT.json`]
- cosign signature by the ReadyStack release key: verified before publishing. Check it: `cosign verify --key https://readystack.dev/keys/cosign.pub readystack/discourse:v2026.11.0-CE-ubuntu24.04-r4`

## Pinned inputs, and why

- 30 pinned inputs, each with where it came from, why this one, how it was checked and when it was decided: `docs/PINS.md` [`docs/provenance/PINS.json`] (upstream source 2, base and build images 1, image digests 1, language runtimes and toolchains 2, dependency versions readystack sets 13, files the vendor stage downloads 1, pins in the kit's dockerfiles 5, readystack's build engine 1, dependencies upstream chose 2, services the release checks run beside 2).

## Build trail

- How this release passed through the ReadyStack harness, record by record (every chain, drive, stage, review round, defect and check, each naming the record it is copied from): `ReadyStack-discourse-v2026.11.0-CE-ubuntu24.04-r4.trail.json`, published beside this archive and signed with the release key (`ReadyStack-discourse-v2026.11.0-CE-ubuntu24.04-r4.trail.json.sigstore`), and readable at https://readystack.dev/products/discourse/trail/v2026.11.0-CE-ubuntu24.04-r4.

