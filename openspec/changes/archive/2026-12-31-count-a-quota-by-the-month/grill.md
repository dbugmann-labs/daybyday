# Grill — count-a-quota-by-the-month

*Four questions over two rounds and one at a stop before G4, 2026-12-31, on top of the owner's choice on the plan page of the same day
(B-106: "For quotas, I don't want the look back to show weeks, but months (how it is e.g. for Gym)", and its
variant, the week lines go). Two fact agents on `origin/main` at 6926da4.*

## Settled

1. **A month counts its own days.** A weekly quota's month says the days kept in that calendar month, out of the
   quota in proportion to the month's days: 5× a week is 22 in a month of 31 days. *Asked. Chosen over adding up the
   weeks that end in the month, which keeps today's whole but owes 20 in some months and 25 in others and can differ
   from the dots the calendar shows, and over the kept days alone with no "out of".*
2. **The whole is taken from all its days at once, and is not the sum of the months.** What a quota's whole owes is
   every day the quota holds, up to today, taken together and rounded once; each month is still rounded for itself.
   So the whole is exact and the month lines under it need not add up to it: at 3× a week kept from 1 January, as of
   31 March 2026, the months say 13, 12 and 13 and the whole owes 39. *Asked at a stop before G4, 2026-12-31, after
   the first delta summed the rounded months: over 2026 that owes 258 at 5× a week where the exact count is 261, and
   48 at once a week where it is 52. The owner chose the exact whole against the recommendation to keep the sum,
   which could be checked by adding the lines. This replaces what round 1 told with 1, "the total at the top becomes
   the sum of the months". The drift over a year was not shown at the grill, only a quarter's.*
3. **The running month owes up to and including today**, as a tick's month does, not the whole month from its first
   day. *Asked. "Like Gym": 5× a week owes 7 on 10 December and 22 by the 31st. Told that early in a week the month
   can stand one behind before there was a chance to keep it.*
4. **A month holding a quota and another rhythm says one count**: the kept days of both parts out of what both parts
   owe together. *Asked. Chosen over two fractions on one line, which would be the only month line with two numbers.*
5. **The week lines go**, from every month and from the page. Nothing on a quota's look-back says a week or a week's
   count any more. *The plan page's variant, left on the recommendation over keeping them under an open month.*
6. **The week stays the unit everywhere else.** The day screen's row and its slack mark, the week screen's figure and
   the rhythm said in words keep the weekly rule and what a week owes. Only the look-back's lines and whole change.
   *Said on the plan page and with 1.*
7. **Carried from shipped rules, not asked**, because each is what the week line does today, taken to the month:
   each day a quota era holds adds that era's quota, the sum is divided by seven and rounded once to the nearest, per
   month; a day away or a day in a gap adds nothing, and a month of only such days says "0/0"; the kept count is not
   capped, so a month can say more kept than owed; a quota that changes inside a month is one sum, rounded once. A
   day tapped in the calendar says what it says today, "kept" or "not due".
8. **The walk.** Three pictures of a weekly quota's look-back: the running month open, a finished month, a month with
   days away. One line on the phone: the owner's own quota page (yuno, 5× a week) reads right against what they
   remember of the last months. *Asked. Five pictures, with a changed quota and a mixed month, were offered and not
   taken; tests hold those.*

## What the fact agents found

- What a week owes: "A week a weekly quota era holds owes its quota in proportion to the days held", read by the
  day screen, the week screen ("A weekly quota's row says its figure of the week shown"), the slack mark and the
  rhythm in words, and required to be "the same... wherever it is said". None of them may move.
- The words of a week's span have two callers, the look-back's week lines and the week screen, so they stay in the
  kit for the second.
- Today a quota-only month has no fraction on its month line, a mixed month says the other rhythm's fraction and the
  week lines, and a week across two months stands in the month of its last counted day.
- The whole's value comes from the weekly tally in the kit's walk over the days. About twenty-five kit tests carry
  week-line scenarios. `CONTEXT.md` § *Look-back* describes counting by the week.
- Folding a month, the month open at first, the declined count and the VoiceOver label of a month do not depend on
  the week lines.

## Terms landed in CONTEXT.md

None. No new thing was named; the Look-back entry's account of a quota's lines is `spec-author`'s to bring in line
with the delta.

## Layout

No layout question (ADR-1057): the change is confined to one line and the rows under it. A quota's month line takes
the form a tick's month line already has, and the week rows are removed; the card, the calendar and the read-out are
as shipped.

```
┌──────────────────────────────────────┐
│ December 2026                  19/22 │   ← the month line, as a tick's
│  M   T   W   T   F   S   S           │
│      1●  2●  3●  4●  5   6           │
│  7●  8●  9● 10● 11● 12  13           │   ← the calendar, as shipped
│ 14● 15  16● 17  18● 19  20           │
│ 21● 22● 23● 24● 25  26● 27           │
│ 28● 29● 30  31                       │
│                                      │   ← no week lines
└──────────────────────────────────────┘
```

## Left open

None. The four questions the frontier raised were answered, and what was not asked is listed under 7 with the
shipped rule it follows.
