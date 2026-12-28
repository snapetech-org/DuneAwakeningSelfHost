# Changelog

All notable DASH changes are recorded here. Versions follow Semantic Versioning;
prereleases are used until the clean-host installation contract has been proven
by operators outside the development environment.

## [0.1.8] - 2026-12-28

### Fixed

- Reduce autoscaler cold-start backup churn by revalidating and reusing a
  recently verified full backup. The default reuse window is 900 seconds; set
  `DUNE_AUTOSCALER_RECENT_BACKUP_MAX_AGE_SECONDS=0` to require a fresh backup.
  Manual starts continue to create a fresh backup.
- Make README screenshot capture terminate its Chromium child processes and
  refresh the checked-in screenshot manifest.

### Security

- Refresh the restart-compose Docker CLI helper to 29.10.2, apply base-image
  package updates, and tighten the candidate checks and VEX evidence.
- Update the cAdvisor security-image builder base and refresh security helper
  build pins.

[0.1.8]: https://github.com/snapetech-org/DuneAwakeningSelfHost/releases/tag/v0.1.8

## [0.1.7] - 2026-12-19

### Fixed

- Enable the tested `FiefdomLimit=5` server setting by default across the shared,
  Survival, and Deep Desert PvP custom-settings files.
- Add typed Admin controls that keep `FiefdomLimit` and
  `bOverrideFiefdomMapLimits` synchronized across those files.
- Disable the legacy `SubfiefLimitBonus` presence repair by default; it remains
  available as an explicit lab/older-build option.

[0.1.7]: https://github.com/snapetech-org/DuneAwakeningSelfHost/releases/tag/v0.1.7

## [0.1.6] - 2026-12-15

### Fixed

