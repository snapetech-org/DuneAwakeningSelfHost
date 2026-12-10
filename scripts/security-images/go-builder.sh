# Use the reviewed Go patch and immutable multi-architecture image digest.
# Update this pin after every Go security release and preserve the target ABI.
go_image="${GO_BUILDER_IMAGE:-golang:1.27.5-alpine3.24@sha256:36cfc34f83827376c65008785f9be4be7928cfc9ac6c211f891b5380c15e4f5c}"
docker pull --platform linux/amd64 "$go_image" >&2
builder=$(docker image inspect --format '{{index .RepoDigests 0}}' "$go_image")
go_version=$(docker run --rm --network none --entrypoint go "$builder" env GOVERSION)
[[ $go_version =~ ^go1\.27\.([0-9]+)$ && ${BASH_REMATCH[1]} -ge 5 ]] || {
  echo "Unsupported Go compiler: $go_version" >&2
  exit 1
}
printf 'Go compiler %s %s\n' "$go_version" "$builder" >&2
