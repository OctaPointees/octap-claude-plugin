---
description: Find out why a store's or app's calls to the OctaP API fail, or why OctaP webhooks don't arrive, from the real request log, and fix the integration. Use when the user asks why OctaP calls fail, sees 401/403/404/409/422 errors from OctaP, can't receive OctaP webhooks, or wants to check that their OctaP SDK integration is set up.
argument-hint: "[what failed, a route, or a time window]"
---

# Debug an OctaP integration

Work from what OctaP actually received, never from guesses. Use only the OctaP tools for OctaP's side, and
the user's own code in this workspace for theirs. Focus: $ARGUMENTS

## 1. Find the failing calls
1. `get_api_errors` for the last 24 hours (or the window the user gave). Use `environment: SANDBOX` when the
   user is testing with a sandbox key, `LIVE` otherwise; ask if it is unclear.
2. For the most frequent groups, read one call each with `get_request_log`: route, API key, status, error
   code and message, idempotency key.
3. `search_request_logs` finds a specific call (a route, a status, an order's idempotency key).

## 2. Explain each cause
| Status | Usual cause | What to check |
| --- | --- | --- |
| 401 | Wrong, revoked or expired API key | `list_api_keys`: is the key ACTIVE, the right environment (LIVE vs SANDBOX)? |
| 403 | The key lacks the scope (a `read` key writing), or the role may not do this | The key's scopes in `list_api_keys` |
| 404 | An id from another organization or environment, or a member never enrolled | The id the code sends |
| 409 | The same idempotency key reused with a different body | Derive the key from the order once and reuse it only for a true retry |
| 400 | A malformed field (ids are UUIDs, amounts are whole numbers in the smallest unit) | The request body |
| 422 | The points budget can't cover an earn, or a business rule refused it | `get_budget`; the order stays paid, no points are earned. An Owner tops the budget up in the console |

For each group, say: the route and key, the error, the likely cause, and the exact change to make.

## 3. Fix it in the code
If the integration code is in this workspace, find the call (search for the SDK call, the route, or
`idempotencyKey`), show the lines, and propose the fix as an edit. Never ask the user to paste an API key or a
webhook secret into the chat: secrets are shown once in the console and stay in their environment.

## 4. Webhooks
`list_webhook_endpoints`, then `list_webhook_deliveries` for the latest attempts.
- A 400 or 401 from the receiver: it rejected the signature. The receiver must verify the
  `x-octap-webhook-signature` header (HMAC-SHA256 of `timestamp.body` with the endpoint's secret) on the **raw**
  body, before parsing JSON, and accept a timestamp within 5 minutes.
- A timeout or 5xx: the receiver is down or too slow. OctaP retries for about 2.7 days; failed deliveries can
  be replayed (`replay_webhook_delivery`, only after the user agrees, see the safe-changes skill).
- `send_test_webhook` checks the endpoint end to end (a change: ask first).

## 5. Docs
Use `search_docs` and `read_doc` for the right page (errors, idempotency, webhooks, API keys) and give its
URL. Read a page before quoting it.

## 6. Full setup check
When the user asks whether their setup is complete, check in order and answer one line per step (done,
missing or failing; what to do; who does it; docs link):
1. API key (`list_api_keys`): an ACTIVE key. Only an Owner creates a LIVE key with the write scope.
2. First request (`search_request_logs`, last 7 days): calls arrive and succeed.
3. Program (`get_program`, `get_budget`): ACTIVE, with budget left.
4. Webhook endpoint (`list_webhook_endpoints`): one ACTIVE endpoint. An Owner registers it in the console.
5. Deliveries (`list_webhook_deliveries`): the latest is DELIVERED.

Give the user the OctaP console links the results carry (Request log, API keys, Webhooks) so they can look
for themselves.
