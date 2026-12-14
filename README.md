# EXIT LAG – iOS prototype

A SwiftUI prototype for iPhone, focused on a gaming-network dashboard.

## Included
- EXIT LAG themed dashboard.
- Game and region selectors (presentation only).
- Web reference latency check to Cloudflare.
- Clear disconnected state.

## Important limitations
This prototype does **not** tunnel or optimize game traffic. The latency check measures an HTTPS request to Cloudflare, not Last Island's game server. Real ExitLag-like routing requires VPN Network Extension implementation, Apple entitlements/signing, and operational relay servers in the selected regions. No claim of lower game ping is made.

## Build
GitHub Actions builds an unsigned iOS IPA artifact. An unsigned IPA is not directly installable on iPhone; it must be signed with an appropriate Apple provisioning profile.
