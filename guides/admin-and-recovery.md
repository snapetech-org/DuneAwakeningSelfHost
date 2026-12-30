[DASH](../README.md) / [Guides](README.md) / Admin and recovery

# Admin and recovery

- [Admin Panel](#admin-panel)
- [Operations And Recovery](#operations-and-recovery)
- [Backups, Replication, And Restore](#backups-replication-and-restore)
- [Networking And Ports](#networking-and-ports)
- [Automation And Host Services](#automation-and-host-services)
- [Public Static Site](#public-static-site)

## Admin Panel

Start:

```bash
docker compose --env-file .env up -d admin-panel
```

Open:

```text
http://127.0.0.1:${DUNE_ADMIN_HOST_PORT:-18080}/
```

If another process owns `18080`, set `DUNE_ADMIN_HOST_PORT=18081` in `.env`, include that host in `DUNE_ADMIN_ALLOWED_HOSTS`, and recreate only the admin panel.

The admin surface requires authentication by default. Set a high-entropy `DUNE_ADMIN_TOKEN`, enable named RBAC identities, or configure federated login; protected token requests send `X-Admin-Token`. An explicitly unlocked panel requires `DUNE_ADMIN_REQUIRE_TOKEN=false` and must remain confined to a trusted local boundary.

| Page | Purpose |
| --- | --- |
| Overview | Readiness metrics, health summary, Hagga Basin player map, map details, and player preview. |
| Ops | Restart planner, restart announcements, resource telemetry, map health, network checks, farm state, and partition state. |
| Infrastructure | Compose service/log control, manual/automatic backup lifecycle, isolated recovery proof and restore, reliability SLO/error-budget control room, database query/row/password tools, autoscaling, memory controls, candidate-bound game-update certification, and update/repair. |
| Backup Encryption | Verified recipient OpenPGP archives, ciphertext receipts, safe decrypt staging, encrypted-only rclone/rsync mode, and encrypted restic repositories. |
| World | Read-only guild/member, Landsraad term/task/reward/contribution, and aggregate storage views; Landsraad writes remain on Admin Actions. |
| Security | Host/origin checks, auth mode, mutation gates, allowlists, signed one-attempt blast-radius reviews, HMAC-sealed mutation flight recorder, and optional HMAC-bound two-person change approvals. |
| Federated Login | Provider-neutral OIDC or Discord OAuth code+PKCE login, explicit subject-to-local-RBAC mapping, signed HttpOnly sessions, logout, and owner-token recovery. |
| Runbook | Copy/paste operational commands for health, backups, restores, logs, profiling, and routing capture. |
| Command Console | Six reviewed native read-only diagnostics with no subprocess/shell/arguments, bounded timeout/output, redaction, operator RBAC, and receipt-only audit. |
| Players | Canonical online/offline roster, duplicate/orphan identity diagnostics, guarded cleanup/native deletion, player detail, account/controller/pawn context, currency, XP, inventory, and location views. |
| Moderation | Case workflow, enforced policy bans/unban, allowlist registry/policy, presence sessions, coarse heatmaps, normalized security signals, and enforcement receipts. |
| Base Creator | Read-only exact/recentered live-base export, snapping/yaw grid editor, reconstruction preview, JSON download, isolated visibility/rating gallery, fingerprint-bound native retirement into Dune's recoverable base-backup system, and guarded base pack-up cooldown inspection/reset. |
| Gameplay Presets | Nine curated worm/threat/storm/harvest/day/hydration/world profiles with exact preview, fixed allowlists, backup-first atomic apply, confined rollback, Landsraad-cycle enforcement, and manual guarded restart handoff. |
| Blueprints | Validated Solido list/export/import/delete/deduplicate workflow with rollback archives. |
| Care Packages | Reviewed manual and automatic first-online/returning-player presets, persisted eligibility/claims, retry controls, backups, and history. |
| Addons | SHA-pinned discovery, permission review, staging, lifecycle, quarantine, sandbox, and constrained bridge. |
| Bootstrap | Required-setting status, preflight, TLS generation, database initialization, and stack reconcile. |
| Settings | Selected `.env` and config edits with backups. |
| Admin Actions | Guarded runtime skill/water/kick/vehicle actions, persistent vehicle maintenance, Landsraad writes, currency/Solari/XP, augments, grants, keystones, stack edits, and deletion. |
| Admin Digests | Private operator summaries derived from existing presence and operations state. |
| Base Recovery Reminders | Durable account-to-native-BRT reminder records with add/replace/remove controls, restore proof, online state, and last-send status. |
| Vehicle Retirement | Preview-bound native multi-vehicle `VehicleRecovery` archival with stopped-map/offline-owner gates, full dump, private pre-action inventory snapshot, optional exact cargo-wipe confirmation, permission removal, and post-call proof. |
| Vehicle Recovery Reminders | Durable account-to-native-vehicle-recovery reminder records with per-session private whispers, restore proof, online state, and add/replace/remove controls. |
| Catalog | Content insertion evidence, typed knob dry-runs/writes, resource and progression inspection, event planning, economy bundle planning, and gated world/player/economy mutator families. |
| Discovery | Build/surface evidence plus retained, read-only revision drift against every pinned ecosystem peer repository. |

If the published local admin port accepts TCP but returns no HTTP bytes after a container recreate, refresh the observed Docker bridge neighbor entries:

```bash
./scripts/seed-gateway-neighbor.sh
curl -H 'Host: admin-panel:8080' http://127.0.0.1:${DUNE_ADMIN_HOST_PORT:-18080}/api/status
```

More detail: [`docs/admin-panel.md`](../docs/admin-panel.md), [`docs/player-identity-integrity.md`](../docs/player-identity-integrity.md), [`docs/admin-access-control.md`](../docs/admin-access-control.md), [`docs/change-approvals.md`](../docs/change-approvals.md), [`docs/federated-auth.md`](../docs/federated-auth.md), [`docs/infrastructure-console.md`](../docs/infrastructure-console.md), [`docs/restore-drills.md`](../docs/restore-drills.md), [`docs/operational-slo.md`](../docs/operational-slo.md), [`docs/backup-encryption.md`](../docs/backup-encryption.md), [`docs/command-console.md`](../docs/command-console.md), [`docs/world-console.md`](../docs/world-console.md), [`docs/player-progression-receipts.md`](../docs/player-progression-receipts.md), [`docs/care-packages.md`](../docs/care-packages.md), [`docs/community-rewards.md`](../docs/community-rewards.md), [`docs/moderation-history.md`](../docs/moderation-history.md), [`docs/base-creator.md`](../docs/base-creator.md), [`docs/gameplay-presets.md`](../docs/gameplay-presets.md), [`docs/character-cosmetics.md`](../docs/character-cosmetics.md), [`docs/outbound-webhooks.md`](../docs/outbound-webhooks.md), [`docs/admin-safe-content-api.md`](../docs/admin-safe-content-api.md), and [`CONTENT_INSERTION_SURFACES.md`](../CONTENT_INSERTION_SURFACES.md).

## Operations And Recovery

Common health checks:

```bash
./scripts/status.sh .env
COMPOSE_FILES='compose.yaml:compose.allmaps.yaml' ./scripts/rmq-health.sh .env
./scripts/verify-rmq-auth-path.sh
```

Recover the single survival target after dependency loss:

```bash
./scripts/recover-survival.sh .env
```

Recover a fixed-partition map with stale server ID state:

```bash
COMPOSE_FILES='compose.yaml:compose.allmaps.yaml' \
  ./scripts/recover-map.sh .env heighliner-dungeon 18
```

Run the watchdog interactively:

```bash
COMPOSE_FILES='compose.yaml:compose.allmaps.yaml' \
  ./scripts/watch-maps.sh .env
```

Install it as a host service:

```bash
./scripts/install-map-watchdog-service.sh .env
sudo systemctl enable --now dune-map-watchdog.service
```

Every scheduled restart/shutdown execution now produces a semantically and
cryptographically verified private receipt. Operations shows recent outcomes,
backup integrity, effective update policy, timings, and service recovery; see
[`docs/maintenance-intelligence.md`](../docs/maintenance-intelligence.md).

Operations also combines automatic backups, executing maintenance, recurring
events/map prewarming, and SLO maintenance exclusions into a deterministic
conflict-aware calendar. Critical collisions are rejected before persistence,
uncovered disruptive windows remain visible, and the shared operation lock
defers a due job before player disconnect or service control. See
[`docs/operations-calendar.md`](../docs/operations-calendar.md).

The same Operations page includes the durable on-call inbox. It separates
collector failure from source-alert state, provides authenticated refresh and
acknowledgement, and exposes label-free metrics plus collector/worker
meta-alerts. See [`docs/alert-inbox.md`](../docs/alert-inbox.md).

Detailed runbooks: [`docs/operations.md`](../docs/operations.md), [`docs/operations-calendar.md`](../docs/operations-calendar.md), [`docs/alert-inbox.md`](../docs/alert-inbox.md), [`docs/maintenance-updates.md`](../docs/maintenance-updates.md), and [`docs/troubleshooting.md`](../docs/troubleshooting.md).

## Backups, Replication, And Restore

Create a local stopped-world state backup:

```bash
make backup-dry-run ENV_FILE=.env
make backup-state ENV_FILE=.env
```

Local backups include Postgres, optional RabbitMQ/saved-state archives, the env file, config, RabbitMQ TLS material, and a manifest with the durable world identity.

Verify a backup structurally:

```bash
make verify-backup BACKUP_DIR=backups/<backup-id>
```

Prove the newest real PostgreSQL dump restores inside a disposable,
networkless, resource-bounded container:

```bash
./scripts/backup-restore-drill.py
./scripts/backup-restore-drill.py --status
./scripts/install-backup-restore-drill-timer.sh .env
```

The drill never connects to the live database. It verifies Dune tables and
native functions, reads core data, checks index/constraint validity, analyzes
the restored database, produces and lists a second round-trip dump, removes
the container, and writes a private hash-chained RPO/RTO receipt. See
[`docs/restore-drills.md`](../docs/restore-drills.md).

Prove both RabbitMQ backup layers boot from copied Mnesia state under their
original node identities in sequential, disposable no-network containers:

```bash
./scripts/rabbitmq-restore-drill.py
./scripts/rabbitmq-restore-drill.py --status
./scripts/install-rabbitmq-restore-drill-timer.sh .env
```

The drill publishes no ports, creates no network, mounts no live broker state,
records only name-free topology counts, requires verified cleanup, and writes
an HMAC-anchored private receipt chain. See
[`docs/rabbitmq-restore-drills.md`](../docs/rabbitmq-restore-drills.md).

Track reliability and error-budget burn instead of only current health:

```bash
make slo-status
make slo-verify
make slo-metrics
```

The retained control room measures database/control-plane/required-map
availability, backup RPO, PostgreSQL and dual-broker RabbitMQ recovery-proof
freshness, memory headroom, and admin authentication across five windows. It adds debounced incidents, immutable
hash-chained events, bounded planned maintenance, Prometheus alerts, and
transactionally consistent backup/restore of the ledger. See
[`docs/operational-slo.md`](../docs/operational-slo.md).

Measure and tune the resource/latency middle ground:

```bash
make capacity-status
make capacity-verify
make capacity-metrics
./scripts/configure-autoscaler-profile.sh .env adaptive --execute
```

The capacity model measures map-hours avoided versus a continuously running
farm, idle warm cost, productive running time, warm hits, cold revisits,
request-to-ready latency, and per-map revisit gaps. Recommendations remain
ineligible until minimum evidence thresholds are met and apply within a bounded
fraction without changing map modes. See
[`docs/capacity-intelligence.md`](../docs/capacity-intelligence.md).

Restore:

```bash
make restore-dry-run ENV_FILE=.env BACKUP_DIR=backups/<backup-id>
./scripts/restore-state.sh .env backups/<backup-id>
```

Optional local streaming standby:

```bash
COMPOSE_FILES=compose.yaml:compose.replica.yaml ./scripts/setup-postgres-replica.sh .env
```

Optional remote LAN standby and snapshots:

```bash
./scripts/install-postgres-lan-forwarder.sh .env
./scripts/install-remote-postgres-replica.sh .env replica.example.lan /srv/dune-postgres-replica
./scripts/install-replica-snapshot-timer.sh .env replica.example.lan /srv/dune-postgres-replica
./scripts/backup-layers-status.sh .env replica.example.lan /srv/dune-postgres-replica
```

Portable sync examples:

```bash
DUNE_BACKUP_OFFSITE_MODE=none ./scripts/backup-offsite.sh .env
DUNE_BACKUP_REMOTE_ENV=examples/backup/rclone-offsite.env ./scripts/backup-offsite.sh .env
DUNE_BACKUP_REMOTE_ENV=examples/backup/rsync-nas.env ./scripts/backup-offsite.sh .env
DUNE_BACKUP_REMOTE_ENV=examples/backup/restic.env ./scripts/backup-offsite.sh .env
```

Install a timer after the selected path works manually:

```bash
./scripts/install-backup-offsite-timer.sh .env examples/backup/rclone-offsite.env
```

More detail: [`docs/backup-strategy.md`](../docs/backup-strategy.md), [`docs/restore-drills.md`](../docs/restore-drills.md), and [`docs/postgres-replication.md`](../docs/postgres-replication.md).

## Networking And Ports

Forward only the client-facing ports needed for your layout.

| Layout | Public game UDP |
| --- | --- |
| Single `Survival_1` | `7777/udp` |
| Nine-map farm | `7777-7785/udp` |
| Full 30-partition warm pool | `7777-7810/udp` |
| Optional/observed full-pool IGW range | `7888-7918/udp` |

Live-client login also receives the game RabbitMQ endpoint from FLS before gameplay UDP starts. Forward the configured game RabbitMQ public TCP port:

```text
GAME_RMQ_PUBLIC_PORT tcp, default 31982/tcp
```

Gateway also declares a game RabbitMQ HTTP address to FLS with `GAME_RMQ_PUBLIC_HTTP_PORT`, default `15673/tcp`. The compose default still binds RabbitMQ management to `127.0.0.1` through `GAME_RMQ_HTTP_BIND_ADDRESS`; do not expose or forward this port unless a browser-ping experiment explicitly requires it and the security impact has been reviewed.

Do not forward Postgres, RabbitMQ management, admin panel, debug ports, local reverse proxies, or systemd automation endpoints.

For LAN players joining through the public listing, keep `EXTERNAL_ADDRESS` set to the public address and use LAN reflection/hairpin routing. Do not switch the advertised address between public and private during normal operation. See [`docs/lan-reflection.md`](../docs/lan-reflection.md).

## Automation And Host Services

DASH can install host systemd services and timers for operator workflows. Install these from the target checkout and `.env` so rendered units point at the correct paths.

The rendered full-farm service includes an orderly `ExecStop`; stopping the
unit or shutting down the host invokes the repository's world shutdown path.

```bash
make install-map-watchdog-service ENV_FILE=.env
make install-full-farm-service ENV_FILE=.env
make install-daily-maintenance-timer ENV_FILE=.env
make install-player-presence-announcer-service ENV_FILE=.env
make install-artificial-exchange-buyer-service ENV_FILE=.env
make install-artificial-exchange-populator-service ENV_FILE=.env
make install-swap-warm-service ENV_FILE=.env
```

The daily maintenance flow targets a 06:00 local restart with warning
announcements, stopped-world backup plus verification, certified staged-only
update admission, service recreate/start, post-start health checks, and a
signed outcome receipt. See [`docs/maintenance-updates.md`](../docs/maintenance-updates.md).

Paul/Admin automation is split across two scripts:

```bash
./scripts/admin-bot.py --once
./scripts/player-presence-announcer.py --once

# Persistent base-recovery reminder registry
./scripts/base-recovery-reminder.py add --account-id 5247 --backup-id 127 --totem-id 22323
./scripts/base-recovery-reminder.py list
./scripts/base-recovery-reminder.py check
./scripts/base-recovery-reminder.py remove --account-id 5247

# Preview/archive parked ornithopters through the native multi-vehicle recovery queue
./scripts/vehicle-retirement.py list --account-id 5247
./scripts/vehicle-retirement.py preview --account-id 5247 --vehicle-id 22279 --vehicle-id 22296

# Persistent parked-vehicle recovery reminder registry
./scripts/vehicle-recovery-reminder.py add --account-id 5247 --vehicle-id 22279 --vehicle-id 22296
./scripts/vehicle-recovery-reminder.py list
./scripts/vehicle-recovery-reminder.py check --account-id 5247
./scripts/vehicle-recovery-reminder.py remove --account-id 5247
```

`admin-bot.py` is report-first automation for backup freshness, map health, stuck transitions, audit/security digests, currency/base anomalies, and config drift. `player-presence-announcer.py` handles live join/leave and private/global player messaging. The base and vehicle reminder CLIs manage durable account-to-native-recovery registries used by the worker and Admin Digests; each configured record repeats once per detected login session until conservative restore proof is present. See [`docs/admin-bot.md`](../docs/admin-bot.md), [`docs/admin-panel.md`](../docs/admin-panel.md), [`docs/vehicle-recovery.md`](../docs/vehicle-recovery.md), and [`docs/private-chat-replies.md`](../docs/private-chat-replies.md).

## Public Static Site

The optional public site publishes static files only:

```text
/status.html
/players.json
/hagga-pois.json
/hagga-map.svg
/hagga-basin.webp
/deep-desert-map.svg
/deep-desert.webp
/directory-entry.json       # only when opt-in publication is enabled
/directory/index.html       # optional self-hosted federation UI
/directory/directory.json   # generated verified catalog
```

The renderer runs locally on the DASH host. The public web server does not need Docker, Postgres, RabbitMQ, `.env`, admin-token, or admin-panel access.

Linux install path:

```bash
sudo STATIC_DIR=/srv/dash-public-site \
  ENV_FILE=/etc/dune-public-site.env \
  DUNE_PUBLIC_SITE_USER="$USER" \
  ./public-site/scripts/install-dune-public-site.sh
```

Package a shareable static-site bundle:

```bash
make public-site-check
./public-site/scripts/package-dune-public-site.sh /tmp/dash-public-site.tar.gz
```

More detail: [`docs/public-static-site.md`](../docs/public-static-site.md).

To publish a signed entry or host a federated directory, follow
[`docs/federated-public-directory.md`](../docs/federated-public-directory.md). The
entry publisher is disabled by default; directory aggregation is a separate
hardened oneshot/timer and never needs Admin Panel or game-database access. Its
installer accepts repeated reviewed `--source` URLs, writes the exact manifest
atomically, and refuses to enable a shipped placeholder.

Optional GitLab CI jobs can validate, manually deploy, and observe the public static site and LAN admin panel from a protected home-lab runner. This is not the default install path; direct shell/systemd/Compose operation remains the normal path. See [`docs/public-static-site.md`](../docs/public-static-site.md) and [`docs/admin-panel.md`](../docs/admin-panel.md).

[All guides](README.md) · [Back to DASH](../README.md)
