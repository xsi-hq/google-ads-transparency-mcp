# Stdio bridge to the hosted MCP server of the Apify Actor xsi/google-ads-transparency.
# The Actor itself runs on Apify; this image only forwards MCP messages from stdio
# to https://xsi--google-ads-transparency.apify.actor/mcp (Streamable HTTP).
# Required at runtime: APIFY_TOKEN (Apify Console > Settings > API & Integrations).
FROM node:22-alpine

RUN npm install -g mcp-remote@0.17.2 && npm cache clean --force

ENV MCP_SERVER_URL=https://xsi--google-ads-transparency.apify.actor/mcp

USER node

ENTRYPOINT ["sh", "-c", "exec mcp-remote \"$MCP_SERVER_URL\" --header \"Authorization: Bearer ${APIFY_TOKEN:?Set APIFY_TOKEN to your Apify API token}\" --transport http-only"]
