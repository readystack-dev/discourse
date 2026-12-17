# Discourse v2026.11.0 — ReadyStack release `v2026.11.0-CE-ubuntu24.04-r7`

Generated 2026-12-17 from this release's build records and strategy. Statements that come from a single record name it in brackets; the others come from this release's strategy and build log.

## Release

- **Image:** `readystack/discourse:v2026.11.0-CE-ubuntu24.04-r7` (linux/amd64). Index digest `sha256:132ac222cdb0b581567701051b663431c85ec7678eb870996f25d9525865fffd` [`docs/provenance/LOCKED_DIGEST.txt`].
- **Image manifest digest:** `sha256:f44096ed40a6aee215407028c5dd90a35fafa5d9ff3af9ecb366b98df9b97f24` [`TARGET_DIGEST.txt`].
- **Upstream:** Discourse v2026.11.0 built from source at `v2026.11.0` of https://github.com/discourse/discourse — upstream notes: https://github.com/discourse/discourse/releases/tag/v2026.11.0 [`docs/provenance/BUILD_RECIPE.json`].
- **Base image:** `ubuntu:24.04`; runtime user `discourse`.
- **Build:** `source-rebuild-ruby`, compiled offline with `--network=none`.
- **Supersedes:** ReadyStack release `v2026.11.0-CE-ubuntu24.04-r6`.

## What changed in this release

- Upstream version unchanged (v2026.11.0); ReadyStack rebuild.
- Minimum dependency versions ReadyStack enforces on top of upstream (raised only where upstream's own version was lower); shipped versions from the SBOM [`docs/sbom/SBOM.json`]:
  - `rack` at least `2.2.25` (shipped: `2.2.25`)
  - `msgpack` at least `1.8.7` (shipped: `1.8.7`)
  - `addressable` at least `2.10.0` (shipped: `2.10.0`)
- Discourse v2026.11.0 is unchanged from the release this supersedes (v2026.11.0-CE-ubuntu24.04-r6); this release rebuilds it. Changes: passwd moves from 1:4.13+dfsg1-4ubuntu3.2 to 1:4.13+dfsg1-4ubuntu3.4 (CVE-2026-150246). Settings, ports and data volumes are those of v2026.11.0-CE-ubuntu24.04-r6: replace the container with this image on the same volumes.

## Security status at release (measured 2026-12-17)

- **Docker Scout:** 0 fixable critical/high vulnerabilities; runs as `discourse` (non-root); SBOM + provenance attestations present (SPDX SBOM + SLSA v1) [`docs/provenance/SCOUT_VERDICT.json`].
- **OSV cross-check:** no fixable critical/high vulnerability beyond Docker Scout's findings.
- **Signature:** cosign signature verified by ReadyStack's release gate before publishing; check it yourself with `cosign verify --key https://readystack.dev/keys/cosign.pub readystack/discourse:v2026.11.0-CE-ubuntu24.04-r7` (signatures are recorded in the public Sigstore transparency log).
- **ReadyStack release check at release:** passed (ReadyStack's own test, not a Docker Scout grade). Vulnerabilities are disclosed every day and the image never changes, so it is re-checked daily, beside Docker Scout's own dated grade, at https://readystack.dev/queue.
- **Before exposing this service:** Create the first administrator yourself with `docker exec -it discourse bin/rake admin:create` before exposing the forum, and list in DISCOURSE_DEVELOPER_EMAILS only addresses whose mail you control: an account registered with a listed address becomes an administrator as soon as its email address is confirmed, even after other administrators exist.

## Reproducibility

Rebuilds offline from this archive to the identical image digest `sha256:f44096ed40a6aee215407028c5dd90a35fafa5d9ff3af9ecb366b98df9b97f24`: run `./BUILD_OFFLINE.sh`, then `./VERIFY_OFFLINE.sh` (add `--online` to confirm the Docker Hub tag holds the same digest). Before publishing, ReadyStack rebuilt the kit with `./BUILD_OFFLINE.sh` and compared the result with the published digest [`docs/provenance/REPRO_VERIFICATION.json`], then ran `./BUILD_OFFLINE.sh` and `./VERIFY_OFFLINE.sh` from this archive (without `--online`).

## Validation

- 3 of 3 use cases passed (3 authored) against the running image [`docs/validation/test-results.json`].
- The cases are `GET /site.json` (200), `GET /srv/status` (200), `GET /about.json` (200); the suite checks nothing else.

## Known issues

- None found (reviewed by held semantic review (Claude) on 2026-12-17).

## Defects fixed

- 2 problems found before release and fixed before it shipped (2 by review); each is listed in `docs/defects/defects.json`.

## Verify this archive

```
sha256sum -c CHECKSUMS.sha256
./BUILD_OFFLINE.sh && ./VERIFY_OFFLINE.sh --online
cosign verify --key https://readystack.dev/keys/cosign.pub readystack/discourse:v2026.11.0-CE-ubuntu24.04-r7
```

ReadyStack records every signature in the public Sigstore transparency log (Rekor), so the command needs no extra flags.

