# Architecture rationale

## Domain-first design

HealthKit is an important platform API, but it should not become the application's
domain model. The package therefore uses an internal `HealthObservation` type
and a small `HealthDataStore` protocol.

This provides:

- deterministic tests without device entitlements
- explicit unit and provenance handling
- a stable boundary around Apple-specific APIs
- easier simulation and fault injection
- easier validation of scientific logic independent of acquisition

## Production extensions

A real application would additionally require:

- authorization state handling
- query pagination / anchors where applicable
- duplicate reconciliation
- unit canonicalization
- source/device metadata policy
- background-delivery handling
- data deletion / revocation behavior
- privacy controls
- telemetry that excludes sensitive health payloads
