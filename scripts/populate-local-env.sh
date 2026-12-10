#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
env_file="${1:-$repo_root/.env}"
[[ "$env_file" == /* ]] || env_file="$PWD/$env_file"
cd "$repo_root"
tls_dir="config/tls/rabbitmq"

if [[ -f "$env_file" ]]; then
  echo "$env_file already exists; leaving it unchanged" >&2
else
  cp .env.example "$env_file"
  postgres_super_password="$(openssl rand -hex 24)"
  postgres_dune_password="$(openssl rand -hex 24)"
  postgres_replication_password="$(openssl rand -hex 32)"
  rmq_secret="$(openssl rand -hex 64)"
  world_suffix="$(openssl rand -hex 3)"

  python3 ./scripts/update-env-file.py "$env_file" --allow-protected-link --quiet \
    --set POSTGRES_SUPER_PASSWORD "$postgres_super_password" \
    --set POSTGRES_DUNE_PASSWORD "$postgres_dune_password" \
    --set POSTGRES_REPLICATION_PASSWORD "$postgres_replication_password" \
    --set RMQ_HTTP_TOKEN_AUTH_SECRET "$rmq_secret" \
    --set WORLD_UNIQUE_NAME "sh-example-$world_suffix"
fi

mkdir -p config/secrets
chmod 700 config/secrets
for secret in desired-state-hmac change-intelligence-hmac feature-readiness-history-hmac credential-lifecycle-hmac admin-session; do
  secret_file="config/secrets/${secret}.secret"
  if [[ ! -s "$secret_file" ]]; then
    command -v openssl >/dev/null 2>&1 || { printf 'openssl is required to generate %s\n' "$secret_file" >&2; exit 1; }
    openssl rand -hex 32 > "$secret_file"
    chmod 600 "$secret_file"
  fi
done

python3 ./scripts/render-gateway-ini.py "$env_file"

mkdir -p "$tls_dir"

if [[ ! -f "$tls_dir/ca.crt" || ! -f "$tls_dir/server.crt" || ! -f "$tls_dir/server.key" ]]; then
  ./scripts/generate-rabbitmq-cert.sh "$env_file"
fi

echo "Populated $env_file and $tls_dir"
echo "Next: edit $env_file and set FLS_SECRET, EXTERNAL_ADDRESS, and any world metadata."
