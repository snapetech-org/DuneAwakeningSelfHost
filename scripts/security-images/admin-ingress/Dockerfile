ARG CADDY_IMAGE=caddy:2.11.9-alpine@sha256:fc9cbc100585871d18d4e451cca7021785c90a7006087427ae5ceb3e4efe6424
ARG GO_BUILDER_IMAGE=golang:1.27.5-alpine3.24@sha256:36cfc34f83827376c65008785f9be4be7928cfc9ac6c211f891b5380c15e4f5c

FROM ${GO_BUILDER_IMAGE} AS builder

WORKDIR /src
COPY go.mod go.sum ./
RUN go mod download && go mod verify
COPY caddy-main.go /src/main.go
RUN CGO_ENABLED=0 go build -mod=readonly -trimpath -ldflags="-s -w" -o /usr/bin/caddy .

FROM ${CADDY_IMAGE}

RUN apk update && apk upgrade --no-cache
COPY --from=builder /usr/bin/caddy /usr/bin/caddy
