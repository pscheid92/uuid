set shell := ["bash", "-euo", "pipefail", "-c"]

# List recipes
default:
    @just --list

# Run all tests
test:
    go test ./...

# Run tests with the race detector
race:
    go test -race ./...

# Enforce the zero-alloc guarantees (they skip under -race)
zeroalloc:
    go test -count=1 -run ZeroAlloc ./...

# Run tests and require 100% coverage
cover:
    go test -coverprofile=coverage.out ./...
    go tool cover -func=coverage.out | awk '/^total:/ { print "coverage:", $3; if ($3 != "100.0%") exit 1 }'

# Static analysis for the library and the bench module
vet:
    go vet ./...
    cd bench && go vet ./...

# Type-check on a 32-bit and a big-endian target
vet-cross:
    GOOS=linux GOARCH=386 go vet ./...
    GOOS=linux GOARCH=s390x go vet ./...

# Run golangci-lint
lint:
    golangci-lint run ./...

# Format code (gofmt + goimports)
fmt:
    golangci-lint fmt ./...

# Fuzz all decoders: agreement + round-trip
fuzz time="30s":
    go test -fuzz=FuzzDecodersAgree -fuzztime={{ time }} ./...

# Benchmarks with alloc stats
bench:
    go test -run '^$' -bench=. -benchmem ./...

# Comparison benchmarks vs stdlib uuid, google/uuid, gofrs/uuid
bench-compare:
    cd bench && go test -run '^$' -bench=. -benchmem ./...

# API diff against the last release (needs a clean tree)
gorelease:
    go run golang.org/x/exp/cmd/gorelease@latest

# Check dependencies for known vulnerabilities
vuln:
    go run golang.org/x/vuln/cmd/govulncheck@latest ./...

# Everything the PR checklist asks for
check: vet vet-cross lint race zeroalloc cover
