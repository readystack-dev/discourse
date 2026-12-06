# Discourse v2026.11.0 — ReadyStack release `v2026.11.0-CE-ubuntu24.04-r3`

Generated 2026-12-05 from this release's build records and strategy. Statements that come from a single record name it in brackets; the others come from this release's strategy and build log.

## Release

- **Image:** `readystack/discourse:v2026.11.0-CE-ubuntu24.04-r3` (linux/amd64). Index digest `sha256:371920cc721fb0f8ae8822eeab5a29bbfafb6a8d76239057dd94775128559afb` [`docs/provenance/LOCKED_DIGEST.txt`].
- **Image manifest digest:** `sha256:1a9d704a34312ebdaf0098594fab5b7d8c9f86253b9d1e906eccb6f16bc75a9a` [`TARGET_DIGEST.txt`].
- **Upstream:** Discourse v2026.11.0 built from source at `v2026.11.0` of https://github.com/discourse/discourse — upstream notes: https://github.com/discourse/discourse/releases/tag/v2026.11.0 [`docs/provenance/BUILD_RECIPE.json`].
- **Base image:** `ubuntu:24.04`; runtime user `discourse`.
- **Build:** `source-rebuild-ruby`, compiled offline with `--network=none`.
- **Supersedes:** ReadyStack release `v2026.11.0-CE-ubuntu24.04-r2`.

## What changed in this release

- Upstream version unchanged (v2026.11.0); ReadyStack rebuild.
- Minimum dependency versions ReadyStack enforces on top of upstream (raised only where upstream's own version was lower); shipped versions from the SBOM [`docs/sbom/SBOM.json`]:
  - `rack` at least `2.2.25` (shipped: `2.2.25`)
  - `msgpack` at least `1.8.7` (shipped: `1.8.7`)
  - `addressable` at least `2.10.0` (shipped: `2.10.0`)
- Discourse v2026.11.0 is unchanged from the release this supersedes (v2026.11.0-CE-ubuntu24.04-r2); this release rebuilds it. Changes: imagemagick moves from 7.1.2-35 to 7.1.2-36 (CVE-2026-140369, CVE-2026-140370, CVE-2026-140371, CVE-2026-140372, ...); addressable moves from 2.9.2 to 2.10.0 (GHSA-grhv-8jgq-r74x, GHSA-jrfq-gw62-2f3j, GHSA-mrrj-5mhw-rcf2, GHSA-qrq6-rcpx-pmm6, ...); bsdutils moves from 1:2.39.3-9ubuntu6.6 to 1:2.39.3-9ubuntu6.7 (USN-9444-1); libblkid1 moves from 2.39.3-9ubuntu6.6 to 2.39.3-9ubuntu6.7 (USN-9444-1); libmount1 moves from 2.39.3-9ubuntu6.6 to 2.39.3-9ubuntu6.7 (USN-9444-1); libsmartcols1 moves from 2.39.3-9ubuntu6.6 to 2.39.3-9ubuntu6.7 (USN-9444-1); libsqlite3-0 moves from 3.45.1-1ubuntu2.11 to 3.45.1-1ubuntu2.12 (USN-9259-2); libssl3t64 moves from 3.0.13-0ubuntu3.17 to 3.0.13-0ubuntu3.18 (USN-9466-1); libuuid1 moves from 2.39.3-9ubuntu6.6 to 2.39.3-9ubuntu6.7 (USN-9444-1); mount moves from 2.39.3-9ubuntu6.6 to 2.39.3-9ubuntu6.7 (USN-9444-1); openssl moves from 3.0.13-0ubuntu3.17 to 3.0.13-0ubuntu3.18 (USN-9466-1); util-linux moves from 2.39.3-9ubuntu6.6 to 2.39.3-9ubuntu6.7 (USN-9444-1). Settings, ports and data volumes are those of v2026.11.0-CE-ubuntu24.04-r2: replace the container with this image on the same volumes.

## Security status at release (measured 2026-12-04)

- **Docker Scout:** 0 fixable critical/high vulnerabilities; runs as `discourse` (non-root); SBOM + provenance attestations present (SPDX SBOM + SLSA v1) [`docs/provenance/SCOUT_VERDICT.json`].
- **OSV cross-check:** no fixable critical/high vulnerability beyond Docker Scout's findings.
- **Signature:** cosign signature verified by ReadyStack's release gate before publishing; check it yourself with `cosign verify --key https://readystack.dev/keys/cosign.pub readystack/discourse:v2026.11.0-CE-ubuntu24.04-r3` (signatures are recorded in the public Sigstore transparency log).
- **ReadyStack release check at release:** passed (ReadyStack's own test, not a Docker Scout grade). Vulnerabilities are disclosed every day and the image never changes, so it is re-checked daily, beside Docker Scout's own dated grade, at https://readystack.dev/queue.
- **Before exposing this service:** Create the first administrator yourself with `docker exec -it discourse bin/rake admin:create` before exposing the forum, and list in DISCOURSE_DEVELOPER_EMAILS only addresses whose mail you control: an account registered with a listed address becomes an administrator as soon as its email address is confirmed, even after other administrators exist.

## Reproducibility

Rebuilds offline from this archive to the identical image digest `sha256:1a9d704a34312ebdaf0098594fab5b7d8c9f86253b9d1e906eccb6f16bc75a9a`: run `./BUILD_OFFLINE.sh`, then `./VERIFY_OFFLINE.sh` (add `--online` to confirm the Docker Hub tag holds the same digest). Before publishing, ReadyStack rebuilt the kit with `./BUILD_OFFLINE.sh` and compared the result with the published digest [`docs/provenance/REPRO_VERIFICATION.json`], then ran `./BUILD_OFFLINE.sh` and `./VERIFY_OFFLINE.sh` from this archive (without `--online`).

## Validation

- 3 of 3 use cases passed (3 authored) against the running image [`docs/validation/test-results.json`].
- The cases are `GET /site.json` (200), `GET /srv/status` (200), `GET /about.json` (200); the suite checks nothing else.

## Known issues

- None found (reviewed by held semantic review (Claude) on 2026-12-05).

## Defects fixed

- 2 problems found before release and fixed before it shipped (2 by review); each is listed in `docs/defects/defects.json`.

## Verify this archive

```
sha256sum -c CHECKSUMS.sha256
./BUILD_OFFLINE.sh && ./VERIFY_OFFLINE.sh --online
cosign verify --key https://readystack.dev/keys/cosign.pub readystack/discourse:v2026.11.0-CE-ubuntu24.04-r3
```

ReadyStack records every signature in the public Sigstore transparency log (Rekor), so the command needs no extra flags.

