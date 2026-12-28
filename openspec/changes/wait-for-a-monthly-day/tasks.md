**Anything that fails or surprises is a stop and a report, never a workaround** (`AGENTS.md` rule 5): a
rebase conflict in this folder or in `openspec/specs/`, a scenario that cannot be written as a test
without changing its title, a carried test that has to be edited or turns red but for § 2.1's, or a Kit
signature that has to differ from `design.md` § *The seam*.

Rule 3 governs §§ 3–7: take the next unticked box, write the one test named for it — the title verbatim,
which `pnpm run check:scenarios` checks — watch it fail, make it pass, then the next. A test green when first
written, because an earlier box's code answers it, is shown red with the wrong implementation its box names
and is listed in the PR body with it.

## 1. Before a line is written

- [x] 1.1 From the repo root, `pnpm run check:scenarios` reports exactly the titles boxed in §§ 3–7 uncovered and no other
- [x] 1.2 The new tests go in new files under `src/DayByDayKit/Tests/DayByDayKitTests/`, using `KeepingTestSupport.swift`; every place a test opens is a fresh temporary one, never a default

## 2. The carried test

- [x] 2.1 The one sanctioned edit of a carried test: in "a commitment on any other schedule, one due every day and one stopped have no day waiting", in `DayScreenWaitingTests.swift`, "Finances" is stopped as "Nails" is, as the delta now says; its title and every expectation stay, and it is green before and after § 3's code

## 3. `day-screen` — which day of the month waits, and until when

- [x] 3.1 a day-of-month due day waits until the day before the next one, in the next month too, and is let go on it — catches a search that ends with the month, or after 28 or 30 days
- [x] 3.2 a day-of-month due day does not wait once a later one was kept, declined, short of its target or shifted away — catches a search that steps back past a later due day to one that holds nothing
- [x] 3.3 a day-of-month due day waits on while the next one is shifted, until the day that one left or was put on comes — catches the every-N-days rule, by which any later shift ends the wait, or a day left for one still ahead taken for one not yet come
- [x] 3.4 a day-of-month due day waits no longer once its commitment's day, rhythm or range is changed, or it is taken up again on a later day — catches a search through every era, now that no span bounds it
- [x] 3.5 a day-of-month due day waits again after days away that hid no due day — catches the wait ended by days away, or begun again after them as an every-N-days count is
- [x] 3.6 a day-of-month due day waits past days away that hid the next one, until one no days away hide comes — catches a limit of a month's length, or a hidden due day taken for one that came

## 4. Keeping it

- [x] 4.1 `day-screen`: a tick on a waiting day-of-month row moves its due day to the today, and no other due day — catches the days after counted on from the today
- [x] 4.2 `day-screen`: a day-of-month due day is kept where it waits after a shift, in the next month or on the day it had left, and both shifts stand — catches the person's shift replaced, or the day it had left still not due
- [x] 4.3 `commitment`: a keeping moves a day-of-month due day past the days a person may shift it to — catches a keeping held to the free days

## 5. Taking it back

- [x] 5.1 `day-screen`: a kept waiting day-of-month row unticked puts its due day back though a later one is kept or shifted, and not once the rhythm is changed — catches the every-N-days rule, by which a later record or shift leaves the due day where it was kept, or a later era forgotten with it

## 6. Its menu

- [x] 6.1 `day-screen`: a waiting day-of-month row a shift had moved offers every day its due day's own row offers — catches the days looked for around the day it waits since

## 7. `look-back`

- [x] 7.1 a day-of-month due day kept from its waiting row in the next month is counted there, and where it was due once unticked — catches a keeping counted in the month it was due

## 8. The records and the shell

- [x] 8.1 `git diff --stat origin/main...` names nothing under `openspec/specs/` (rule 2) and nothing under `src/DayByDay/`; `CONTEXT.md` and ADR-1070 are as this folder's PR left them, and not edited since G4
- [x] 8.2 The comments of `RosterWaiting.swift` and of `shiftDays` say what holds for a day of the month beside what holds for every N days

## 9. The gates and the archive handover

- [x] 9.1 `openspec validate wait-for-a-monthly-day --strict` exits 0, and `pnpm run checks` is clean but for `check:budgets`' warning on *A day view holds the commitments due on a date…*, carried over budget from `main`
- [x] 9.2 `pnpm run verify` green, and `swift test` in `src/DayByDayKit` passing with one more test for each box of §§ 3–7 than a run on `origin/main` reports, both read off runs
- [x] 9.3 **G7** — the reviewer's findings answered, and the PR rebased onto current `main`
- [x] 9.4 **The archive handover — `implementer` ticks this in its last commit before the archive**, on the evidence that every other box is ticked and the walk comment's URL is in W.5. The janitor runs `/opsx:archive` itself, never a hand-applied version of the sync it prints, then reads the spec diff: `day-screen`, `commitment` and `look-back` move, one requirement of `day-screen` under its new name, and no other spec file does. **Any other drift is a stop and a report, never a hand-edit** — the archive path is denied to every edit, so a box left unticked here cannot be reached afterwards.

## The walk

A fresh install, light, on the real date, the rhythm switch off. Nothing is made: the day-one "Finances", on
the 25th of the month, is walked as it stands, on any date but a 25th, when it is due and does not wait. "The
25th" below is the last one gone by. "Nails" and "Contact Lenses" may wait beside it with a clock of their own.

- [x] W.1 Today as installed — the "Finances" row in its usual place, below "Contact Lenses" where that has a row and above "Yuno", with "- since" and the 25th's weekday and date in small grey words, then the small clock in the name's colour.
- [x] W.2 The same day, that row ticked — its name grey and struck, "- from" and the 25th's weekday and date, the green check, no clock.
- [x] W.3 The 25th, paged back to — the "Finances" row says "- to" and today's weekday and date, the whole row faded.
- [x] W.4 Today, the row unticked, so that it waits again, and then declined with no reason from its long-press menu — "Finances" has no row, and the rows around it stand.
- [x] W.5 **The handover** — W.1–W.4, taken on the final build, are posted to the PR with `pnpm run walk -- --post-only <pr>`, never `gh pr comment --attach`, before hand-back, and this box is ticked on that comment's URL. https://github.com/dbugmann-labs/daybyday/pull/470#issuecomment-8156495379
