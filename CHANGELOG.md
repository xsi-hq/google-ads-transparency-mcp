# Changelog

This repository documents the hosted MCP server of the Apify Actor `xsi/google-ads-transparency`. It does not contain the Actor's source code. Actor Store builds are numbered separately on [the Store page](https://apify.com/xsi/google-ads-transparency).

## 2.1.15 — 2026-11-30 (documentation)

- Pin the Docker base image to the official `node:22-alpine` multi-arch digest `sha256:1314fb30ec37592d5845e5a160d522c0e680972aa534549940b8d73bde88481a` (Docker Hub tag `22-alpine`, checked 30 Nov 2026 12:35, Europe/Brussels).
- Point the Glama README badges at the `xsi-hq` server and connector listings, which are publicly available (HTTP 200 the same day). The MCP Registry entry remains `io.github.xsi-hq/google-ads-transparency` version 2.1.14; this documentation revision does not publish a new registry version.

Pay per result. No xsi subscription; volume discount tiers require a paid Apify plan.

## 2.1.14 — 2026-11-30

Documentation release for the hosted MCP server.

- MCP Registry manifest under the `xsi-hq` organization (`io.github.xsi-hq/google-ads-transparency` 2.1.14), website `https://tools.xsi-ai.com/google-ads-transparency-mcp/`, pricing formula on the Authorization header.
- Dockerfile stdio bridge (`mcp-remote` 0.17.2) to the hosted Streamable HTTP endpoint, for clients that only speak stdio (including a later Glama image build, which remains on hold under the Apify credit freeze).
- README: sourced Apify Free plan credit ([apify.com/pricing](https://apify.com/pricing), checked 30 Nov 2026) and the pricing formula.
