**Anything that fails or surprises is a stop and a report, never a workaround** (`AGENTS.md` rule 5). That includes a
rebase conflict in this folder or in `openspec/specs/`, a scenario that cannot be written as a test without changing its
title, a carried test that has to be edited or turns red, and a signature that has to differ from `design.md` § *The
seam*. The one conflict that is none of these is ADR-1045's dated list: keep both entries, newest first.

Rule 3 governs § 2 and § 3: take the next unticked box, write the one test named for it, its title the scenario's
verbatim, watch it fail, make it pass, then take the next. A test that passes as written is a guard: prove it by
breaking the rule its box names in a copy (`pnpm run kit -- --copy <name>`), watching it fail there.

## 1. Before a rule is written

- [x] 1.1 From the repo root, `pnpm run check:scenarios` reports exactly the 10 titles boxed in § 2 and § 3 uncovered and no other, on a branch rebased onto current `main`
- [x] 1.2 The type and members of `design.md` § *The seam* exist and answer no direction for now, and every carried test passes unedited

## 2. The month calendar, through `CommitmentsScreen.lookBack(at:)`

- [x] 2.1 a month calendar says a due day went later from the day a shift took it from, and nothing of the day it landed on — catches 31 August compared with 1 September by day number, or a mark on the landing day
- [x] 2.2 a month calendar says a due day went earlier from a day it was shifted back from, into the month before too — catches an arrow that always points later, or the count's moved due days marked too
- [x] 2.3 a month calendar says which way a due day went from each of two days it left one after the other — catches one sign for the whole chain, or both read off its first and last day
- [x] 2.4 a month calendar says nothing of a day a due day came back to, or a person shifted it on from — catches every shift's two ends marked, or the later of two days that lead to each other
- [x] 2.5 a month calendar says which way a due day went from a day after today, which stays not counted — catches a sign held back until its day is counted, or a coming day given an outcome with it
- [x] 2.6 a month calendar says of no day the commitment is not kept on that a due day went from it — catches a shift read off the newest era whichever era holds the day
- [x] 2.7 two look-backs that say differently which way a due day went are not the same, and neither are their calendars — catches an equality over the months' readings alone; it passes as written, so prove it as a guard

## 3. The week, through `WeekScreen.week`

- [x] 3.1 the week says which way a due day went from a day, one to come included, as the month calendar does — catches the week's stop at today taking the sign with it
- [x] 3.2 the week says which way a due day went from a day in a month that has no calendar yet — catches a sign looked up in the look-back's calendars
- [x] 3.3 the week says no due day went from a day after the one a commitment was kept until — catches the newest era asked of every day of the week

## 4. The shell (ADR-1019: no rule the Kit does not state)

- [x] 4.1 Both screens draw the arrow as `design.md` § *The shell* and § *What the shell draws* have it, from one view, and no other mark, number or row moves by it
- [x] 4.2 A coming day's arrow is faded on both screens, takes no tap in the calendar, and in the week leaves its column opening that day: read off pictures of an uncommitted UI test or preview, with a shifted day after today that the present month and the present week both hold
- [x] 4.3 In dark, and at the largest accessibility text size, the arrow is told from the dash and the ring at a glance, on and off the pill; the simulator's settings put back after
- [x] 4.4 VoiceOver says of a shifted day what it said before, on both screens, tapped and not, by an uncommitted UI test
- [x] 4.5 `git diff --stat origin/main... -- src/DayByDay/` lists `LookBackMonths.swift` and `WeekView.swift` alone; the app target builds for the simulator with no new warning, and `WalkthroughUITests` passes unedited

## 5. The records

- [x] 5.1 `git diff --stat origin/main... -- openspec/specs/` reports nothing (rule 2), and `CONTEXT.md` and ADR-1045 are as this folder's PR left them and say what shipped

## The walk

A fresh install, walked on the simulator, light only; `pnpm run walk` uninstalls the app, so everything is done in it.
"Gym" (Monday, Wednesday, Saturday) is on the day-one roster since 4 September 2026. On the day screen, reached by its
day picker, shift Gym's Monday 14 December 2026 to "Tue 15 Dec" from the row's long press, tick it on that Tuesday, and
shift its Saturday 26 December 2026 to "Thu 24 Dec". Tick nothing else of Gym.

W.4 cannot be done on fixed dates: a due day is kept late on today alone. So on Lists define "Water filter", a tick,
every 3 days, kept from four days before today. On the day screen shift it from that day to two days before today, by
its row there; then tick its row on today, which waits since that day; and only then shift its next due day, three days
after today, to the day after it. Walked on a Friday, the three days are the
Monday, the Wednesday and the Friday of `grill.md` 8; on any other day the weekdays differ and the picture shows the same.

- [x] W.1 Gym's page, December 2026 opened by its line and no day tapped: a grey arrow pointing right under 14, a green dot under 15, a grey arrow pointing left under 26, a ring under 24, and no mark under 25.
- [x] W.2 The same visit, 14 tapped: the number and its arrow on a dark pill, the arrow grey as the ring is, and a bubble saying "to Tue 15 Dec" over "14 December 2026"; the arrow under 26 as it was.
- [x] W.3 Week, paged back to "14–20 Dec 2026": on Gym's line an arrow pointing right under M 14, a green dot under T 15, rings under W 16 and S 19, and faint dots under the other three days.
- [x] W.4 Water filter's page, no day tapped: arrows pointing right under the days four and two days before today, a green dot under today, and no mark under the two days between; and, faded with its number, an arrow pointing right under the day three days after today, which today's month does not hold on its last three days: the picture then goes without it, and its comment says so. Where the first of these falls in the month before, that month is opened too, and where the two do not fit one picture a second one named for this box shows it.
- [x] W.5 `phone:` On Day, shift one of the owner's own due days from its row's long press, then open that commitment's page: the day it left shows the arrow, pointing the way it went, and is found without a tap.
- [x] W.6 **The handover**: W.1 to W.4 on the final build are posted to the PR with `pnpm run walk -- --post-only <pr>` before hand-back, never with `gh pr comment --attach`, and the implementer ticks this box on that comment's URL: https://github.com/dbugmann-labs/daybyday/pull/499#issuecomment-8286467725

## 6. The gates and the archive handover

- [x] 6.1 `openspec validate mark-a-moved-day --strict` exits 0, and `pnpm run checks` is clean
- [x] 6.2 `pnpm run verify` is green, and `pnpm run kit -- --all` passes with 10 more tests than `origin/main` reports, both counts read off runs
- [ ] 6.3 **G7** — the reviewer's findings are answered, and the PR is rebased onto current `main`
- [ ] 6.4 **The archive handover — `implementer` ticks this in its last commit before the archive**, once every other box is ticked, W.5 by the conductor on the owner's word, and the walk comment's URL is in W.6. The janitor runs `openspec archive mark-a-moved-day --yes`, never a hand-applied version of the sync, then reads the spec diff: `look-back` gains one requirement with seven scenarios and changes one sentence of one other, whose five scenarios stay; `week` gains one sentence and three scenarios in one requirement, whose five scenarios stay; no other capability moves. **Any other drift is a stop and a report, never a hand-edit**: the archive path is denied to every edit, so a box left unticked here cannot be reached afterwards.
