ARG GO_BUILDER_IMAGE=golang:1.27.5-alpine3.24@sha256:36cfc34f83827376c65008785f9be4be7928cfc9ac6c211f891b5380c15e4f5c
ARG DOCKER_CLI_IMAGE=docker:29.10.1-cli@sha256:960ff7847fdf81be967b26b92fb38d89a2c887452d9c4e235e82b39737183967

FROM ${GO_BUILDER_IMAGE} AS builder
ARG COMPOSE_COMMIT=60046ef6022f64924562cb01806aaee0353ea5a1
ARG GO_X_NET_VERSION=v0.65.0
RUN apk add --no-cache git \
 && git init /src \
 && git -C /src remote add origin https://github.com/docker/compose.git \
 && git -C /src fetch --depth=1 origin "$COMPOSE_COMMIT" \
 && git -C /src checkout --detach FETCH_HEAD \
 && test "$(git -C /src rev-parse HEAD)" = "$COMPOSE_COMMIT"
WORKDIR /src
RUN go mod edit -require="golang.org/x/net@${GO_X_NET_VERSION}" \
 && go mod tidy \
 && go mod verify \
 && CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -mod=readonly -trimpath \
      -ldflags='-s -w -X github.com/docker/compose/v5/internal.Version=v5.8.1' \
      -o /usr/local/bin/docker-compose ./cmd

FROM ${DOCKER_CLI_IMAGE}
ARG DOCKER_CLI_IMAGE=docker:29.10.1-cli@sha256:960ff7847fdf81be967b26b92fb38d89a2c887452d9c4e235e82b39737183967
ARG COMPOSE_COMMIT=60046ef6022f64924562cb01806aaee0353ea5a1
ARG GO_X_NET_VERSION=v0.65.0
LABEL tech.snape.security.base-image="${DOCKER_CLI_IMAGE}" \
      tech.snape.security.compose-commit="${COMPOSE_COMMIT}" \
      tech.snape.security.golang-x-net="${GO_X_NET_VERSION}"
COPY --chmod=755 --from=builder /usr/local/bin/docker-compose /usr/local/libexec/docker/cli-plugins/docker-compose
