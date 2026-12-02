#!/usr/bin/env bash
set -euo pipefail

# Rebuild version-bound control-plane security derivatives from the exact
# vendor images loaded by the Steam updater. Qualification failures fall back
# to the vendor images so they cannot block a Steam game update; the failure is
# reported loudly and the custom derivative is never silently carried forward.
env_file=${1:-.env}
script_dir=$(cd -- "$(dirname -- "$(readlink -f -- "${BASH_SOURCE[0]}")")" && pwd)
repo_root=$(cd -- "$script_dir/.." && pwd)
cd "$repo_root"

env_value() {
  awk -F= -v key="$1" '$1 == key { sub(/^[^=]*=/, ""); gsub(/^"|"$/, "", $0); value=$0 } END { print value }' "$env_file"
}

tag=${DUNE_IMAGE_TAG:-$(env_value DUNE_IMAGE_TAG)}
[[ "$tag" =~ ^[0-9]+-[0-9]+-shipping$ ]] || { echo "invalid DUNE_IMAGE_TAG: $tag" >&2; exit 2; }
output_root="backups/admin-panel/runtime-security-auto/control-$tag"
mkdir -p "$output_root"
chmod 700 "$output_root"

failed=0
clear_pin() {
  local image_key=$1 id_key=$2 tag_key=$3
  python3 "$script_dir/update-env-file.py" "$env_file" --allow-protected-link --quiet \
    --set "$image_key" "" --set "$id_key" "" --set "$tag_key" ""
  export "$image_key=" "$id_key=" "$tag_key="
}
for service in director text-router gateway; do
  case "$service" in
    director) prefix=DUNE_DIRECTOR; repository=seabass-server-bg-director; component=director ;;
    text-router) prefix=DUNE_TEXT_ROUTER; repository=seabass-server-text-router; component=text-router ;;
    gateway) prefix=DUNE_GATEWAY; repository=seabass-server-gateway; component=gateway ;;
  esac
  image_key="${prefix}_IMAGE"
  id_key="${prefix}_IMAGE_ID"
  tag_key="${prefix}_VENDOR_TAG"
  current_image=${!image_key:-$(env_value "$image_key")}
  current_id=${!id_key:-$(env_value "$id_key")}
  current_tag=${!tag_key:-$(env_value "$tag_key")}
  base="registry.funcom.com/funcom/self-hosting/$repository:$tag"
  base_id=$(docker image inspect --format '{{.Id}}' "$base" 2>/dev/null || true)

  # A qualified derivative already bound to this Steam build remains valid.
  if [[ -n "$current_image" && "$current_id" =~ ^sha256:[0-9a-f]{64}$ && "$current_tag" == "$tag" ]] \
     && [[ "$(docker image inspect --format '{{.Id}}' "$current_image" 2>/dev/null || true)" == "$current_id" ]] \
     && [[ "$(docker image inspect --format '{{ index .Config.Labels "tech.snape.security.base-image-id" }}' "$current_image" 2>/dev/null || true)" == "$base_id" ]]; then
    echo "$service security derivative already qualified for $tag"
    continue
  fi

  if [[ ! "$base_id" =~ ^sha256:[0-9a-f]{64}$ ]]; then
    echo "warning: $service vendor base unavailable for $tag; using vendor image and reporting missing custom fix" >&2
    failed=1
    clear_pin "$image_key" "$id_key" "$tag_key"
    continue
  fi

  if [[ "$service" == gateway ]] && docker run --rm --network none --entrypoint sh "$base" -c \
    'krb=$(apk info -v krb5-libs | sed "s/^krb5-libs-//"); pq=$(apk info -v libpq | sed "s/^libpq-//"); [ "$(apk version -t "$krb" 1.22.3-r0)" != "<" ] && [ "$(apk version -t "$pq" 18.7-r0)" != "<" ]' 2>/dev/null; then
    echo "$service vendor image already meets the retained package security floors; removing superseded derivative"
    clear_pin "$image_key" "$id_key" "$tag_key"
    continue
  fi

  evidence="$output_root/$service-$(date -u +%Y%m%dT%H%M%SZ)-$$"
  set +e
  "$script_dir/build-local-security-image.sh" "$component" "$base" "$evidence"
  build_rc=$?
  set -e
  if (( build_rc == 10 )); then
    echo "$service vendor patch supersedes the local fix for $tag"
    clear_pin "$image_key" "$id_key" "$tag_key"
    continue
  elif (( build_rc == 0 )); then
    read -r image id < <(awk 'NR == 1 { print $2, $1 }' "$evidence/build-image.txt")
    [[ "$image" == snape/* && "$id" =~ ^sha256:[0-9a-f]{64}$ ]] || {
      echo "warning: $service build produced invalid image identity; clearing derivative" >&2
      failed=1
      clear_pin "$image_key" "$id_key" "$tag_key"
      continue
    }
    python3 "$script_dir/update-env-file.py" "$env_file" --allow-protected-link --quiet \
      --set "$image_key" "$image" --set "$id_key" "$id" --set "$tag_key" "$tag"
    export "$image_key=$image" "$id_key=$id" "$tag_key=$tag"
    echo "$service security derivative qualified for $tag: $image ($id)"
  else
    echo "warning: $service security derivative failed build/scan for $tag; using vendor image and reporting the missing custom fix" >&2
    failed=1
    clear_pin "$image_key" "$id_key" "$tag_key"
  fi
done

if (( failed )); then
  echo "warning: Steam update remains available, but one or more custom control-plane fixes need operator review; evidence: $output_root" >&2
fi
