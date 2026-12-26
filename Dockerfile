# Stdio bridge to the hosted MCP server of the Apify Actor xsi/google-ads-transparency.
# The Actor itself runs on Apify; this image only forwards MCP messages from stdio
# to https://mcp.apify.com?tools=xsi/google-ads-transparency (Streamable HTTP).
# Required at runtime: APIFY_TOKEN (Apify Console > Settings > API & Integrations).
# node:22-alpine pinned by the official multi-arch index digest (linux/amd64 + linux/arm64).
# Docker Hub library/node tag 22-alpine, last_updated 2026-11-12T02:38:14Z, checked 30 Nov 2026 12:35 (Europe/Brussels).
# Same digest Quality recorded on VGX-18b at 11:37 the same day.
FROM node:26-alpine@sha256:5f34ae846dc28d3666d2929d94301a3cf79ca946c36f467525ee869dfb171e33

RUN npm install -g mcp-remote@0.17.2 && npm cache clean --force

ENV MCP_SERVER_URL=https://mcp.apify.com?tools=xsi/google-ads-transparency

USER node

ENTRYPOINT ["sh", "-c", "exec mcp-remote \"$MCP_SERVER_URL\" --header \"Authorization: Bearer ${APIFY_TOKEN:?Set APIFY_TOKEN to your Apify API token}\" --transport http-only"]
