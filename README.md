# Swift Health Data Architecture

A non-proprietary Swift package demonstrating a testable architecture for
health-data software.

## Demonstrated capabilities

- strongly typed health observations
- explicit units and provenance
- async protocol-based data-store boundary
- deterministic daily aggregation
- synthetic in-memory store for tests
- optional HealthKit adapter boundary guarded by `canImport(HealthKit)`
- Swift Package Manager tests
- GitHub Actions CI

## Architecture

The package deliberately separates:

1. **Domain models** — platform-independent health observations.
2. **Store protocol** — what the domain layer needs from a data source.
3. **Aggregation logic** — deterministic, unit-aware calculations.
4. **Platform adapter** — optional HealthKit-specific implementation boundary.

This keeps scientific/data logic testable without requiring a device or
HealthKit entitlement during unit tests.

## Quick start

```bash
swift test
```

## Boundary

This is an engineering reference, not production medical software. It does not
contain BioMIR proprietary source, private health data, or diagnostic logic.

## License

MIT.
