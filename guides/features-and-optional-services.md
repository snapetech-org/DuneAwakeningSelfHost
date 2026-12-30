[DASH](../README.md) / [Guides](README.md) / Features and optional services

# Features and optional services

- [What DASH Includes](#what-dash-includes)
- [Ecosystem Feature Parity](#ecosystem-feature-parity)
- [Artificial Exchange](#artificial-exchange)

## What DASH Includes

- Compose topology for Postgres, admin RabbitMQ, game RabbitMQ, auth shim, text router, Gateway, Director, map services, and the admin panel.
- Minimal single-map startup for `Survival_1`.
- Expanded nine-map standing farm matching the current travel targets used by the Compose layout.
- Configurable 30-partition lifecycle through `compose.allmaps.yaml` and `scripts/start-full-warm-pool.sh`: minimum footprint, balanced adaptive retention, full warm, or custom per-map policy.
- Guarded additional `Survival_1` Sietch dimensions (up to 64 total), with
  per-partition display/password settings, isolated saved-data volumes,
  topology reconciliation, and all-farm lifecycle integration.
- Recovery helpers for dependency loss and stale fixed-partition server IDs.
- Host-level map watchdog service for unattended recovery.
- LAN/VPN admin panel with Overview, Ops, Infrastructure, World, Security, Runbook, Players, Cosmetics, Blueprints, Care Packages, Addons, Bootstrap, Settings, Admin Actions, Admin Digests (including persistent Base and Vehicle Recovery Reminders), Catalog, and Discovery surfaces.
- Browser service/log control, verified manual and automatic backup lifecycle, certified daily maintenance that revalidates an exact staged update before player disruption, requires a newly verified stopped-world backup before apply, restores the current build on proof/update failure, and emits a signed stage-by-stage outcome, daily no-network PostgreSQL restore proof with hash-chained RPO/RTO receipts, time-weighted SLOs/error budgets and immutable incident history, HMAC-sealed file/container desired-state attestation, tamper-evident operational change intelligence with non-causal incident correlation, deterministic evidence-linked response plans, portable signed escalation capsules, layered disaster restore, bounded database query/row/password controls, dual-cadence dynamic map autoscaling with three-second incremental Director detection, immediate demand promotion, and lower-frequency full Docker/player reconciliation, retained capacity intelligence with evidence-driven adaptive retention and p95-based just-in-time warm scheduling, map-scoped live memory balancing, and retained Prometheus metrics.
- Staged game-build acquisition and exact candidate-bound update certification
  with recovery/configuration/health gates, expiring HMAC receipts, candidate
  drift invalidation, fail-closed browser apply enforcement, and constant-I/O
  Docker manifest inspection that skips multi-gigabyte image layers.
- Cache-aware, host-local CPU-affinity generation with guarded no-restart live application, Compose persistence, and rollback.
- Optional swap-warm idle policy: keeps chosen dynamic maps running continuously and reclaims their idle memory via cgroup `memory.high` into swap instead of stopping the container, trading a full cold Unreal Engine boot for a bounded page-in on demand. Off by default; see [`docs/swap-warm-maps.md`](../docs/swap-warm-maps.md).
- Backup-first Linux sysctl/THP/NIC-ring/IRQ tuning that preserves larger existing network maxima and never restarts Docker.
- Live inventory slot-integrity audit plus hostname-, backup-, capacity-, and transaction-gated no-delete conflict repair.
- Guarded admin writes for currency, Solari, XP, skills, water, kick/kick-all, vehicle spawn/repair/refuel, Landsraad rewards/contributions, blueprints, augments, items, offline transaction-verified stack/quality edits, care packages, and catalog workflows.
- Searchable character cosmetics/skins with an independently observed 391-ID catalog, optional local-pak catalog generation, exact catalog-confined add/remove, customization-only bulk unlock, Offline row locking, automatic database backups, compare-and-swap verification, private receipts, and guarded rollback.
- Canonical post-1.5 player identity handling with duplicate/orphan diagnostics, newest-valid-row roster/detail/action resolution, fingerprint-bound orphan cleanup, and offline backup-first native character deletion with advisory/row locks, exact target confirmation, post-write proof, private receipts, and critical change governance.
- Native offline player life-state recovery for `Dead`, `DeadByCoriolis`, and `DeadBySandworm`: exact-state preview fingerprints, dual Offline predicates, full backup, advisory/row locks, shipped pawn/life-state functions, post-write verification, private receipts, no restart, and a rolled-back semantic proof inside the networkless PostgreSQL restore drill; see [`docs/offline-player-life-state-recovery.md`](../docs/offline-player-life-state-recovery.md).
- Native offline player teleport: exact account/pawn/target preview fingerprints, dual Offline predicates, bounded finite coordinates, full backup, advisory/player/pawn/partition locks, the shipped move function, transform readback, private receipts, no restart, and a rolled-back semantic proof inside the networkless PostgreSQL restore drill; see [`docs/offline-player-teleport.md`](../docs/offline-player-teleport.md).
- Native portable character backup/restore: private SHA-256 transfer snapshots, dual Offline checks, patch binding, authenticated list/download/delete, exact restore fingerprints, a full database dump before destructive native import, advisory/account/state/actor locks, narrow orphan cleanup, post-import identity verification, private receipts, no restart, and a rolled-back export/import proof inside the networkless PostgreSQL restore drill; see [`docs/character-backups.md`](../docs/character-backups.md).
- In-game offline `&teleport` parity without a safety bypass: chat performs an immediate loopback Admin preview and submits only its exact fingerprint/confirmation; dashboard RBAC, dual control, gates, backup, locks, native readback, audit, and receipt policy remain authoritative, and FLS identity is omitted from chat results.
- One case-insensitive item/schematic/patent catalog shared by browsing and grant metadata, with deterministic rich-row deduplication, group/category/kind facets, tier/name ordering, and progressive access to the complete catalog.
- Permissioned Discord adapter routes: read/ops remain role-scoped, community writes are identity-bound and narrowly typed, and generic admin/broadcast writes remain blocked; community UI addons use a SHA-pinned permission-review lifecycle.
- First-party dependency-free Discord Gateway bot with seven groups and 37 guild-scoped `/dune` subcommands, channel restrictions, ephemeral responses, role propagation, and a hardened credential-waiting systemd service.
- Named hashed-token admin identities with explicit route capabilities and the original owner token retained as a recovery credential.
- Optional four-eyes change control for governed critical/high/standard mutations: distinct named requester/approver identities, target-capability rechecks, exact secret-preserving body HMACs, redacted review, 60–3,600-second expiry, atomic one-attempt consumption, tamper-evident request/state/event ledgers, dashboard workflow, and label-free integrity metrics.
- Fail-closed mutation flight recorder with complete-chain verification before privileged dispatch, canonical secret-free request digests, correlated admission/completion receipts, HMAC-chained events, a separately authenticated tail-deletion anchor, request-ID response headers, governed append-only reconciliation for investigated incomplete requests, dashboard evidence, and label-free alerts.
- Default-on blast-radius change contracts for every governed high-impact write: exact operator/route/capability/body binding, current-policy signatures, short expiry, backup/reversibility/restart/player/map impact, enforced browser review, fail-closed API admission, audit correlation, and label-free metrics.
- Signed, filtered outbound audit-event delivery for generic HTTPS receivers and Discord webhooks, with asynchronous bounded retries, recursive redaction, redirect refusal, and secret-free delivery records.
- An isolated community-credit economy with one-time Discord account linking, immutable hash-chained ledger, atomic shop/kit stock and orders, playtime/vote/manual-payment accrual, movement-verified scaled session airdrops, daily streaks, weekly active-time thresholds, append-only engagement claims, versioned reward tracks, offline delivery receipts, and failure refunds.
- Persistent one-time/recurring event automation with safe announcement, non-executing restart-plan, and guarded map-prewarm primitives, dry-run mutation proposals, manual run/cancel, and a bounded execution ledger.
- Reproducible backend item-grant helper with dry-run, explicit confirmation, and reviewed display-name labels such as `Complex Machinery` -> `T2MachineComponent`.
- Restart announcements, restart planner hooks, chat-command bridge, player-presence announcer, persistent per-account base/vehicle-recovery reminders, preview-bound native parked-vehicle retirement with private cargo snapshots, and admin-bot monitoring.
- Private whisper replies for admin chat commands, auction confirmations, player-presence messages, and admin-only digests through the verified `chat.whispers` route.
- Chat spam protection with repeat-message detection, public action announcements, and a blocked-by-default kick backend.
- Verified targeted network-timeout teleport research: a scoped `UNetConnection` timeout plus the shipped offline move helper moved a test player, and reconnect loaded the moved pawn. This is a working teleport mechanism, not a soft disconnect; see `docs/soft-disconnect-teleport.md`.
- Player-presence automation for first-time welcomes, returning-player welcome-backs, leaves, first-seen private messages, Hagga/Deep Desert milestones, base-cap reminders, reconnect help, restart warnings, map-health notices, population digests, incident notices, starter Base Reconstruction Tool grants, and Vermilius Gap celebration.
- Coverage-declared manual and automatic full backups with a shared host/container deployment lock, complete enabled-store snapshots, bounded verification retry, short failure retry, diagnostic retention, schedule-only retention, metrics/alerts, and signed-briefing posture; hardened disposable PostgreSQL and dual-broker RabbitMQ recovery drills, restore helpers, optional streaming Postgres replica, optional remote replica snapshots, and portable offsite/onsite sync examples.
- Optional public static site package with status, settings, player list, Hagga Basin map, an opt-in Ed25519-signed public descriptor, and a self-hosted federated server directory whose browser re-verifies every listing.
- Authenticated feature-readiness control center that separates disabled, partial, blocked, degraded, external-credential, pending-canary, and proven-ready states using live gates, artifacts, services, dependencies, and runtime probes without returning secret values; deduplicated state changes enter an append-only HMAC transition ledger with deployment correlation, regression/recovery history, backup verification, metrics, and alerts.
- Isolated Proof Autopilot that keeps Community, Creator/Modding, and public-IP signed lifecycle evidence current before expiry or after bound-input drift, with serialized execution, exponential retry, dashboard/API state, backup verification, metrics, and alerts—without touching maps, players, providers, or clients.
- Signed Operator Briefing that reduces readiness, governance, SLO, drift, deployment, backup, recovery, capacity, credential, canary, and update evidence to one change-aware priority queue on Overview, with immediate event invalidation, debounced wakeups, a 15-second changed-state anti-storm interval, truthful pending-state UI, HMAC receipts, retained deltas, verified backups, label-free alerts, and no automatic execution.
- Signed, input-bound Creator/Modding lifecycle proof that exercises the real
  base, gallery, retirement-guard, preset rollback, Landsraad, cosmetics, and
  addon paths entirely against disposable state and expires on input drift.
- Artificial Exchange as a first-class economy feature: reviewed price catalog, artificial buyer, validated seller settlement, optional buyer funding, controlled seeded listings, readiness checks, smoke tests, admin-panel controls, optional systemd services, and watchdog timer.
- Publication and validation guardrails for keeping local state and secrets out of shared artifacts.
- Receipt-bound, transactional deployment for reviewed Windows client loader,
  Lua, and additive Pak artifacts, with confined paths, build/source/target
  checksums, fail-closed manifests, installed-file/backup verification, and
  retryable drift-safe rollback plus a whole-state audit; the verified Windows
  archive includes the manager, runbook, current canary evidence, and test
  receipts.
- Immutable commit/SHA-256 release installation with atomic activation,
  persistent state, no-restart rollback, and malicious-archive preflight;
  clean-host Ansible, secret-free cloud-init, token-authenticated Proxmox,
  constrained Pelican/Pterodactyl remote control, and fenced active/passive VIP
  packaging.
- Strict remote SSH profiles with loopback tunnels and verified two-phase key
  rotation; a stable named-tunnel Admin pattern layered behind deny-by-default
  edge identity/MFA plus DASH RBAC/OIDC and Host/Origin enforcement;
  privacy-bounded on-demand conntrack peer diagnostics; and a
  searchable, binary-hash-bound 7,028-entry console catalogue alongside the
  2,242-key shipped INI index.
- Transactional client loader, sidecar, Lua runtime, and confined Pak-overlay
  deployment with non-mutating plans, shipping-executable checksums,
  pre-change backups, private manifests, atomic installation, verification,
  collision detection, and drift-safe rollback. Direct Steam mutation remains
  an explicitly authorized canary step.

## Ecosystem Feature Parity

DASH maintains an evidence-backed aggregate comparison against the credible
Dune: Awakening self-hosting, dashboard, deployment, administration, economy,
community, and modding-tool ecosystem. The current catalogue covers the
official Funcom baseline, AMP, Red-Blink, Arrakis Command Nexus, dune-admin,
AlphaNine Dune Suite, Sietch Console, Easy Dune Admin, Dune Dedicated Server
Manager, DST, the active community dashboards, Linux/KVM/Proxmox/Pelican
deployment projects, Discord/economy/airdrop tools, Wormageddon, and the base
designer/gallery.

The Red-Blink-specific tranche and the feasible aggregate ecosystem parity
build are complete through Red-Blink `v1.3.59` (`7ae3e7738897`). Guarded inventory
repair, multi-user local RBAC, host/CPU tuning, signed outbound events,
recurring event execution, the first-party Discord bot, community rewards/shop,
OIDC/Discord federated login, base creator, encrypted backup archives, bounded
diagnostics, gameplay presets, guarded cosmetics administration, recoverable
base retirement, guarded base pack-up cooldown reset, and alternate
deployment packaging are implemented. Discord and federated login still need
operator application credentials for external canaries. Client loader/Pak
deployment remains separately authorization-gated, and self-host voice remains
blocked on the proprietary Funcom-compatible Tencent GME contract rather than
a missing peer implementation.

Parity activation is auditable rather than inferred from a large `.env`: the
Infrastructure page evaluates every parity-activator gate alongside required
credential presence, artifacts, services, dependencies, runtime probes, and
explicit canary state. See
[`docs/feature-readiness.md`](../docs/feature-readiness.md).

Credential posture is equally explicit. The Security page evaluates 19
activation-aware credential contracts for presence, placeholders, private
permissions, minimum material, declared consumers, observed rotation age, and
newest-backup coverage without returning values or fingerprints. Keyed material
changes are sealed into an append-only HMAC history, and full backups now carry
both that history and the previously omitted two-person approval ledger/key.
See [`docs/credential-lifecycle.md`](../docs/credential-lifecycle.md).

Red-Blink's centralized public-directory outcome is also covered. DASH publishes
short-lived, privacy-bounded descriptors signed by a per-server Ed25519 key and
builds a static pull-federated catalog with bounded parallel collection, DNS
pinning, redirect refusal, duplicate-identity rejection, and failure isolation.
The public browser independently checks each schema, digest, identity,
signature, and expiry before rendering; personalized cross-origin latency scans
run only after an explicit visitor action. No vendor account, shared directory
secret, inbound registration API, or public control-plane access is required.

Beyond the pinned peers, DASH also retains map-hours saved, idle warm cost,
warm/cold revisit outcomes, demand-to-ready cold-start distributions,
observation coverage, and per-map retention recommendations. The adaptive mode
can apply only evidence-qualified recommendations, moves gradually, preserves
map modes and pressure budgets, and writes tamper-evident receipts.

DASH also learns when maintenance is least disruptive. Zero-inclusive,
identity-free population buckets rank exact future windows, quantify expected
player-minutes and p95 peak impact against the fixed `06:00` baseline, expose
learning instead of pretending sparse evidence is certainty, and load the
selected timestamp into the existing backup/readiness/announcement-governed
restart planner. See
[`docs/player-impact-maintenance.md`](../docs/player-impact-maintenance.md).

DASH also continuously compares the repository's operational configuration and
Compose runtime with an operator-reviewed, HMAC-sealed desired state. It keeps
immutable baseline history, retained drift ownership/resolution, signed
observations, a chained audit ledger, private metrics, SLO integration, and
backup-bound key verification without exporting file contents or runtime
secrets.

Its Change Intelligence timeline goes another step beyond peer dashboards: it
HMAC-chains redacted operator/system events and ranks temporally correlated
changes when an SLO incident or desired-state finding opens. Evidence capsules
include preceding changes and bounded response history while explicitly
refusing to present correlation as proof of root cause. Every capsule now also
compiles an immutable policy- and input-digested response plan for the exact SLO
or drift contract. Plans separate verified facts from operator work, link only
to bounded diagnostics and existing guarded recovery surfaces, execute nothing
automatically, and remain verifiable inside portable signed escalation
artifacts and matching-key backups.
Before any governed high-impact write, DASH compiles a signed blast-radius
contract for the exact request. The operator sees backup requirements,
reversibility, restart and map-lifecycle exposure, player disruption, scopes,
warnings, and existing safeguards before dispatch. The server rejects missing,
expired, stale-body, wrong-operator, wrong-route, wrong-capability, or
old-policy contracts; Admin Panel restarts invalidate outstanding reviews.
Operators can rehearse a plan without disruption: DASH runs only fixed
read-only diagnostics, validates current recovery capabilities and gates,
discards diagnostic output after hashing it, executes no recovery, and appends
the readiness receipt to the incident's HMAC evidence chain.
They can also certify the complete response policy in one action. Shared
diagnostics run once, every runbook and guarded recovery contract is scored,
exact capability/gate/confirmation gaps are displayed, and the global
tamper-evident receipt becomes part of every subsequent signed incident capsule.

DASH now closes the deployment loop as well. An assured change window binds an
exact commit and staged file manifest to verified pre/post backups, a private
source rollback archive, every game-map container identity/start time, desired
state, complete response readiness, converged SLO/change health, and Prometheus
evidence. It deploys
only the control plane through the normal tested path, fails on any unplanned
map recreation/restart or stale health proof, and emits a semantically verified
HMAC receipt that the final backup must contain.
Finalization requires multiple consecutive healthy collector samples, so an
admin restart cannot turn a transient stale sample into a failed receipt.

The signed proof layer is self-maintaining as well. Canary Autopilot derives
work from the three authoritative receipt verifiers, refreshes only disposable
Community, Creator/Modding, and public-IP proofs before expiry or immediately
after input drift, serializes runs, and applies bounded exponential backoff.
Its scheduler state, API, Infrastructure card, readiness row, backup verifier,
label-free metrics, and alerts expose every decision without claiming scheduler
metadata as proof. See [`docs/canary-autopilot.md`](../docs/canary-autopilot.md).

The same evidence now has a single operator-facing synthesis. The Overview
briefing scores 18 authoritative sources, separates critical/warning/provider
follow-ups, links each action to its existing control surface, and retains only
meaningful categorical changes in signed private receipts. It cannot execute a
recommendation or touch maps, players, providers, or clients. See
[`docs/operations-briefing.md`](../docs/operations-briefing.md).

DASH also has one conflict-aware operational horizon instead of isolated
scheduler screens. Automatic backups, executing maintenance, recurring events,
map prewarming, and SLO exclusions are normalized into deterministic windows;
critical overlaps block maintenance admission, uncovered disruptive work is
flagged, and the complete disruptive runtime defers behind the same
cross-process lock as backups and assured deployments. See
[`docs/operations-calendar.md`](../docs/operations-calendar.md).

Prometheus alerts now reach an operator instead of ending at a rules page. The
Operations inbox continuously imports the authoritative active set, retains
deduplicated pending/firing/resolved/re-fire generations, attributes
acknowledgement without silencing the source, and emits only state transitions
through the existing signed webhook path. Failed polls resolve nothing, and
the SQLite history is included in verified backups. See
[`docs/alert-inbox.md`](../docs/alert-inbox.md).

The aggregate ecosystem audit is now continuously checked against its own
primary-source pins. Discovery shows current, drifted, and unreachable peers;
the retained watcher isolates failures, wakes the signed briefing on regression
or recovery, survives verified backup/restore, and exports label-free alerts.
It never writes upstream or updates an audit pin automatically. See
[`docs/peer-watch.md`](../docs/peer-watch.md).

Game-build upgrades now have their own candidate-bound safety gate. DASH binds
the exact Steam build and Funcom image tag to a verified backup, isolated
PostgreSQL restore proof, authenticated dual-broker RabbitMQ recovery proof,
Compose/Coriolis/post-start hooks, desired state, SLO/change
integrity, fleet readiness, deployment assurance, and online-player state.
The signed receipt expires and invalidates on candidate drift; browser update
execution fails closed without a current receipt. Certification itself runs no
update, restart, or game mutation. Package identity reads at most the first and
last 16 MiB of each uncompressed Docker-save tar, validates the manifest header,
and seeks directly to bounded JSON instead of streaming image-layer payloads.
Recovery gating verifies the newest atomic manifest/config/direct-dump backup,
never an aggregate maintenance-history parent or loose admin dump directory.
Label-free Prometheus latency budgets and dashboard timings make regressions in
that evidence path visible before an update window.

See [`docs/ecosystem-feature-parity-audit.md`](../docs/ecosystem-feature-parity-audit.md)
for the pinned peer list, full capability matrix, confidence levels, exclusions,
and implementation order. See
[`docs/red-blink-feature-parity-audit.md`](../docs/red-blink-feature-parity-audit.md)
for the completed source-level Red-Blink comparison.

## Artificial Exchange

Artificial Exchange is DASH's operator-controlled Exchange liquidity layer for
small or private self-hosts. It is now a first-class economy feature, not a
throwaway helper. It is built around a reviewed catalog, a conservative
artificial buyer, validated seller settlement, optional buyer funding, and an
operator-owned seeded-listing populator. Confidence: high for catalog building,
dry-run buyer scans, buyer execution on reviewed rows, validated seller Solari
settlement, and the current game-derived Exchange category map; moderate for
broad live seeding because seeded listings are immediately visible in the player
market.

The feature has two independent market roles:

- Buyer: stays active as a systemd loop, scans every 60–120 seconds with a new random delay, skips NPC/populator-owned orders, enforces catalog eligibility, max buy prices, blocked sellers, daily global/seller/template caps, and independently samples eligible player listings using the 10%/25%/50% low/medium/high liquidity probabilities before calling native fulfill. These probabilities govern attempts; a native fulfill failure is not counted as a purchase.
- The buyer controller must be a separate Exchange identity from the populator owner. Native Exchange counts every active order owned by the controller toward its order-slot limit; reusing the populator owner makes seeded stock consume the buyer's capacity and causes native fulfill to return `item_id=0` without buying.
- Seller/populator: optionally posts DASH/Admin-owned `is_npc_order=true` listings from reviewed, validated, category-mapped catalog rows. Keep it stopped unless you intentionally want operator-seeded stock in the Exchange.

Seller settlement is separate from both roles. Completed player-sale claims are inspected and can be claimed through a validated direct transaction that credits exactly the completed Solari value and deletes only the matched claim row. The unsafe native Solaris retrieve function is not used.

Seeded listings use Exchange-specific category masks, not generic item tags.
DASH derives those masks from the local game GUI category assets and observed
client/server category refresh writes, then reconciles the reviewed catalog
before seeding. This prevents failure modes such as consumables, manifests,
resources, or weapon parts appearing under unrelated Augments buckets.

Populator pricing is category-aware. Consumables and common materials stay
obtainable, refined/components remain meaningful, and weapons/armor/vehicles
are intentionally more rewarding. Rows with a public dune.exchange spike and a
known `game_file_price` are damped with a geometric-mean anchor so individual
market oddities, such as Spice Melange, do not distort the whole economy.
Quantity policy is category-aware too: consumables, resources, fuel, and ammo
seed as multiple full-stack listings, while weapons, armor, vehicles,
schematics, tools, contracts, patents, and other singleton items seed as
individual listings toward per-category targets. Stackable orders use stack
size `100`, but the Exchange order price is not multiplied by stack size; it
remains the normal listing price used by the native Exchange path.

Current broad-population profile targets at least `4000` seeded orders with a
hard ceiling of `20000`. The verified seed has `5432` live orders across `50`
categories, `1176` templates, and no dry-run additions left under the configured
category targets. The audit report is written to
`backups/admin-panel/artificial-exchange/market-category-audit.json`. Confidence:
high for category placement in the current catalog; moderate for long-term
price balance.

Unique Schematics use the game UI parent mask `0x07000000` at depth `2` so the
client's Unique Schematics filter can see them, while the catalog retains their
logical subcategories for balancing. Augments are protected: no non-augment row
is allowed into Augment masks, and trusted standalone augment/customization
source rows are not currently present.

Run the smoke check before enabling live purchase, funding, auto-claim, or populator apply gates:

```bash
make artificial-exchange-smoke
```

Build or refresh the reviewed catalog, then inspect readiness and the current settlement queue:

```bash
python3 scripts/import-exchange-category-map.py
python3 scripts/build-exchange-catalog.py
python3 scripts/artificial-exchange-bot.py --check-ready
python3 scripts/artificial-exchange-bot.py --settlement-report
```

Run the buyer safely before applying purchases:

```bash
python3 scripts/artificial-exchange-bot.py --dry-run --report-skips 100
```

Live buyer execution requires `DUNE_ARTIFICIAL_EXCHANGE_DRY_RUN=false`,
`DUNE_ARTIFICIAL_EXCHANGE_PURCHASES_ENABLED=true`, a configured
`DUNE_ARTIFICIAL_EXCHANGE_BUYER_CONTROLLER_ID`, and confirmation
`RUN ARTIFICIAL EXCHANGE`.

One-shot market seeding from the reviewed catalog:

```bash
DUNE_ARTIFICIAL_EXCHANGE_SCAN_LIMIT=25000 \
DUNE_ARTIFICIAL_EXCHANGE_POPULATOR_TARGET_MIN_ORDERS=4000 \
DUNE_ARTIFICIAL_EXCHANGE_POPULATOR_TARGET_MAX_ORDERS=20000 \
DUNE_ARTIFICIAL_EXCHANGE_POPULATOR_HARD_MAX_ORDERS=20000 \
DUNE_ARTIFICIAL_EXCHANGE_POPULATOR_USE_CATEGORY_TARGETS=true \
DUNE_ARTIFICIAL_EXCHANGE_POPULATOR_MIN_TIER=0 \
DUNE_ARTIFICIAL_EXCHANGE_POPULATOR_MIN_QUALITY_LEVEL=1 \
DUNE_ARTIFICIAL_EXCHANGE_POPULATOR_MIN_BASELINE_PRICE=1 \
DUNE_ARTIFICIAL_EXCHANGE_POPULATOR_MIN_PRICE_SPAN=200 \
DUNE_ARTIFICIAL_EXCHANGE_POPULATOR_MAX_PER_TEMPLATE_PER_CATEGORY=8 \
DUNE_ARTIFICIAL_EXCHANGE_POPULATOR_STACKABLE_TARGET_ORDERS=13 \
DUNE_ARTIFICIAL_EXCHANGE_POPULATOR_SINGLETON_CATEGORY_TARGET_ORDERS=125 \
DUNE_ARTIFICIAL_EXCHANGE_POPULATOR_FULL_STACK_SIZE=100 \
  python3 scripts/artificial-exchange-bot.py \
  --populate-all-once \
  --catalog backups/admin-panel/artificial-exchange/catalog.json \
  --apply \
  --populator-owner-id <dash-admin-controller-id> \
  --populator-source-inventory-id <source-inventory-id> \
  --confirm "POPULATE ARTIFICIAL EXCHANGE"
```

Emergency purge of one seeded Exchange:

```bash
ts=$(date -u +%Y%m%dT%H%M%SZ)
docker compose --env-file .env -f compose.yaml exec -T postgres \
  psql -U dune -d dune_sb_1_4_0_0 -Atc \
  "copy (select row_to_json(o) from dune.dune_exchange_orders o where exchange_id=2 order by id) to stdout" \
  > "backups/admin-panel/artificial-exchange/live-runs/${ts}-before-exchange-purge.json"

docker compose --env-file .env -f compose.yaml exec -T postgres \
  psql -U dune -d dune_sb_1_4_0_0 -v ON_ERROR_STOP=1 -Atc \
  "delete from dune.dune_exchange_sell_orders s using dune.dune_exchange_orders o where s.order_id=o.id and o.exchange_id=2;
   delete from dune.dune_exchange_orders where exchange_id=2;
   select count(*) from dune.dune_exchange_orders where exchange_id=2;"
```

Install services after `.env` gates and buyer/populator owner IDs are configured:

```bash
make install-artificial-exchange-buyer-service ENV_FILE=.env
make install-artificial-exchange-populator-service ENV_FILE=.env
make install-artificial-exchange-watchdog-timer ENV_FILE=.env
```

The admin panel exposes the same workflow under `Settings -> Artificial Exchange`: catalog rebuild, readiness, buyer dry-run, settlement report, populator validation, service install/status/start/stop/restart, watchdog actions, and the relevant `.env` gates. More detail: [`docs/artificial-exchange.md`](../docs/artificial-exchange.md).

[All guides](README.md) · [Back to DASH](../README.md)
