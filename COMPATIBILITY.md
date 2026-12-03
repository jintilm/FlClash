# Compatibility observations: 2026-12-03

## Inputs

An authorized private subscription was downloaded with mihomo and sing-box client identifiers. Each response contained
1,426 actual nodes. Node names, protocol families, server addresses and ports matched. The formats differed, and
matching endpoints alone does not prove that all authentication, transport or TLS options are equivalent.

The installed Karing configuration contained 1,350 nodes from an earlier update. 1,061 endpoint identities matched the
fresh snapshot, including 179 with a historical positive latency. Those historical observations were used only to
select candidates, not as evidence of current connectivity.

No subscription address, credentials, node names, endpoint addresses or raw configuration are included here.

## Method

- Selected 19 historically responsive candidates across SOCKS5, HTTP, Shadowsocks, VLESS, VMess and Hysteria2.
- Used this project's mihomo submodule at `5b453f80` in a standalone probe, with no application listeners or host
  networking changes.
- Used the official sing-box `v1.14.7` Windows amd64 release, verified against the release asset's SHA256 metadata.
  This is not Karing's modified engine.
- Issued GET requests to `https://www.gstatic.com/generate_204` and `https://example.com/`, with response-body reads
  capped at 8 KiB. Kept certificate verification enabled for the target HTTPS request.
- Used four workers and a 15-second request timeout. Sing-box listened only on a temporary loopback proxy port,
  with per-case configuration and process ownership. All launched processes were reaped.
- Defined success as a completed request with status 200 through 399. This is a narrow reachability result,
  not proof that every website or sustained transfer works.

## Observations

| First pass | Project mihomo | Standard sing-box |
| --- | ---: | ---: |
| Requests | 38 | 38 |
| Successful requests | 23 | 23 |
| Nodes reaching at least one target | 14 | 13 |
| Nodes reaching both targets | 9 | 10 |

Four nodes had different target-level outcomes. Repeating their eight requests produced one success through the
project probe and three through sing-box, with the successful targets changing between passes. These variations
require more controlled repetition before attribution to an engine.

## Limits and next experiment

This was not a controlled engine benchmark: the two paths used different HTTP client implementations and configuration
formats, runs were sequential, and system DNS/cache and server conditions were not frozen. Historical Karing success
does not establish a current Karing baseline. Do not use these counts to claim parity or superiority.

The next comparison should use the same HTTP driver and fixed snapshots, alternate engine order, record cold and warm
requests separately, and compare effective node parameters before testing. Obtain a synchronous baseline from Karing's
actual engine and distinguish DNS, TLS, transport, timeout and target rejection. Only a reproducible improvement should
justify a new default or an engine-specific compatibility rule.
