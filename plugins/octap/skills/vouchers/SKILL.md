---
description: Create, change, activate and check OctaP vouchers, voucher batches and campaigns the way OctaP expects. Use when the user asks to create a voucher or reward, import many vouchers, activate, pause or edit one, plan a promotion with a budget, or set up a campaign with bonus points.
argument-hint: "[the voucher or campaign you want]"
---

# Vouchers and campaigns in OctaP

Every change follows the safe-changes skill: prepare it, show the summary, and make it only once the user
agrees. Request: $ARGUMENTS

## Pick the right tool
| The user asks for | Tool | Notes |
| --- | --- | --- |
| One voucher, even "a voucher with a quantity of 20" ("số lượng 20 cái") | `create_voucher` | One voucher with `totalSupply: 20` |
| "Create 30 vouchers" / "30 codes" | `import_vouchers` | 30 separate vouchers in one draft batch (up to 100 per batch) |
| Go live | `activate_voucher` / `activate_voucher_batch` | A separate step after the draft is confirmed. Do it only when the user asks |
| Bonus points for a period ("double points at Tet") | `create_campaign` | Draft first; an Owner activates it (`activate_campaign`) |
| A promotion with a money budget | `preview_voucher_plan` first | Fix every error it returns; then `create_voucher` once the user asks |

A request to "create and activate" a voucher: prepare the voucher only, and say the user can ask you to
activate it once they confirmed it, because activation needs the voucher to exist.

## Fields
- `title`: what customers see. `code`: unique in the organization, letters, digits, `-` and `_`. Without codes
  from the user, choose short ones (G20K-001, G20K-002, … for a batch).
- `pointsCost`: points a member spends to claim it; 0 makes it free.
- `discountType`: `PERCENTAGE` (`discountValue` "10" = 10% off), `FIXED_AMOUNT` (`discountValue` "50000" =
  50,000 VND off) or `FREE_ITEM` (no value; say the item in the title).
- `totalSupply`: how many can be issued in all (none = no limit). `perMemberLimit`: how many one member may
  hold; used vouchers count, cancelled ones don't.
- `startsAt` / `expiresAt`: ISO 8601 with the organization's offset (from `get_connection`, e.g. `+07:00`).
  `expiresAt` is when claims close and must leave at least 24 hours of use after activation.
  `validForDays`: each member's voucher lasts that many days after they get it.

Ask for anything you can't tell (a price, a date, a code) rather than guessing.

## What only the console does
These tools set the discount kinds above. The console's form also has a minimum order, a maximum discount, Buy
X get Y, free delivery, a special price and custom rewards: for those, tell the user to create it in the
console and give the **Vouchers page** link from the results.

## What happens after
- Activating publishes the voucher's terms on-chain (`publishStatus` PUBLISHING → PUBLISHED). It is live only
  once a read (`get_voucher`, `get_voucher_batch`) shows PUBLISHED; a batch publishes a few vouchers at a time.
- From publishing on, the title, description, points, discount, terms and dates are locked for good: a
  different offer is a new voucher. Supply, the per-member limit and pausing stay editable.
- With voucher approval on, a Business Developer's activation goes to an Owner (`submit_voucher`); the Owner
  decides with `approve_voucher` or `reject_voucher` (a reason is required).
- Campaigns: a boost is at most 10x; earns during the window are boosted on-chain, checked against the
  points budget. A campaign whose window has passed can't be activated.

When you mention a voucher, batch or campaign, give its OctaP console link from the results.
