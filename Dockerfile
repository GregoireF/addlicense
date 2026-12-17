FROM golang:1.27.5-alpine@sha256:8a75a689dd0c842764e6df05ff6d8a06fd2c2824f3668352f747bef28e6b39fa AS builder

WORKDIR /build
COPY go.mod ./
RUN go mod download
COPY . .
RUN CGO_ENABLED=0 go build -ldflags="-s -w" -o /addlicense ./cmd/addlicense

FROM scratch
COPY --from=builder /addlicense /addlicense
ENTRYPOINT ["/addlicense"]
