# Client improvement roadmap

The objective is a proxy client whose connectivity, routing and reported state can be verified, with an implementation
that remains practical to maintain as its dependencies change. Feature count and lower displayed latency are not
acceptance criteria by themselves.

## Delivery rules

- Preserve subscription aggregation, ordered multi-hop chains, route status and existing configuration compatibility.
- Ship changes in independently reviewable commits with covering tests and a Windows release artifact.
- Keep subscription credentials, node definitions and identifiable test logs outside the repository.
- Run host probes with bounded traffic and isolated state. Never take over an installed client's system proxy, TUN,
  DNS or process ownership as part of unattended validation.
- Record the exact input snapshot, engine build, target, time budget and comparison limitations.
- Use capability checks and explicit diagnostics for unsupported settings; never silently drop a security or routing
  setting to make a configuration load.

## Priorities

| Stage | Work | Acceptance |
| --- | --- | --- |
| Measurement foundation | Shared configurable probe concurrency; longer deadlines; distinguish a timeout from other failures | Existing settings survive; normal and draft tests share admission; queued work survives concurrency changes; RPC guards outlast probes |
| Connection diagnosis | Preserve typed DNS, certificate, handshake and connection failures; report target, route and measurement age | A failed probe can be explained without exposing credentials; stale replies cannot describe a newer route |
| Compatibility reproduction | Compare fixed snapshots, generated node parameters and repeated actual HTTPS requests | Each claimed improvement has a reproducible failing case and a passing regression; historical latency is not a control run |
| Optional second engine | Evaluate sing-box against concrete failures; implement capability and configuration adapters | Demonstrated compatibility benefit; manual selection per profile; failed activation restores the prior working state |
| Feature parity | Aggregation, ordered chains, DNS records, traffic and per-hop status on supported engines | The whole chain is owned by one engine; independent local proxy tests prove order and no bypass on failure |
| Recovery and updates | Explain failures, preserve a recoverable configuration, verify downloaded builds, track fork updates | Start/stop remains latest-intent-safe; an update cannot silently replace this fork with upstream functionality |
| Usability and performance | Large-subscription filtering, sorting, accessible interaction and accurate progress | Large lists stay lazy; tests and measurements cover interaction and idle work, not screenshots alone |

Automatic cross-engine recovery is a later opt-in feature. It must confirm real failure, validate the alternative,
record the reason and use a cooldown. A latency change alone must not switch engines. Mixed-engine hops are outside
the first implementation.

## Current iteration: 2026-12-03

Implemented and verified:

- One admission pool shared by normal and aggregate draft latency tests.
- Configurable concurrency from 1 to 32, defaulting to 10.
- Timeout choices through 30 seconds; new settings default to 15 seconds and saved settings retain their values.
- RPC deadlines that cover admission and the configured probe timeout.
- Aggregate results distinguish a measured timeout from another failed probe.
- Windows-compatible path comparisons in structural lint checks.

The first isolated network observations and their limits are recorded in
[COMPATIBILITY.md](COMPATIBILITY.md). Second-engine integration and detailed
failure diagnostics are pending; the observations do not establish an overall winner.
