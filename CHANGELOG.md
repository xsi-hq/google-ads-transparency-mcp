# Changelog

This repository documents the hosted Apify Actor `xsi/google-ads-transparency` and how to call it through the Apify API or Apify's MCP server. It does not contain the Actor's source code. Actor Store builds are numbered separately on [the Store page](https://apify.com/xsi/google-ads-transparency).

## Unreleased — 2026-12-01 (FX-45, pending Quality; do not merge)

- Removed the unverified dedicated MCP URL `https://xsi--google-ads-transparency.apify.actor/mcp` from README, examples, docs and the stdio Dockerfile. Proof: `GET /v2/acts/xsi~google-ads-transparency` returns `actorStandby.isEnabled=false` and `standbyUrl=null`.
- Clients should use Apify's MCP server `https://mcp.apify.com?tools=xsi/google-ads-transparency` ([docs](https://docs.apify.com/mcp)), which exposes the Actor as the tool `xsi--google-ads-transparency` (`call-actor` is not loaded on that URL). The README no longer lists the four Standby-only tools or their per-call prices.
- `server.json` is unchanged from `main`, so a merge does not trigger `.github/workflows/publish-mcp.yml` (`on.push.branches: [main]`, `paths: [server.json]`). The live registry entry is left as it is; any change to it waits on a Dalton decision. `publish-mcp.yml` is not modified.

Pay per result. No xsi subscription; volume discount tiers require a paid Apify plan.


## 2.1.16 — unreleased (VGX-18c-SRV, registry listing; pending Quality gate and Worker deployment)

- `server.json` lists the token-free façade `https://xsi-mcp.xsi-ai.workers.dev/gatc/mcp` (Cloudflare Worker) as the first remote: `initialize`, `tools/list` and `ping` answer from a static catalog without an Apify token and without waking the Actor; `tools/call` still needs your Apify token and is forwarded to the Standby endpoint below (you pay the run, as before).
- The direct Standby remote `https://xsi--google-ads-transparency.apify.actor/mcp` is kept as the second entry. The Actor build is unchanged (Store `latest` 2.1.23).
- Publish only after the Worker answers the public checks (10× initialize / tools/list / ping without a token, 0 Apify request).

Pay per result. No xsi subscription; volume discount tiers require a paid Apify plan.

## 2.1.15 — 2026-11-30 (documentation)

- Pin the Docker base image to the official `node:22-alpine` multi-arch digest `sha256:1314fb30ec37592d5845e5a160d522c0e680972aa534549940b8d73bde88481a` (Docker Hub tag `22-alpine`, checked 30 Nov 2026 12:35, Europe/Brussels).
- Point the Glama README badges at the `xsi-hq` server and connector listings, which are publicly available (HTTP 200 the same day). The MCP Registry entry remains `io.github.xsi-hq/google-ads-transparency` version 2.1.14; this documentation revision does not publish a new registry version.

Pay per result. No xsi subscription; volume discount tiers require a paid Apify plan.

## 2.1.14 — 2026-11-30

Documentation release for the hosted MCP server.

- MCP Registry manifest under the `xsi-hq` organization (`io.github.xsi-hq/google-ads-transparency` 2.1.14), website `https://tools.xsi-ai.com/google-ads-transparency-mcp/`, pricing formula on the Authorization header.
- Dockerfile stdio bridge (`mcp-remote` 0.17.2) to the hosted Streamable HTTP endpoint, for clients that only speak stdio (including a later Glama image build, which remains on hold under the Apify credit freeze).
- README: sourced Apify Free plan credit ([apify.com/pricing](https://apify.com/pricing), checked 30 Nov 2026) and the pricing formula.
