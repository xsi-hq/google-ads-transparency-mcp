## Google Ads Transparency MCP 2.1.14

Documentation release for the hosted MCP server of the Apify Actor [xsi/google-ads-transparency](https://apify.com/xsi/google-ads-transparency).

- Official MCP Registry name is now `io.github.xsi-hq/google-ads-transparency` (2.1.14). The entries published earlier under the previous personal namespace are deprecated.
- Repository moved to the xsi-hq GitHub organization; website: https://tools.xsi-ai.com/google-ads-transparency-mcp/
- OCR of image-only text ads is opt-in (off by default since Actor build 2.1.14).
- New `Dockerfile`: a stdio bridge (mcp-remote 0.17.2) to `https://xsi--google-ads-transparency.apify.actor/mcp` for stdio-only clients. Requires `APIFY_TOKEN`.
- Tools: `find_advertiser`, `list_ads`, `get_ad_details`, `new_ads_since` (Streamable HTTP, Apify API token as Bearer).

Pay per result. No xsi subscription; volume discount tiers require a paid Apify plan.
