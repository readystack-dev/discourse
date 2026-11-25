# Discourse v2026.10.2 — ReadyStack release `v2026.10.2-CE-ubuntu24.04-r1`

Generated 2026-11-22 from this release's build records and strategy. Statements that come from a single record name it in brackets; the others come from this release's strategy and build log.

## Release

- **Image:** `readystack/discourse:v2026.10.2-CE-ubuntu24.04-r1` (linux/amd64). Index digest `sha256:1ed5a3eec8a54b2cc02b00e0d5775e2da5eb65d4778b68be93a3c88cee2006e6` [`docs/provenance/LOCKED_DIGEST.txt`].
- **Image manifest digest:** `sha256:e17f4e88d9ed192b1e6457f026a56fd1034d20734e82ff64c3e964eca280a4ed` [`TARGET_DIGEST.txt`].
- **Upstream:** Discourse v2026.10.2 built from source at `v2026.10.2` of https://github.com/discourse/discourse — upstream notes: https://github.com/discourse/discourse/releases/tag/v2026.10.2 [`docs/provenance/BUILD_RECIPE.json`].
- **Base image:** `ubuntu:24.04`; runtime user `discourse`.
- **Build:** `source-rebuild-ruby`, compiled offline with `--network=none`.
- **Supersedes:** ReadyStack release `v2026.10.1-CE-ubuntu24.04-r2`.

## What changed in this release

- Upstream version v2026.10.1 → v2026.10.2.
- Minimum dependency versions ReadyStack enforces on top of upstream (raised only where upstream's own version was lower); shipped versions from the SBOM [`docs/sbom/SBOM.json`]:
  - `rack` at least `2.2.25` (shipped: `2.2.26`)
  - `msgpack` at least `1.8.7` (shipped: `1.8.7`)
- This release moves Discourse from 2026.10.1 to 2026.10.2, a newer release of upstream's 2026.10.x line. Upstream's release notes list what changed: https://github.com/discourse/discourse/releases/tag/v2026.10.2

## Security status at release (measured 2026-11-22)

- **Docker Scout:** 0 fixable critical/high vulnerabilities; runs as `discourse` (non-root); SBOM + provenance attestations present (SPDX SBOM + SLSA v1) [`docs/provenance/SCOUT_VERDICT.json`].
- **OSV cross-check:** no fixable critical/high vulnerability beyond Docker Scout's findings.
- **Signature:** cosign signature verified by ReadyStack's release gate before publishing; check it yourself with `cosign verify --key https://readystack.dev/keys/cosign.pub readystack/discourse:v2026.10.2-CE-ubuntu24.04-r1` (signatures are recorded in the public Sigstore transparency log).
- **ReadyStack release check at release:** passed (ReadyStack's own test, not a Docker Scout grade). Vulnerabilities are disclosed every day and the image never changes, so it is re-checked daily, beside Docker Scout's own dated grade, at https://readystack.dev/queue.
- **Before exposing this service:** Create the first administrator yourself with `docker exec -it discourse bin/rake admin:create` before exposing the forum, and list in DISCOURSE_DEVELOPER_EMAILS only addresses whose mail you control: an account registered with a listed address becomes an administrator as soon as its email address is confirmed, even after other administrators exist.

## Reproducibility

Rebuilds offline from this archive to the identical image digest `sha256:e17f4e88d9ed192b1e6457f026a56fd1034d20734e82ff64c3e964eca280a4ed`: run `./BUILD_OFFLINE.sh`, then `./VERIFY_OFFLINE.sh` (add `--online` to confirm the Docker Hub tag holds the same digest). Before publishing, ReadyStack rebuilt the kit with `./BUILD_OFFLINE.sh` and compared the result with the published digest [`docs/provenance/REPRO_VERIFICATION.json`], then ran `./BUILD_OFFLINE.sh` and `./VERIFY_OFFLINE.sh` from this archive (without `--online`).

## Validation

- 3 of 3 use cases passed (3 authored) against the running image [`docs/validation/test-results.json`].
- The cases are `GET /site.json` (200), `GET /srv/status` (200), `GET /about.json` (200); the suite checks nothing else.

## Known issues

- None found (reviewed by held semantic review (Claude) on 2026-11-22).

## Verify this archive

```
sha256sum -c CHECKSUMS.sha256
./BUILD_OFFLINE.sh && ./VERIFY_OFFLINE.sh --online
cosign verify --key https://readystack.dev/keys/cosign.pub readystack/discourse:v2026.10.2-CE-ubuntu24.04-r1
```

ReadyStack records every signature in the public Sigstore transparency log (Rekor), so the command needs no extra flags.

