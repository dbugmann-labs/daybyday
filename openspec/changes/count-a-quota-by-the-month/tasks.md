**Anything that fails or surprises is a stop and a report, never a workaround** (`AGENTS.md` rule 5). That
includes a rebase conflict in this folder or in `openspec/specs/`, a scenario that cannot be written as a test
without changing its title, a carried test beyond those 1.2 names that has to be edited or turns red, and
a signature that has to differ from `design.md` § *The seam*.

Rule 3 governs § 2 and § 3: take the next unticked box, write the one test named for it, its title the
scenario's verbatim, watch it fail, make it pass, then take the next. A test that passes as written is a guard:
prove it by breaking the rule its box names in a copy (`pnpm run kit -- --copy <name>`), watching it fail there.
All of § 3 is guards, since the week screen does not change. § 2 reaches its look-back through
`CommitmentsScreen.lookBack(at:)`, § 3 its figure through `WeekScreen.week`.

## 1. Before a rule is written

- [x] 1.1 From the repo root, `pnpm run check:scenarios` reports exactly the 17 titles boxed in § 2 and § 3 uncovered and no other, on a branch rebased onto current `main`
- [x] 1.2 `LookBack.Week`, `LookBack.Month.weeks` and the test helper's `.week` line are gone, a month a quota holds alone still saying no fraction; the 23 tests of the scenarios this delta removes, each named in a REMOVED requirement of the shipped spec and in no block of the delta, are deleted; *a look-back says nothing between the lines either side of a boundary* is edited to its scenario as the delta has it, three months and no week; and every other carried test passes unedited

## 2. A quota's months

- [x] 2.1 a weekly quota's month says its kept days out of its quota in proportion to the month's days — catches a month of four weeks, which owes 20 in every month
- [x] 2.2 a weekly quota's month in progress owes through today and no further — catches the whole month owed from its first day, or the whole week from its Monday
- [x] 2.3 a weekly quota's months owe nothing before the day it is kept from or after the day it was kept until — catches a tick after the stop counted
- [x] 2.4 a month kept past its quota says the days kept, uncapped — catches a count capped at what is owed
- [x] 2.5 a month a weekly quota owes nothing in is still said, and a day kept in it counts — catches a line left out where nothing is owed
- [x] 2.6 a month two weekly quotas share owes both their parts, summed and rounded once — catches each part rounded on its own, or the newer quota taken for the whole month
- [x] 2.7 a month a weekly quota and a weekday set share says one count of both — catches the quota's kept or owed days left out of the line
- [x] 2.8 a weekly quota's month owes nothing for the days days away cover — catches days away owed as days kept
- [x] 2.9 a weekly quota's whole is owed for all its days at once, and can differ from the sum of its months — catches 38, the lines added up, and 41, the weeks
- [x] 2.10 a whole takes in a weekly quota's days and a weekday set's alike — catches 47, the lines or the weeks added up
- [x] 2.11 a weekly quota's look-back says a month in a gap as nothing out of nothing — catches the gap's days owed
- [x] 2.12 a month a weekly quota and a weekday set share says its declined days beside its one count — catches the declined count lost with the week line
- [x] 2.13 a whole two weekly quotas share owes for both their days, summed and rounded once — catches 36, each quota rounded on its own or the lines added up

## 3. The week's two rules, where they now stand

- [x] 3.1 a week screen says a week inside one month, across two months and across two years — catches the year said twice, or a month said in full
- [x] 3.2 a part week's figure rounds what the week owes to the nearest whole number — catches rounding down or up
- [x] 3.3 a week a gap cuts says its figure out of the days its quota holds, days to come included — catches the days to come left out, or the day kept before the stop
- [x] 3.4 a week two weekly quotas share says its figure out of both their parts, rounded once — catches the newer quota taken for the whole week

## 4. The shell (ADR-1019: no rule the Kit does not state)

- [x] 4.1 The month's card in `LookBackMonths.swift` draws the letters and the days and nothing under them, no divider and no empty space where the week rows were; the month line needs no change to say a quota's fraction, and VoiceOver reads it as it reads a tick's
- [x] 4.2 `git diff --stat origin/main... -- src/DayByDay/` lists `LookBackMonths.swift` and `LookBackView.swift` alone, the second for its comment on week rows; the app target builds for the simulator with no new warning, and `WalkthroughUITests` passes unedited

## 5. The code left behind, and the records

- [x] 5.1 Nothing in the look-back's walk speaks of a week or of a gap day's unit, and it holds one tally; `WeekQuota.standing` is unedited but for its comments
- [x] 5.2 Every comment in the Kit that names a look-back's week line, or points at `look-back` for what a week owes or how a week is said, says what is now so: `WeekQuota.swift`, `LookBackWords.swift`, `WeekScreen.swift`, `LookBack.swift` and `LookBackMonth.swift` have them
- [x] 5.3 `git diff --stat origin/main... -- openspec/specs/` reports nothing (rule 2), and `CONTEXT.md` and `docs/adr/` are as this folder's PR left them
- [x] 5.4 `docs/open-questions.md` says that *`LookBack.walkDays` does five jobs* and *A quota's look-back scrolls its whole out of sight* are settled by this Story: the conductor's commit, and a stop where it is missing

## 6. The gates and the archive handover

- [x] 6.1 `openspec validate count-a-quota-by-the-month --strict` exits 0, and `pnpm run checks` is clean
- [x] 6.2 `pnpm run verify` is green, and `pnpm run kit -- --all` passes, its count read off the run
- [ ] 6.3 **G7** — the reviewer's findings are answered, and the PR is rebased onto current `main`
- [ ] 6.4 **The archive handover — `implementer` ticks this in its last commit before the archive**, once every other box is ticked and the walk comment's URL is in W.5. The janitor runs `/opsx:archive` itself, never a hand-applied version of the sync it prints, then reads the spec diff: `look-back` loses seven requirements, gains four and changes three; `week` gains two and changes one; `day-screen` changes one word. **Any other drift is a stop and a report, never a hand-edit**: the archive path is denied to every edit, so a box left unticked here cannot be reached afterwards.

## The walk

A fresh install, walked on the simulator, light only; `pnpm run walk` uninstalls the app, so every tick is made on
the day screen, on past days reached by its day picker. All of it is on "Yuno", five times a week, on the day-one
roster since 4 September 2026. First tick it on today, on four days of November 2026, and on 5 and 7 October 2026;
then say days away over it from 12 through 18 October 2026, on Lists' "Days away" page.

- [x] W.1 Yuno's page as it opens: the present month open, its line saying the days ticked out of five times its days through today over seven, rounded, and nothing under the calendar's last row.
- [x] W.2 The same visit, November 2026 opened: "4/21" on its line, four green circles, no ring, and nothing under the calendar's last row.
- [x] W.3 The same visit, October 2026 opened: "2/17" on its line, 12 to 18 October faded, and nothing under the calendar's last row.
- [ ] W.4 `phone:` The owner's own Yuno page reads right, month by month, against what they remember of the last months.
- [x] W.5 **The handover**: W.1 to W.3 on the final build are posted to the PR with `pnpm run walk -- --post-only <pr>` before hand-back, never with `gh pr comment --attach`, and this box is ticked on that comment's URL. https://github.com/dbugmann-labs/daybyday/pull/495#issuecomment-8251307509
