# DuneAwakeningSelfHost (DASH)

<p align="center">
  <a href="https://github.com/snapetech-org/DuneAwakeningSelfHost/actions/workflows/release.yml"><img src="https://github.com/snapetech-org/DuneAwakeningSelfHost/actions/workflows/release.yml/badge.svg" alt="Release build status"></a>
  <a href="https://github.com/snapetech-org/DuneAwakeningSelfHost/releases/latest"><img src="https://img.shields.io/github/v/release/snapetech-org/DuneAwakeningSelfHost?sort=date&amp;label=version&amp;color=007ec6" alt="Latest release"></a>
  <a href="compose.yaml"><img src="https://img.shields.io/badge/docker-compose-007ec6?logo=docker&amp;logoColor=white" alt="docker compose"></a>
  <br>
  <a href="https://github.com/snapetech-org/DuneAwakeningSelfHost/releases/latest"><img src="https://img.shields.io/badge/Linux-x86--64-32699b?logo=linux&amp;logoColor=white" alt="Linux x86-64"></a>
  <a href="packaging/ansible/"><img src="https://img.shields.io/badge/Ansible-playbooks-32699b?logo=ansible&amp;logoColor=white" alt="Ansible playbooks"></a>
  <a href="packaging/cloud-init/"><img src="https://img.shields.io/badge/cloud--init-templates-007ec6" alt="cloud-init templates"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-de5a32" alt="license MIT"></a>
  <a href="https://github.com/snapetech-org/DuneAwakeningSelfHost/issues"><img src="https://img.shields.io/badge/support-issues-5865F2?logo=github&amp;logoColor=white" alt="support issues"></a>
</p>

DASH is a Linux/Docker Compose operations harness for the official Steam-installed **Dune: Awakening Self-Hosted Server** package.

Support DASH development through [PayPal](https://www.paypal.com/donate/?business=donations%40snape.tech) or [Ko-fi](https://ko-fi.com/snapetech).

It turns Funcom's self-host stack into a reproducible local layout with Compose services, startup and recovery scripts, a LAN/VPN admin panel, backup tooling, optional Postgres replication, warm-pool map startup, restart automation, player/admin utilities, and a public static site package that does not expose private control surfaces.

This repository does **not** contain, mirror, or license Funcom server binaries, container images, Steam package files, game assets, live server data, or secrets.

Always compare your `.env` image pin with the Steam package installed on your host.

> Use the official game server package. Keep administrative endpoints and backup credentials private. The public site is for status information.

[Choose a deployment](guides/server-deployment.md#choose-your-path) · [Install](docs/setup.md) · [Releases](https://github.com/snapetech-org/DuneAwakeningSelfHost/releases) · [Operations](guides/admin-and-recovery.md#operations-and-recovery) · [Manual](guides/maintenance-and-manual.md#full-manual) · [Security](guides/server-deployment.md#security-posture) · [All guides](guides/README.md)

![DASH administrator overview with server and service status](docs/assets/admin-overview.png)

## Bring up one map first

Use [host setup](docs/setup.md) to check the official Steam package, storage and image pins. Keep the admin panel on a LAN or VPN. Run the identity and environment checks before initializing the database. A single-map test gives you a way to check a client connection and world persistence before adding more partitions.

| Stage | What to verify | Guide |
| --- | --- | --- |
| Fresh Linux host | Required tools, package version and environment | [Requirements](guides/server-deployment.md#requirements) · [Quick start](guides/server-deployment.md#quick-start) |
| Expand capacity | Map pool, host resources and startup behaviour | [Deployment paths](guides/server-deployment.md#install-and-deployment-paths) · [Feature overview](guides/features-and-optional-services.md#what-dash-includes) |
| Give an operator access | Permissions, network boundary and action history | [Admin panel](docs/admin-panel.md) · [Remote access](docs/remote-admin-access.md) |
| Protect the world | Backup schedule, encryption and a test restore | [Backup strategy](docs/backup-strategy.md) · [Recovery](guides/admin-and-recovery.md#operations-and-recovery) |
| Publish status | Public information and private control routes | [Static site](guides/admin-and-recovery.md#public-static-site) · [Network ports](guides/admin-and-recovery.md#networking-and-ports) |

[Operations screen](docs/assets/admin-ops.png) · [More screenshots](guides/maintenance-and-manual.md#screenshots)

## Upgrade a running server

Make a restorable copy of the world, database and local settings before changing the image. Compare the [release notes](docs/releases.md) with the installed Steam package. Check the [configuration map](guides/configuration-reference.md#configuration-map) for changed variables, then verify the same map after restarting.

For a failed start, work through [troubleshooting](docs/troubleshooting.md) before enabling replication or automatic recovery. The [full manual](guides/maintenance-and-manual.md#full-manual) covers optional services, game settings and validation. Treat the [feature comparison](guides/features-and-optional-services.md#ecosystem-feature-parity) as a description of scope. Use the [release record](guides/server-deployment.md#releases) to identify packaged components.

<a id="contents"></a>

## Guides

<a id="adaptive-or-full-30-partition-map-pool"></a><a id="choose-your-path"></a><a id="expanded-nine-map-standing-farm"></a><a id="immutable-clean-host-release"></a><a id="install-and-deployment-paths"></a><a id="minimal-single-map-test"></a><a id="optional-backup-sync"></a><a id="optional-host-services"></a><a id="optional-postgres-replica"></a><a id="optional-public-static-site"></a><a id="quick-start"></a><a id="releases"></a><a id="requirements"></a><a id="security-posture"></a><a id="what-dash-does-not-include"></a>

**[Server deployment](guides/server-deployment.md)**

<a id="admin-panel"></a><a id="automation-and-host-services"></a><a id="backups-replication-and-restore"></a><a id="networking-and-ports"></a><a id="operations-and-recovery"></a><a id="public-static-site"></a>

**[Admin and recovery](guides/admin-and-recovery.md)**

<a id="artificial-exchange"></a><a id="ecosystem-feature-parity"></a><a id="what-dash-includes"></a>

**[Features and optional services](guides/features-and-optional-services.md)**

<a id="admin-access-and-mutation-safety"></a><a id="backup-and-recovery-proof"></a><a id="bootstrap-community-integrations-and-public-networking"></a><a id="configuration-map"></a><a id="database-and-service-control"></a><a id="exchange-care-packages-and-item-tooling"></a><a id="game-updates-and-maintenance"></a><a id="map-memory-and-autoscaling"></a><a id="player-and-character-operations"></a><a id="public-directory"></a><a id="reliability-capacity-and-alerting"></a><a id="restart-chat-and-player-presence"></a><a id="server-identity-and-infrastructure"></a>

**[Configuration reference](guides/configuration-reference.md)**

<a id="full-manual"></a><a id="key-files"></a><a id="local-security-scanning"></a><a id="operations"></a><a id="overview"></a><a id="screenshots"></a><a id="validation-before-publishing"></a>

**[Maintenance and manual](guides/maintenance-and-manual.md)**

[Changelog](CHANGELOG.md) · [Report a security issue](SECURITY.md) · [Contribute](CONTRIBUTING.md) · [License](LICENSE) · [Issues](https://github.com/snapetech-org/DuneAwakeningSelfHost/issues)