- Allow guarded autoscaler starts of stopped maps while players are online
  ([#34](https://github.com/snapetech-org/DuneAwakeningSelfHost/issues/34)).
- Handle trailing blank lines in Docker's RabbitMQ image layer inspection
  ([#35](https://github.com/snapetech-org/DuneAwakeningSelfHost/issues/35)).
- Create the offsite backup log before reading it in mirror-only mode.
- Check that versioned release notes exist before building release assets.

### Security

- Update admin ingress and cAdvisor to `github.com/klauspost/compress` v1.20.2
  for CVE-2026-116591.
- Install ripgrep in the hosted Trivy workflow so it can discover and scan
  repository files.

[0.1.6]: https://github.com/snapetech-org/DuneAwakeningSelfHost/releases/tag/v0.1.6

## [0.1.4] - 2026-12-10

### Security

- Update the admin-ingress OpenTelemetry Go module graph to v1.48.0, fixing
  CVE-2026-128085 and recording candidate-bound Trivy evidence.
- Keep the repository CodeQL default setup as the single active analysis
  configuration, and include the merged Dependabot updates for GitHub Actions
  and Ansible requests.

[0.1.4]: https://github.com/snapetech-org/DuneAwakeningSelfHost/releases/tag/v0.1.4

## [0.1.3] - 2026-12-10

### Security

- Refresh the Go build toolchain to 1.27.5 and pin Caddy's verified Go module
  graph.
- Rebuild staged PostgreSQL, Director, TextRouter, and Caddy security-image
  candidates from patched inputs; update Docker CLI and Compose helper builds.
- Add candidate-bound VEX evidence for the Compose helper and retain scan
  reports and checksums for the CVE sweep.
- Add CodeQL scanning, Dependabot update coverage, and scheduled security-image
  rebuilds.
- Update the cAdvisor builder image digest and the map asset index's `anyhow`
  dependency.

[0.1.3]: https://github.com/snapetech-org/DuneAwakeningSelfHost/releases/tag/v0.1.3

## [0.1.2] - 2026-12-10

### Fixed

- Route autoscaler map starts through guarded host service control and native
  post-start hooks.
- Restrict local backup pruning to timestamped backup sets; preserve live stores.
- Preserve `.env` symlinks during public-IP updates and load restore-drill image
  configuration from the selected environment file.
- Render Gateway identity and bootstrap the selected Dune database for fresh
  installs; create the required private Admin HMAC/session keys during setup.
- Read Director and Gateway logs through the Docker API socket when the admin
  container has no Docker CLI, and repair Infrastructure canary capabilities.
- Pin compatible Go security dependencies and use vendor image defaults for
  fresh installations.
- Invoke systemd-managed scripts through their interpreters on SELinux hosts.

### Security

- Keep restore-drill evidence directories owner-only and use identifier-safe
  PostgreSQL SQL composition.
- Retain passing Semgrep and Trivy scans; the admin-ingress derivative build now
  uses a compatible pinned `x/crypto` and `x/net` pair.

[0.1.2]: https://github.com/snapetech-org/DuneAwakeningSelfHost/releases/tag/v0.1.2

## [0.1.1] - 2026-12-02

### Security

- Rebase Director, Text Router, and Gateway security derivatives from each
  exact Steam-loaded vendor image, then bind the approved image ID to that
  vendor build.
- Remove a derivative when the vendor's Gateway package versions or bundled
  .NET runtime already meet the maintained security floor.
- Keep Steam updates moving if a control-plane derivative fails to build or
  scan; clear its stale pin, use the vendor image, and log the qualification
  failure with its evidence path.
- Run candidate scans with the pinned Trivy container when no host Trivy
  binary is installed, and isolate Buildx temporary state per build.

### Operations

- Verify the resulting running images, control-plane routing, FLS publication,
  core-map readiness, and join endpoint after the guarded rollout.

[0.1.1]: https://github.com/snapetech-org/DuneAwakeningSelfHost/releases/tag/v0.1.1

## [0.1.0] - 2026-12-01

### Release

- First stable DASH release for Linux x86_64 hosts with AVX2 and Docker
  Compose. The GitHub-hosted Ubuntu 24.04 release run passed full validation,
  reproducible asset packaging, and the clean no-start installation smoke test.
- Includes the CVE-specific runtime image overlays and qualification workflow,
  automatic story-partition discovery and provisioning, and the security
  hardening documented in the beta release notes.
- Publishes a deterministic source package, SPDX 2.3 SBOM, checksums,
  release manifest, in-toto/SLSA provenance, GitHub artifact attestations, and
  separately verified experimental loader packages.

### Distribution constraints

- Funcom server binaries, Steam package files, container images, game assets,
  credentials, saves, databases, and runtime logs are not distributed.

[0.1.0]: https://github.com/snapetech-org/DuneAwakeningSelfHost/releases/tag/v0.1.0

## [0.1.0-beta.4] - 2026-12-01

### Fixed

- Verify each published release asset against its GitHub artifact attestation.
  The publisher still checks GitHub's immutable-release flag and every uploaded
  asset digest before completing.

### Distribution constraints

- Funcom server binaries, Steam package files, container images, game assets,
  credentials, saves, databases, and runtime logs are not distributed.

[0.1.0-beta.4]: https://github.com/snapetech-org/DuneAwakeningSelfHost/releases/tag/v0.1.0-beta.4

## [0.1.0-beta.3] - 2026-11-30

### Security

- Harden public HTML sanitization against obfuscated and protocol-relative URL
  schemes, inline styles, and `srcset` attributes.
- Bound user-controlled blueprint names, Docker user/group IDs, and blueprint
  validation work.
- Store outbound webhook configuration atomically with mode `0600`, and stop
  printing generated signing secrets.
- Require TLS 1.2 or newer for the Discord bot WebSocket and keep peer-provided
  callback identifiers out of logs.
- Keep the existing CVE-specific runtime image overlays and qualification
  workflow documented in `docs/runtime-security-images.md`.

### Fixed

- Correct GitHub peer URL validation to compare the parsed hostname exactly.
- Preserve automatic discovery and provisioning of official story partitions,
  including Sietch Ta'lab, without manual database edits.

### Security review

- The remaining setuptools 80.10.2 advisories affect macOS source-distribution
  extraction and Windows legacy wheel installation. The embedded game runtime
  is Python 3.9, while the patched setuptools versions require Python 3.10 or
  newer. The affected build/install paths are not used by the Linux runtime;
  upgrading the embedded package would break compatibility. Reassess when the
  vendor runtime supports Python 3.10 or newer.

### Distribution constraints

- Funcom server binaries, Steam package files, container images, game assets,
  credentials, saves, databases, and runtime logs are not distributed.

[0.1.0-beta.3]: https://github.com/snapetech-org/DuneAwakeningSelfHost/releases/tag/v0.1.0-beta.3

## [0.1.0-beta.1] - 2026-07-17

### Added

- First packaged DASH release for Linux x86_64 hosts with AVX2 and Docker
  Compose.
- Immutable commit-bound installer with persistent state, atomic activation,
  and no-restart rollback.
- Automated tag pipeline producing deterministic source, SPDX 2.3 SBOM,
  checksums, release manifest, in-toto/SLSA provenance, and GitHub artifact
  attestations.
- Reproducible experimental Linux server, Linux client, and Windows client
  loader archives with independent verification receipts.
- Ansible, Proxmox, cloud-init, Pelican/Pterodactyl, and active/passive HA
  deployment packages.
- Full ecosystem-parity dashboard, adaptive map lifecycle, governance,
  backups/restore drills, native offline recovery/teleport, and native
  character transfer backup/restore functionality.

### Distribution constraints

- Funcom server binaries, Steam package files, container images, game assets,
  credentials, saves, databases, and runtime logs are not distributed.
- The supported server target is Linux x86_64 with AVX2. Windows and macOS are
  operator workstations, not native server targets.

[0.1.0-beta.1]: https://github.com/snapetech-org/DuneAwakeningSelfHost/releases/tag/v0.1.0-beta.1
