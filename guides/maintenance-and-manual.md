[DASH](../README.md) / [Guides](README.md) / Maintenance and manual

# Maintenance and manual

- [Screenshots](#screenshots)
  - [Overview](#overview)
  - [Operations](#operations)
- [Validation Before Publishing](#validation-before-publishing)
- [Full Manual](#full-manual)
- [Key Files](#key-files)
- [Local security scanning](#local-security-scanning)

## Screenshots

### Overview

![DASH Admin overview showing current health summaries, the signed operator briefing, and player-map controls](../docs/assets/admin-overview.png)

### Operations

![DASH Admin operations page showing current player-health metrics, the on-call alert inbox, and the conflict-aware operations calendar](../docs/assets/admin-ops.png)

These images are headless captures of the checked-in admin frontend using
sanitized deterministic fixtures; they contain no live server, player,
credential, log, or host data. Regenerate them with `make readme-screenshots`.
Regeneration requires Chromium and the Python `websocket-client` package.
`make validate` checks their hashes, dimensions, capture-tool revision, and
binding to the current `admin/admin_panel.py` source so stale screenshots fail
the publication gate.

## Validation Before Publishing

Run the local validation target before pushing or publishing:

```bash
make validate
```

Also check formatting and publishable scope:

```bash
git diff --check
make list-publishable
```

If the full validation target cannot run in your local environment, run focused safe checks:

```bash
python3 -m py_compile admin/admin_panel.py scripts/admin-chat-commands.py scripts/dune_gm_command.py scripts/probe-gm-command.py scripts/gm-command-catalog.py
python3 scripts/test-admin-panel-safe-surfaces.py
./scripts/test-storage-cleanup.sh
make secret-scan
make verify-local-state-ignored
```

Before public release, read [`SECURITY.md`](../SECURITY.md) and [`docs/publication.md`](../docs/publication.md).

## Full Manual

Start here:

- [`docs/setup.md`](../docs/setup.md): initial setup flow.
- [`docs/operations.md`](../docs/operations.md): health, recovery, startup, watchdog, ports, and restart workflow.
- [`docs/admin-panel.md`](../docs/admin-panel.md): admin panel features, security, announcements, chat commands, and mutation gates.
- [`docs/admin-access-control.md`](../docs/admin-access-control.md): multi-user hashed tokens, roles, route capabilities, lifecycle, and owner recovery.
- [`docs/outbound-webhooks.md`](../docs/outbound-webhooks.md): signed generic/Discord event delivery, endpoint filters, redaction, retry limits, receiver contract, and operations.
- [`docs/event-automation.md`](../docs/event-automation.md): recurring schedules, safe primitives, execution gates, run ledger, UI/API, and validation.
- [`docs/remote-admin-access.md`](../docs/remote-admin-access.md): private TLS/VPN/proxy patterns and the bounded browser file-workspace security boundary.
- [`docs/remote-targets.md`](../docs/remote-targets.md): strict SSH profiles,
  loopback admin tunnels, expected-host verification, and two-phase Ed25519
  rotation.
- [`docs/game-peer-diagnostics.md`](../docs/game-peer-diagnostics.md): ephemeral,
  privacy-bounded conntrack diagnostics for Dune ports.
- [`docs/cvar-catalog.md`](../docs/cvar-catalog.md): binary-hash-bound console
  catalogue generation/search and its relationship to the shipped INI index.
- [`docs/client-deployment.md`](../docs/client-deployment.md): transactional,
  receipt-bound reversible loader/Lua/Pak-overlay deployment, verified backup
  lifecycle, and the live UE4SS canary boundary.
- [`docs/reproducible-loader-packages.md`](../docs/reproducible-loader-packages.md):
  deterministic Linux/Windows loader archives, source/build provenance,
  checksum verification, and reproducibility regression coverage.
- [`docs/engagement-airdrops.md`](../docs/engagement-airdrops.md): movement-verified
  active-play rewards, daily streaks, weekly thresholds, scaled session drops,
  append-only claims, and safe queued delivery.
- [`docs/base-retirement.md`](../docs/base-retirement.md): stopped-map, offline-owner,
  fingerprint-bound native base retirement with a full database dump, private
  receipt, transactional verification, and in-game recovery ownership.
- [`docs/vehicle-recovery.md`](../docs/vehicle-recovery.md): stopped-map,
  offline-owner, fingerprint-bound native vehicle archival with full dump,
  private pre-action cargo snapshot, explicit cargo-wipe confirmation, receipts,
  and repeating recovery reminders.
- [`docs/base-packup-cooldown.md`](../docs/base-packup-cooldown.md): raw totem
  cooldown inspection and stopped-map, offline-owner, backup-first,
  compare-and-swap reset with private receipts and no automatic map lifecycle.
- [`docs/windows-client-loader-canary-2026-07-15.md`](../docs/windows-client-loader-canary-2026-07-15.md):
  build-bound live proxy/root/reflection evidence, negative findings, remaining
  dispatch gates, and verified client cleanup.
- [`docs/infrastructure-console.md`](../docs/infrastructure-console.md): scoped service control/logs, verified backup lifecycle, database query/row/password controls, and update/repair workflows.
- [`docs/bootstrap-console.md`](../docs/bootstrap-console.md): browser first-run settings, preflight, TLS, database initialization, and stack reconcile.
- [`docs/autoscaling-memory.md`](../docs/autoscaling-memory.md): map modes, Director travel demand, idle scale-down, live limits, and memory balancing.
- [`docs/anticipatory-map-warming.md`](../docs/anticipatory-map-warming.md): measured-p95 ready-by scheduling through guarded recurring demand leases.
- [`docs/cpu-affinity.md`](../docs/cpu-affinity.md): cache/topology-aware foreground and background CPU pools for dynamic-map hosts.
- [`docs/host-tuning.md`](../docs/host-tuning.md): guarded memory/UDP/THP/NIC/IRQ tuning, persistence, evidence, and recovery.
- [`docs/configuration-durability.md`](../docs/configuration-durability.md): locked, verified, inode-preserving live `.env` updates that remain attached to Admin's bind mount.
- [`docs/inventory-integrity.md`](../docs/inventory-integrity.md): live duplicate-slot audit and guarded, backup-first transactional repair.
- [`docs/player-runtime-actions.md`](../docs/player-runtime-actions.md): native skill/water/kick/vehicle actions, offline vehicle maintenance, and Landsraad writes.
- [`docs/player-progression-receipts.md`](../docs/player-progression-receipts.md): bounded Intel/recipe/research JSON writes, self-hashed receipts, and compare-and-swap rollback.
- [`docs/change-approvals.md`](../docs/change-approvals.md): HMAC-bound, capability-aware, expiring two-person approvals and single-use execution.
- [`docs/audit-ledger.md`](../docs/audit-ledger.md): fail-closed privileged-request admission/completion evidence, HMAC event chain, authenticated head anchor, metrics, and recovery.
- [`docs/change-contracts.md`](../docs/change-contracts.md): signed exact-request blast-radius review, browser/API admission, route impact policy, audit/metrics, failure recovery, and validation.
- [`docs/world-console.md`](../docs/world-console.md): read-only guild, Landsraad, and aggregate storage views plus separately gated Landsraad reward/contribution actions.
- [`docs/care-packages.md`](../docs/care-packages.md): reviewed manual/automatic package schema, eligibility, persistent claims, gates, backup, and history.
- [`docs/discord-adapter.md`](../docs/discord-adapter.md): permission-mapped Discord bot API, narrowly typed community actions, and setup.
- [`docs/discord-bot.md`](../docs/discord-bot.md): first-party slash-command bot, Discord application setup, command/role matrix, systemd lifecycle, Gateway safety, and validation.
- [`docs/community-rewards.md`](../docs/community-rewards.md): account linking, community wallets, immutable ledger, shop/kits, signed inbound rewards, playtime accrual, reward tracks, delivery/refund state machine, and recovery.
- [`docs/community-rewards-canary.md`](../docs/community-rewards-canary.md): policy-bound disposable end-to-end transaction proof, strict no-live-data boundary, signed portable receipts, readiness expiry, metrics, and failure handling.
- [`docs/creator-modding-canary.md`](../docs/creator-modding-canary.md): input-bound disposable creator/modding lifecycle proof, strict no-live-state boundary, signed receipts, readiness expiry, metrics, and recovery.
- [`docs/public-ip-repair-canary.md`](../docs/public-ip-repair-canary.md): input-bound disposable advertised-address/TLS/restart/timer proof, live-state isolation, signed receipts, readiness arming, metrics, and recovery.
- [`docs/canary-autopilot.md`](../docs/canary-autopilot.md): automatic pre-expiry/input-drift refresh for all isolated signed proofs, serialized execution, retry/backoff, dashboard/API, readiness, backups, metrics, alerts, and recovery.
- [`docs/operations-briefing.md`](../docs/operations-briefing.md): signed change-aware synthesis of operational evidence into a prioritized Overview queue, with scoring, freshness, backups, metrics, alerts, and a strict non-execution contract.
- [`docs/operations-calendar.md`](../docs/operations-calendar.md): unified scheduler horizon, deterministic conflict/SLO-coverage findings, admission guard, shared-lock maintenance deferral, metrics, alerts, and live validation.
- [`docs/alert-inbox.md`](../docs/alert-inbox.md): durable Prometheus alert ingestion, deduplication, re-fire generations, acknowledgement, signed transition delivery, backups, metrics, readiness, and recovery.
- [`docs/peer-watch.md`](../docs/peer-watch.md): allowlisted primary-repository revision drift, retained transitions, Discovery/API workflow, readiness, briefing, backups, metrics, alerts, and review-only pin closure.
- [`docs/addons.md`](../docs/addons.md): SHA-pinned community UI addon lifecycle, permission approval, quarantine, and sandbox contract.
- [`compose.admin-restore.yaml`](../compose.admin-restore.yaml): temporary read-write data overlay for reviewed browser filesystem restores.
- [`docs/red-blink-feature-parity-audit.md`](../docs/red-blink-feature-parity-audit.md): pinned source comparison, completed operator-feature parity matrix, provenance, and validation limits.
- [`docs/blueprints.md`](../docs/blueprints.md): Solido blueprint list/export/import/delete workflow and transaction contract.
- [`docs/augments.md`](../docs/augments.md): compatibility picker, stat construction, slot unlocks, gates, and rollback behavior.
- [`docs/base-storage-item-grants.md`](../docs/base-storage-item-grants.md): generic, guarded workflow for discovering a base box inventory and granting an item stack to it.
- [`docs/private-chat-replies.md`](../docs/private-chat-replies.md): verified private whisper route for command replies and player/admin automation.
- [`docs/backup-strategy.md`](../docs/backup-strategy.md): local, onsite, offsite, replica, retention, and restore-test guidance.
- [`docs/restore-drills.md`](../docs/restore-drills.md): no-network disposable PostgreSQL recovery proof, Dune invariants, RPO/RTO policy, private hash-chained receipts, dashboard API, scheduler, and failure recovery.
- [`docs/rabbitmq-restore-drills.md`](../docs/rabbitmq-restore-drills.md): dual-broker copied-state recovery proof, bounded extraction, inspected Docker isolation, name-free topology evidence, HMAC-anchored receipts, dashboard/API/metrics, weekly timer, and failure recovery.
- [`docs/operational-slo.md`](../docs/operational-slo.md): time-weighted objectives, coverage, error budgets, burn alerts, immutable incident events, maintenance exclusions, metrics, and ledger recovery.
- [`docs/capacity-intelligence.md`](../docs/capacity-intelligence.md): map-hours saved, idle cost, warm/cold revisits, request-to-ready timing, forecast/model math, adaptive retention, Prometheus metrics, and ledger recovery.
- [`docs/desired-state-attestation.md`](../docs/desired-state-attestation.md): HMAC-sealed file/container baselines, retained drift, dashboard/API/CLI workflows, metrics, SLO integration, backup-bound key recovery, and failure handling.
- [`docs/change-intelligence.md`](../docs/change-intelligence.md): append-only HMAC operational timeline, authoritative incident reconciliation, privacy-bounded correlation, non-causal evidence capsules, portable ledger-head-bound signed exports with offline verification, metrics, and backup-bound recovery.
- [`docs/incident-response.md`](../docs/incident-response.md): policy-versioned deterministic response plans, evidence predicates, exact bounded diagnostics, guarded recovery contracts, plan/signature verification, UI navigation without execution, and backup-bound portable evidence.
- [`docs/deployment-assurance.md`](../docs/deployment-assurance.md): exact-commit staged promotion, pre/post recovery layers, map-continuity invariants, desired/readiness/SLO/Prometheus gates, signed receipts, dashboard, metrics, and failure recovery.
- [`docs/update-readiness.md`](../docs/update-readiness.md): exact Steam/image candidate certification, recovery and health gates, signed expiry-bound receipts, browser update enforcement, metrics, and failure recovery.
- [`docs/maintenance-intelligence.md`](../docs/maintenance-intelligence.md): verified pre-update backups, current-build recovery semantics, signed stage outcomes, Operations history, API, metrics, backup verification, and recovery.
- [`docs/operational-identity-handoff.md`](../docs/operational-identity-handoff.md): FLS identity, RabbitMQ TLS, backup identity layers, and redacted handoff artifacts.
- [`docs/postgres-replication.md`](../docs/postgres-replication.md): local and remote Postgres standby.
- [`docs/artificial-exchange.md`](../docs/artificial-exchange.md): artificial Exchange catalog, buyer, settlement, populator, and services.
- [`docs/public-static-site.md`](../docs/public-static-site.md): optional public static status site.
- [`docs/federated-public-directory.md`](../docs/federated-public-directory.md): signed descriptor protocol, hardened pull federation, public directory UI, deployment, metrics, and key recovery.
- [`docs/feature-readiness.md`](../docs/feature-readiness.md): secret-safe activation/runtime matrix, complete parity-gate coverage, tamper-evident regression/recovery history, API, dashboard, backups, metrics, state semantics, and recovery workflow.
- [`docs/credential-lifecycle.md`](../docs/credential-lifecycle.md): activation-aware secret-safe posture, keyed rotation history, consumer/backup contracts, API/dashboard, metrics, alerts, and recovery.
- [`docs/maintenance-updates.md`](../docs/maintenance-updates.md): 06:00 restart/verified-backup/update timeline and Steam hotfix handling.
- [`docs/troubleshooting.md`](../docs/troubleshooting.md): common failures and checks.
- [`docs/publication.md`](../docs/publication.md): release safety checklist.

Operator references:

- [`docs/operator-handoff.md`](../docs/operator-handoff.md): checklist for moving the stack to another operator or host.
- [`docs/platforms.md`](../docs/platforms.md): Linux, Windows/macOS operator, Podman, VM, and NAS notes.
- [`docs/full-farm.md`](../docs/full-farm.md): expanded farm and 30-partition warm-pool notes.
- [`docs/lan-reflection.md`](../docs/lan-reflection.md): internal client hairpin/LAN reflection.
- [`docs/admin-bot.md`](../docs/admin-bot.md): Paul/DASH Admin automation, player-presence announcements, and service install.
- [`docs/access-control.md`](../docs/access-control.md): login password and access limits.
- [`docs/character-transfers.md`](../docs/character-transfers.md): Director transfer policy.
- [`docs/player-identity-integrity.md`](../docs/player-identity-integrity.md): canonical post-1.5 player-state reads, duplicate/orphan diagnostics, fingerprint-bound repair, and guarded native character deletion.
- [`docs/validation.md`](../docs/validation.md): live-client route validation checklist.

Architecture and research:

- [`docs/architecture.md`](../docs/architecture.md): service map, state layout, and validation boundary.
- [`docs/reproducibility.md`](../docs/reproducibility.md): fresh-host and migration checklist.
- [`docs/admin-mutation-map.md`](../docs/admin-mutation-map.md): DB contracts used by admin writes.
- [`docs/admin-safe-content-api.md`](../docs/admin-safe-content-api.md): guarded content mutation API.
- [`docs/admin-gm-console.md`](../docs/admin-gm-console.md): GM command research and gates.
- [`docs/soft-disconnect-teleport.md`](../docs/soft-disconnect-teleport.md): verified targeted network-timeout teleport runbook and unresolved soft-disconnect work.
- [`docs/offline-player-teleport.md`](../docs/offline-player-teleport.md): guarded native Offline-only pawn move, preview fingerprint, backup/locks/readback/receipt contract, rollback, metrics, and isolated semantic proof.
- [`docs/character-backups.md`](../docs/character-backups.md): native portable character snapshot scope, private storage/integrity, guarded restore, API/UI, rollback, metrics, and isolated export/import proof.
- [`docs/server-knobs-audit.md`](../docs/server-knobs-audit.md): audited config/settings candidates.
- [`docs/discovery-burndown-plan.md`](../docs/discovery-burndown-plan.md): build-scoped discovery, fixture, experiment, promotion, and browser-ping diagnostic burn-down.
- [`docs/network-investigation.md`](../docs/network-investigation.md): DB/RabbitMQ/socket routing notes.
- [`docs/routing-investigation.md`](../docs/routing-investigation.md): travel route investigation notes.
- [`docs/benchmarking.md`](../docs/benchmarking.md): resource and transition benchmark notes.
- [`docs/kubernetes.md`](../docs/kubernetes.md): unsupported Kubernetes translation notes.
- [`docs/packaging.md`](../docs/packaging.md): publishable package boundaries and release checklist.
- [`docs/deployment-packaging.md`](../docs/deployment-packaging.md): immutable
  installs, Ansible/Proxmox/cloud-init, Pelican remote control, fenced HA,
  rollback, security boundaries, and clean-host validation.
- [`docs/release-template.md`](../docs/release-template.md): release/handoff note template.

Root-level research indexes:

- [`SERVER_CONFIG_KEYS.md`](../SERVER_CONFIG_KEYS.md)
- [`SERVER_CONFIG_KEY_INDEX.md`](../SERVER_CONFIG_KEY_INDEX.md)
- [`SERVER_BINARY_CONFIG_CANDIDATES.md`](../SERVER_BINARY_CONFIG_CANDIDATES.md)
- [`DEEP_DESERT_EVENT_KNOBS.md`](../DEEP_DESERT_EVENT_KNOBS.md)
- [`RESOURCE_RESPAWN_KNOBS.md`](../RESOURCE_RESPAWN_KNOBS.md)
- [`HYDRATION_WATER_KNOBS.md`](../HYDRATION_WATER_KNOBS.md)

## Key Files

- [`compose.yaml`](../compose.yaml): base service topology.
- [`compose.allmaps.yaml`](../compose.allmaps.yaml): 30-partition warm-pool extension.
- [`compose.replica.yaml`](../compose.replica.yaml): optional Postgres streaming-replica extension.
- [`compose.limits.example.yaml`](../compose.limits.example.yaml): optional local resource guardrails.
- [`examples/`](../examples): portable env, backup, and operator examples.
- [`admin/admin_panel.py`](../admin/admin_panel.py): admin web panel.
- [`admin/static/hagga-basin.webp`](../admin/static/hagga-basin.webp): Hagga Basin panel map asset.
- [`public-site/`](../public-site): optional public static site package.
- [`scripts/start-full-warm-pool.sh`](../scripts/start-full-warm-pool.sh): 30-map startup helper.
- [`scripts/bootstrap-checklist.sh`](../scripts/bootstrap-checklist.sh): read-only new-host readiness checklist.
- [`scripts/check-operational-identity.sh`](../scripts/check-operational-identity.sh): read-only world/FLS/RabbitMQ/backup identity check.
- [`scripts/operational-report.sh`](../scripts/operational-report.sh): redacted handoff report for identity, FLS, TLS, backup, and Compose posture.
- [`scripts/operational-bundle.sh`](../scripts/operational-bundle.sh): portable redacted handoff bundle under `backups/`.
- [`scripts/verify-operational-bundle.sh`](../scripts/verify-operational-bundle.sh): structural and secret-pattern check for handoff bundles.
- [`scripts/check-rabbitmq-cert-sans.sh`](../scripts/check-rabbitmq-cert-sans.sh): read-only game RabbitMQ certificate SAN inspection.
- [`scripts/generate-rabbitmq-cert.sh`](../scripts/generate-rabbitmq-cert.sh): guarded local game RabbitMQ TLS generator.
- [`scripts/check-steam-update.sh`](../scripts/check-steam-update.sh): compare `.env` image pin with current Steam package tarballs.
- [`scripts/watch-maps.sh`](../scripts/watch-maps.sh): map watchdog.
- [`scripts/recover-map.sh`](../scripts/recover-map.sh): fixed-partition recovery.
- [`scripts/start-map-with-post-hooks.sh`](../scripts/start-map-with-post-hooks.sh): manual map start wrapper that runs post-start hooks and verifies runtime patches.
- [`scripts/deploy-admin-panel.sh`](../scripts/deploy-admin-panel.sh): drains and pauses autoscaler lifecycle work across Admin recreation, verifies ingress, and repairs process-local runtime patches on running core maps before autoscaling resumes.
- [`scripts/restart-target.sh`](../scripts/restart-target.sh): scheduled restart execution hook; batches a `target=all` fleet restart to avoid a simultaneous cold-boot of every map.
- [`scripts/map-memory-squeeze.sh`](../scripts/map-memory-squeeze.sh): optional swap-warm primitive that reclaims a running map container's idle memory via cgroup `memory.high`.
- [`scripts/swap-warm-daemon.sh`](../scripts/swap-warm-daemon.sh): optional swap-warm idle-memory daemon; off by default, see [`docs/swap-warm-maps.md`](../docs/swap-warm-maps.md).
- [`scripts/enable-swap-warm-fleet.sh`](../scripts/enable-swap-warm-fleet.sh) / [`scripts/disable-swap-warm-fleet.sh`](../scripts/disable-swap-warm-fleet.sh): batched opt-in/opt-out for the swap-warm idle policy.
- [`scripts/validate-landsraad-coriolis-cycle.sh`](../scripts/validate-landsraad-coriolis-cycle.sh): guardrail that keeps Standard PvE DD on a weekly Coriolis cycle so Landsraad does not globally suspend.
- [`scripts/install-daily-maintenance-timer.sh`](../scripts/install-daily-maintenance-timer.sh): daily maintenance timer installer.
- [`scripts/install-artificial-exchange-service.sh`](../scripts/install-artificial-exchange-service.sh): artificial Exchange service installer.
- [`scripts/install-artificial-exchange-watchdog-timer.sh`](../scripts/install-artificial-exchange-watchdog-timer.sh): artificial Exchange watchdog timer installer.
- [`scripts/artificial-exchange-watchdog.sh`](../scripts/artificial-exchange-watchdog.sh): keeps enabled buyer/populator units installed and active.
- [`scripts/announce.sh`](../scripts/announce.sh): in-game announcement publisher.
- [`scripts/admin-chat-commands.py`](../scripts/admin-chat-commands.py): chat command listener.
- [`scripts/character-slot-tool.py`](../scripts/character-slot-tool.py): CLI inspect/plan/execute wrapper for admin character switch/restore operations.
- [`scripts/grant-aql-trials.py`](../scripts/grant-aql-trials.py): Offline-only helper for marking one or all `Find the Fremen` / Trials of Aql journey subtrees complete through the first-party DB journey function.
- [`scripts/player-presence-announcer.py`](../scripts/player-presence-announcer.py): join/leave, private message, milestone, map-health, and admin-digest automation.
- [`scripts/base-recovery-reminder.py`](../scripts/base-recovery-reminder.py): CLI add/list/check/remove manager for persistent per-account native BRT reminders.
- [`scripts/base_recovery_reminders.py`](../scripts/base_recovery_reminders.py): shared validated, lock-protected reminder registry and conservative restore-status helpers.
- [`scripts/admin-bot.py`](../scripts/admin-bot.py): report-first operational/admin automation.
- [`scripts/seed-gateway-neighbor.sh`](../scripts/seed-gateway-neighbor.sh): Docker bridge neighbor refresh helper.
- [`scripts/backup-offsite.sh`](../scripts/backup-offsite.sh): local backup plus rclone, rsync, restic, or local-only sync helper.
- [`scripts/backup-state.sh`](../scripts/backup-state.sh): local Postgres/RabbitMQ/saved-state/env/config/TLS and private-ledger backup helper.
- [`docs/automatic-backups.md`](../docs/automatic-backups.md): coverage-checked manual/scheduled backups, cross-process deployment serialization, retries, retention, diagnostics, metrics, alerts, and production canary procedure.
- [`scripts/snapshot-audit-ledger.py`](../scripts/snapshot-audit-ledger.py): retrying consistent SQLite/key/anchor flight-recorder snapshot.
- [`scripts/restore-state.sh`](../scripts/restore-state.sh): disruptive restore helper with opt-in state, configuration, private-ledger, and TLS layers.
- [`scripts/restore-alert-inbox.sh`](../scripts/restore-alert-inbox.sh): hostname-gated, admin-only alert history restore with integrity preflight, private rollback copy, and automatic health rollback.
- [`scripts/verify-backup.sh`](../scripts/verify-backup.sh): structural plus HMAC/anchor backup verification.
- [`scripts/backup-restore-drill.py`](../scripts/backup-restore-drill.py): actual isolated PostgreSQL restore, Dune validation, round-trip dump proof, cleanup, and private receipt.
- [`scripts/install-backup-restore-drill-timer.sh`](../scripts/install-backup-restore-drill-timer.sh): hardened daily recovery-proof systemd timer installer.
- [`scripts/rabbitmq-restore-drill.py`](../scripts/rabbitmq-restore-drill.py): networkless copied-state recovery proof for both RabbitMQ brokers.
- [`scripts/install-rabbitmq-restore-drill-timer.sh`](../scripts/install-rabbitmq-restore-drill-timer.sh): hardened weekly RabbitMQ recovery-proof timer installer.
- [`scripts/operational-slo.py`](../scripts/operational-slo.py): reliability status, integrity/hash-chain verification, Prometheus exposition, and explicit fixture/external signal ingestion.
- [`scripts/capacity-intelligence.py`](../scripts/capacity-intelligence.py): retained capacity status, receipt integrity verification, Prometheus exposition, and controlled fixture ingestion.
- [`scripts/install-backup-offsite-timer.sh`](../scripts/install-backup-offsite-timer.sh): portable backup sync timer installer.
- [`scripts/package-manifest.sh`](../scripts/package-manifest.sh): publishable file manifest generator.
- [`.env.example`](../.env.example): documented settings template.

The hosting image rebuilds run daily for public components. Operators can schedule vendor-image qualification against their locally loaded game package. See the [security image build and qualification guide](../docs/runtime-security-images.md).

## Local security scanning

Run `./scripts/security-scan-local.sh` for local Semgrep CE and the Trivy scanners that fit this repository. The installed pre-commit hook runs Semgrep on staged source/config files only; Trivy runs on demand or in CI. This public repository also runs Semgrep CE in GitHub Actions on changes and weekly. See [security-scanning.md](../docs/security-scanning.md). Use `./scripts/update-security-tools.sh` to refresh local scanner data and the Trivy database.

[All guides](README.md) · [Back to DASH](../README.md)
