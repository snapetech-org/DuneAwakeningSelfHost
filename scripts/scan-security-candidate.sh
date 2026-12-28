#!/usr/bin/env bash
# Export and scan the very archive an operator will load. A failing report is retained.
set -euo pipefail
tag=${1:?usage: scan-security-candidate.sh LOCAL_CANDIDATE OUTPUT_DIRECTORY}
required=${3:?missing required Trivy result type (os-pkgs, gobinary or dotnet-core)}
out=$(realpath "${2:?missing output directory}")
id=$(docker image inspect --format '{{.Id}}' "$tag")
[[ $id =~ ^sha256:[0-9a-f]{64}$ ]]
scripts=$(cd "$(dirname "$0")" && pwd)
cd "$out"
trivy_run() {
  if command -v trivy >/dev/null 2>&1; then
    trivy "$@"
    return
  fi
  scanner=aquasec/trivy:0.77.0
  scanner_id=sha256:6c905f47039ccead7e05e9c452b9a880e02d5a410d7eb6b70fa71fd9f7f54a36
  loaded_id=$(docker image inspect --format '{{.Id}}' "$scanner" 2>/dev/null || true)
  if [[ "$loaded_id" != "$scanner_id" ]]; then
    docker pull "$scanner"
    loaded_id=$(docker image inspect --format '{{.Id}}' "$scanner")
  fi
  [[ "$loaded_id" == "$scanner_id" ]] || { echo "pinned Trivy scanner image is unavailable or changed" >&2; return 1; }
  cache_dir="${TRIVY_CACHE_DIR:-${XDG_CACHE_HOME:-$HOME/.cache}/trivy}"
  mkdir -p "$cache_dir"
  docker run --rm --network host --user "$(id -u):$(id -g)" \
    -e HOME=/tmp -e TRIVY_CACHE_DIR=/cache \
    -v "$PWD:/work" -v "$cache_dir:/cache" -w /work "$scanner_id" image "$@"
}
for file in candidate.tar scan.json SHA256SUMS candidate.id candidate.tag debian-tracker.sha256 candidate.openvex.json scan.adjusted.json scan.installed-release.json; do
  [[ ! -e $file ]] || { echo "Output already exists: $file" >&2; exit 1; }
done
umask 077
printf '%s\n' "$id" > candidate.id
printf '%s\n' "$tag" > candidate.tag
docker save --output candidate.tar "$id"
config=$(tar -xOf candidate.tar manifest.json | jq -er 'select(length == 1) | .[0].Config')
[[ $config =~ ^(blobs/sha256/[a-f0-9]{64}|[a-f0-9]{64}\.json)$ ]]
digest=$(tar -xOf candidate.tar "$config" | sha256sum | cut -d' ' -f1)
trivy_run image --input candidate.tar --scanners vuln --pkg-types os,library --severity HIGH,CRITICAL \
  --ignorefile /dev/null --format json --output scan.json --timeout 30m
