---
description: Check which OctaP organization and role this Claude Code session is connected to, when the sign-in expires, and whether it may make changes. Use when the user asks what OctaP is connected to, why an OctaP tool is missing or refused, or before a first OctaP task in a session.
---

# Check the OctaP connection

1. Call the OctaP tool `get_connection`. If no OctaP tools are available, or the call fails with a sign-in
   error, tell the user to run `/mcp`, choose `plugin:octap:octap`, and sign in with the Google account they use
   on the OctaP console. Stop there.
2. Report, in a few lines:
   - the organization (name and slug) and the role: Business Owner or Business Developer;
   - when the sign-in expires, in the organization's time zone (it lasts one hour);
   - whether this connection may make changes: it can when a tool such as `create_voucher` is available.
3. If it cannot make changes and the user wants to, explain: changes are allowed only when the user ticks
   **Also allow it to make changes** on OctaP's sign-in page. They sign in again from `/mcp` to tick it. Every
   change is still prepared first and made only after they confirm it.
4. If the result ends with OctaP console links, give the user the link to **Connected MCP apps**: that page
   lists this connection and signs it out.

Notes:
- One connection reaches one organization. To work on another, sign out from `/mcp` and sign in again,
  choosing that organization.
- A Business Developer sees the integration tools (API keys, request log, webhooks, vouchers, docs). Staff,
  invitations, the refund policy and what AI assistants did are an Owner's.
