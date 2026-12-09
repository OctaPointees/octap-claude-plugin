---
description: Report on an OctaP loyalty program for its owner - how points, members, vouchers and campaigns are doing, budget days left, members slipping away, and what to do next. Use when the user asks how the program is doing, for a weekly or monthly report, about the points budget, or which members or vouchers stand out.
argument-hint: "[period or question, e.g. last 7 days]"
---

# Report on an OctaP program

Question or period: $ARGUMENTS (default: the last 7 days against the 7 before).

## Gather
1. `get_connection` for the time zone and currency; read every date and amount in them.
2. `get_program_insights` for the period: it compares it with the one before and lists signals (budget days
   left, vouchers expiring, lapsing members).
3. As the question needs: `get_campaign_performance`, `get_voucher_performance` (it leaves out vouchers with
   no activity; `list_vouchers` has them), `get_member_segments` (active, lapsing, dormant, never transacted),
   `top_members`, `list_member_segment`, `get_budget`, `get_membership` and `get_member_level` for levels.
   Prefer the one tool that answers the question; read transactions only when the question is about them.

## Answer like an analyst
- Start with the finding in one sentence, then the figures, each with a scale: the period before, a share of
  the whole, or the enrolled base.
- Point out what stands out: a sharp rise or fall, high reversals, points or vouchers nobody uses.
- Keep what the data shows apart from what may explain it, and say what would check a possible reason. With
  few transactions, say so and don't read a trend into them.
- End with up to three things to do, each one the user can do (in the console, or by asking you).
- Weekly report: under 15 lines, no list of individual transactions.

## Budget
`get_budget` shows the points budget and what is left. OctaP warns at 80% and 95% used. An Owner tops it up in
the console: within the approved cap it applies at once; a higher cap waits for an OctaP System Admin. An
earn the budget can't cover is refused (422) and the order stays paid.

## Privacy
These results can include customers' names, emails and phone numbers. Show contact details only when the user
asks for that member; in reports, use names or counts.

Give the OctaP console links the results carry (Insights, Members, Vouchers, Campaigns) for anything the user
may want to open.