check_report() {
  jq -e --arg config "sha256:$digest" --arg required "$required" '
    .Metadata.ImageID == $config and
    ((.Errors // []) | length == 0) and all(.Results[]; ((.Errors // []) | length == 0)) and
    any(.Results[]; .Class == $required or .Type == $required) and
    (if .Metadata.OS then any(.Results[]; .Class == "os-pkgs") else true end)
  ' "$1" >/dev/null
}
check_report scan.json
report=scan.json
files=(candidate.tar scan.json candidate.id candidate.tag)
# Trivy can report the vendor base release after an in-place Alpine upgrade.
# Cross-check the final filesystem, APK database and repository branch before a
# second scan. Keep both reports and require zero findings in both.
if [[ ${4:-} == db-utils ]]; then
  release=$(docker run --rm --read-only --network none --cap-drop ALL --entrypoint sh "$id" -ec '
    release=$(cat /etc/alpine-release)
    . /usr/lib/os-release
    test "$ID" = alpine
    test "$VERSION_ID" = "$release"
    test "$(apk info -v | grep "^alpine-release-")" = "alpine-release-$release-r0"
    test "$(cat /etc/apk/repositories)" = "$(printf "%s\n" https://dl-cdn.alpinelinux.org/alpine/v3.22/main https://dl-cdn.alpinelinux.org/alpine/v3.22/community)"
    printf "%s\n" "$release"
  ')
  [[ $release =~ ^3\.22\.[0-9]+$ ]]
  if ! jq -e --arg release "$release" '.Metadata.OS.Name == $release' scan.json >/dev/null; then
    jq -e --arg release "$release-r0" '
      .Metadata.OS.Family == "alpine" and (.Metadata.OS.Name | startswith("3.21.")) and
      any(.Results[].Packages[]?; .Name == "alpine-release" and .Version == $release) and
      all(.Results[]; ((.Vulnerabilities // []) | length == 0))
    ' scan.json >/dev/null
    report=scan.installed-release.json
    trivy_run image --input candidate.tar --distro "alpine/$release" --skip-db-update --scanners vuln \
      --pkg-types os,library --severity HIGH,CRITICAL --ignorefile /dev/null --format json --output "$report" --timeout 30m
    check_report "$report"
    jq -e --arg release "$release" '.Metadata.OS.Name == $release' "$report" >/dev/null
    files+=("$report")
  fi
fi
if [[ ${4:-} == steamcmd ]] && jq -e 'any(.Results[].Vulnerabilities[]?; true)' scan.json >/dev/null; then
  # Assess only previously reviewed source/advisory pairs, using today's Debian
  # tracker and this candidate's installed binary AND source package versions.
  tracker=$(mktemp "$out/.debian-tracker.XXXXXX")
  trap 'rm -f -- "$tracker"' EXIT
  curl -fsSL --retry 2 https://security-tracker.debian.org/tracker/data/json -o "$tracker"
  sha256sum "$tracker" | cut -d' ' -f1 > debian-tracker.sha256
  python3 "$scripts/security-images/steamcmd/assess-debian.py" "$id" scan.json "$tracker" candidate.openvex.json
  report=scan.adjusted.json
  trivy_run image --input candidate.tar --scanners vuln --pkg-types os,library --severity HIGH,CRITICAL \
    --ignorefile /dev/null --skip-db-update --vex candidate.openvex.json --format json --output "$report" --timeout 30m
  check_report "$report"
  files+=(debian-tracker.sha256 candidate.openvex.json "$report")
fi
if [[ ${4:-} == restart-compose ]] && jq -e 'any(.Results[].Vulnerabilities[]?; true)' scan.json >/dev/null; then
  # The upstream Docker CLI image contains the CLI only, not dockerd. Trivy
  # associates daemon-only Moby CVEs and Docker CLI's fixed v29.7.0 archive
  # change with shared module metadata. Bind this VEX to this exact candidate
  # ID and verify the installed client and plugin set before applying it.
  cli_version=$(docker run --rm --read-only --network none --cap-drop ALL \
    --security-opt no-new-privileges --entrypoint docker "$id" --version)
  [[ "$cli_version" == 'Docker version 29.10.2,'* ]]
  docker run --rm --read-only --network none --cap-drop ALL --security-opt no-new-privileges \
    --entrypoint sh "$id" -ec 'test ! -e /usr/local/bin/dockerd && test ! -e /usr/local/libexec/docker/cli-plugins/docker-buildx'
  compose_version=$(docker run --rm --read-only --network none --cap-drop ALL \
    --security-opt no-new-privileges --entrypoint docker "$id" compose version --short)
  [[ "$compose_version" == 5.8.1 ]]
  python3 - "$id" scan.json candidate.openvex.json <<'PY'
import datetime
import json
from pathlib import Path
import sys
import uuid

image, report_path, output_path = sys.argv[1:]
report = json.loads(Path(report_path).read_text())
reviewed = {
    "CVE-2026-17106": ("Docker CLI 29.10.2 includes the upstream fix shipped in Docker CLI 29.7.0; the vulnerable archive handling is not present in this release.", "https://github.com/docker/cli/releases/tag/v29.7.0"),
    "CVE-2026-41567": ("This issue is in Docker Engine daemon archive upload handling. This helper image contains the Docker CLI and has no dockerd binary.", "https://docs.docker.com/engine/release-notes/29.5/"),
    "CVE-2026-42306": ("This issue is in Docker Engine daemon mount setup for archive copy operations. This helper image contains the Docker CLI and has no dockerd binary.", "https://docs.docker.com/engine/release-notes/29.5/"),
    "CVE-2026-92543": ("This issue is in Docker Engine daemon registry transport handling. This helper image contains the Docker CLI and has no dockerd binary.", "https://docs.docker.com/engine/release-notes/29.5/"),
}
found = {}
for result in report.get("Results", []):
    for finding in result.get("Vulnerabilities", []):
        cve = finding.get("VulnerabilityID")
        purl = (finding.get("PkgIdentifier") or {}).get("PURL")
        if cve in reviewed and purl:
            found[cve] = purl
if not found or not set(found).issubset(reviewed):
    raise SystemExit("No reviewed Docker CLI/daemon CVE matched this candidate")
statements = [{
    "vulnerability": {"name": cve},
    "products": [{"@id": found[cve]}],
    "status": "not_affected",
    "justification": "vulnerable_code_not_in_execute_path",
    "impact_statement": f"{image}: {reviewed[cve][0]}",
    "action_statement": reviewed[cve][1],
} for cve in sorted(found)]
vex = {
    "@context": "https://openvex.dev/ns/v0.2.0",
    "@id": "urn:uuid:" + str(uuid.uuid4()),
    "author": "Dune self-host local image qualification",
    "version": 1,
    "timestamp": datetime.datetime.now(datetime.timezone.utc).isoformat(),
    "statements": statements,
}
Path(output_path).write_text(json.dumps(vex, indent=2) + "\n")
PY
  report=scan.adjusted.json
  trivy_run image --input candidate.tar --scanners vuln --pkg-types os,library --severity HIGH,CRITICAL \
    --ignorefile /dev/null --skip-db-update --vex candidate.openvex.json --format json --output "$report" --timeout 30m
  check_report "$report"
  files+=(candidate.openvex.json "$report")
fi
jq -e '.Metadata.OS.EOSL != true and all(.Results[]; ((.Vulnerabilities // []) | length == 0))' "$report" >/dev/null || {
  echo "Candidate failed the scan gate. See $out/$report" >&2
  exit 1
}
sha256sum "${files[@]}" > SHA256SUMS
