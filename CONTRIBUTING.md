# Contributing

Thank you for considering contributing to this project!

## Requirements

- **Go 1.27+**: this library uses features from Go 1.24 through 1.26 and targets the current stable release
- **Zero external dependencies**: only the Go standard library is allowed
- **100% test coverage**: verify with `just cover`

## Development Commands

The common commands are recipes in the `justfile` ([just](https://github.com/casey/just)); run `just` to list them.

```bash
just test             # run all tests
just race             # run with race detector
just cover            # tests + require 100% coverage
just vet              # static analysis
just lint             # golangci-lint
just fmt              # format code
just fuzz             # fuzz all decoders (just fuzz 5m for longer)
just bench            # benchmarks
just check            # everything the PR checklist needs
```

## Test Conventions

- Tests are internal (package `uuid`) except `example_test.go` (package `uuid_test`)
- Use `cryptotest.SetGlobalRandom(t, seed)` for deterministic randomness
- Use `synctest.Test(t, func(t *testing.T) { ... })` for fake-clock V7 tests
- Fuzz tests must round-trip: parse then re-parse the `String()` output

## Pull Request Checklist

- [ ] `just check` passes (vet, lint, race, zero-alloc, 100% coverage)
- [ ] No new external dependencies added
- [ ] Documentation updated if public API changed

## Design Principles

See [Design](README.md#design) in the README for the design principles guiding this project.
