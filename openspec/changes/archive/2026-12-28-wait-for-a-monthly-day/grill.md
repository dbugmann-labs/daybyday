# Grill — wait-for-a-monthly-day

*One question at this Story grill, 2026-12-28, on top of #446's grill, whose answers this Story carries over
(one fact agent).*

The example all through: "Finances", on the 25th, due on Fri 25 Dec, and today is Mon 28 Dec.

## Settled

1. **A due day of a day-of-the-month commitment that went by with nothing recorded waits on today**, as one of
   an every-N-days commitment does since #446: its row stands on today's page and says "since Fri 25 Dec" until
   the day is kept, declined, or the next due day comes, here 25 January. *The owner's choice on the "next steps"
   page: waiting for every N days and monthly.*
2. **Everything a waiting row does is #446's**, answers 1 to 8 of its grill: at most one, the latest; the words and
   the clock; kept in one act on today; ticked on its own page if it was done on the day; unticking puts
   everything back; declining leaves today; the same on a day a hand shift had left. What those answers say of a
   count has no meaning here, since a day of the month counts from nothing: the next due day is the 25th whatever
   day this one was kept on.
3. **After days away that hid the next due day, the earlier missed day still waits.** 25 Dec was missed and days away
   covered 25 Jan: on return the row says "since Fri 25 Dec" until it is kept, declined, or 25 Feb comes. *Asked.
   A day away owes nothing, so 25 Jan never came and nothing has replaced the 25 Dec.*
4. **The walk is #446's, for "Finances"**, light, on a fresh install, whose own roster holds it on the 25th: today
   with the waiting row; the same day after it is kept; the 25th after that; and today after it is declined
   instead. No `phone:` line. *From 26 December to 24 January a fresh install shows it with no setup.*

### Assumptions, to be put to the owner at G4

- Days away after a missed due day that hide no other due day: it waits again on return.
- Shifting the **next** due day by hand to a later or an earlier day still ahead does not end the wait. *With every N
  days it does, because the count would move under what stands on it; here nothing does.*
- Kept from the waiting row once the next calendar month has begun, the look-back counts it in that month, beside
  the month's own due day, and the month it left counts one fewer. *The rule every shifted day has.*

## Taken as read, and told to nobody as a question

- What #446 took as read holds here: today's page only; a day that holds anything does not wait; the menu offers what
  the due day's own does; nothing waits while days away cover today, or for a stopped commitment or an earlier
  rhythm; a day that slipped before the update waits from the first opening.
- **A weekday set and a weekly quota still never wait.**
- **The 31st in a shorter month** is due on that month's last day, as now, and waits from there.
- **A due day shifted into the next month and missed** waits from the day it was shifted to.
- A change of range or target after the slip ends the wait, as #446 has it.

## Terms landed in CONTEXT.md

None. *Waiting day* says "every N days" where it is now both; `spec-author` amends it.

## Layout

No layout question here (ADR-1057). The row is #446's, option C of its own round: the words "since Fri 25 Dec" in
the small grey a shifted row uses and the clock after them
(`openspec/changes/archive/2026-12-28-wait-for-an-interval-day/grill.md` § *Layout*).

## Facts the answers rest on

Found by a dispatched agent on #446's branch at 1633d80, not asked. Line numbers may have moved since:

- **What holds waiting to every N days today:** a guard and a bound of fewer than N days (`RosterWaiting.swift:10,
  :21`). A monthly wait has no interval, so the next due day itself has to bound it, and with the bound gone the
  search steps back past a due day that days away hid, which is what 3 asks for.
- **No span limit stands in the way of keeping:** the roster file sets none, and the record file bounds a shift for
  every N days alone.
- **The menu of a waiting row whose due day a hand shift had moved can miss free days**: the days offered are looked
  for around the day it landed on, and the roster's bounds run from the day it first came from
  (`DayScreen.swift:1551-1554, 1567-1580`).
- The rule for two shifts in a row, `shiftTook`, names no schedule and carries over.
- **To modify in what #446 wrote:** the first requirement of its `day-screen` delta, with its scenario "a commitment
  on any other schedule…", whose "Finances" on the 31st would now wait. The shipped requirement on shifting a
  weekday's or a month's due day has no sentence that a keeping's shift is not bound by it; the every-N-days one
  gained it.
- No other shipped scenario was found to meet a monthly waiting row, by reading and not by a run.
- A free day for a monthly due day is one in its own week, or one strictly between the due days either side.

## Left open

None the owner needs to answer. The three assumptions above are said to them at G4, where each can be taken back.
