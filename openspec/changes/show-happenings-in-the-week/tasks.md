**Anything that fails or surprises is a stop and a report, never a workaround** (`AGENTS.md` rule 5). That includes a
rebase conflict in this folder or in `openspec/specs/`, a scenario that cannot be written as a test without changing its
title, a carried test that has to be edited or turns red, and a signature that has to differ from `design.md` § *The
seam*. Three conflicts with #491 are none of these, and `design.md` § *What is shared with #491* says how each is
settled: ADR-1045's dated list, the end of `CONTEXT.md` § *Week screen*, and the code the two Stories share.

Rule 3 governs § 2 to § 5: take the next unticked box, write the one test named for it, its title the scenario's
verbatim, watch it fail, make it pass, then take the next. A test that passes as written is a guard: prove it by
breaking the rule its box names in a copy (`pnpm run kit -- --copy <name>`), watching it fail there. The tests go in one
new file, `WeekHappeningTests.swift`, each at fresh temporary places and never at a default.

## 1. Before a rule is written

- [x] 1.1 From the repo root, `CI=true pnpm run check:scenarios`, which exits 1 and lists every title where the bare command names only the next, reports exactly the 11 titles boxed in § 2 to § 5 uncovered and no other, on a branch rebased onto current `main`
- [x] 1.2 The types and members of `design.md` § *The seam* exist, a week answering no happenings for now and the happenings said to be kept; `DayScreen`'s opening of the happening place is the one both screens use; and every carried test passes unedited

## 2. The lines

- [x] 2.1 a happening has a line only in a week it came in, under the name it now has — catches a line for every happening in every week, or a name remembered from when it was noted; it holds no commitment and pages back a week, so it brings the paging rule of § 4 with it
- [x] 2.2 the happening lines stand under one heading in the order the happenings were made, a stopped one among them — catches the day screen's list, which has no stopped one, or the order noted
- [x] 2.3 a week nothing happened in holds no happenings, and a week with no row holds its happening lines alone — catches a heading over nothing, or days away read for a happening

## 3. What a line says

- [x] 3.1 a happening line says how many times the happening came on each day, one to come included, and in the week — catches the counts stopped at today, two alike counted once, or the figure counted over everything noted
- [x] 3.2 a happening line says a day in the words the happening's month calendar says it in — catches a day looked up in the look-back's calendars, or "0 times" on an empty day
- [x] 3.3 the day under a happening's mark is the day the day screen then stands on, with that happening's row — catches marks formed one place off their days

## 4. The weeks

- [x] 4.1 a week screen pages back to the week of its earliest occurrence, where no commitment is kept from so early a day — a guard, 2.1 having brought the rule: catches occurrences asked only where there is no commitment, a stopped happening left out of the paging, or a week offered for an occurrence inside the one shown
- [x] 4.2 the week on either side is answered with its happening lines, before it is paged there — catches lines formed for the week shown alone
- [x] 4.3 a week screen returned to says what has happened since, and keeps its week once nothing is left in it — catches the happening place read once, or read again by paging

## 5. Where a place cannot be read

- [x] 5.1 a week screen that cannot read its happenings says so, and shows its rows alone — catches a fault left unsaid, a week emptied by it, or a copy offered for a later version
- [x] 5.2 a week screen that cannot read its record or its roster still shows its happening lines and pages back to them — catches the early return of an unreadable record taking the happenings with it

## 6. The shell (ADR-1019: no rule the Kit does not state)

- [x] 6.1 The week draws its happening lines as `design.md` § *The shell* and § *What the shell draws* have them, on the page shown and on the two beside it, and a week with happening lines alone begins with their heading, with today's band behind them
- [x] 6.2 A tap on a happening's mark, and on a day of its line with no mark, opens that day on Day, and its name takes no tap: by a UI test that is not committed
- [x] 6.3 In dark, the number in a dot is the colour of the week's page, on today's band too, and a "10" keeps inside its column; on a happening's own page the marks look as before, by pictures before and after; the simulator's settings put back after
- [x] 6.4 VoiceOver's label of a line is the name and `timesReadAloud`, and of a day its `inWords`, with an action that opens it, by a UI test that is not committed
- [x] 6.5 The day screen and the week screen say happenings that cannot be read in one pair of sentences, drawn from `StoreLines.swift`; the week's card stands under the condition `design.md` § *The shell* names, read off two pictures that are not posted: with happenings a later version wrote and everything else kept, it says so alone and offers no copy; with both the record and the happenings unreadable, it says both
- [x] 6.6 `git diff --stat origin/main... -- src/DayByDay/` lists `WeekView.swift`, `LookBackMonths.swift`, `StoreLines.swift` and `ContentView.swift` alone, the last for the two sentences moved out; the app target builds for the simulator with no new warning, and `WalkthroughUITests` passes unedited

## 7. The records

- [x] 7.1 `git diff --stat origin/main... -- openspec/specs/` reports nothing (rule 2), and `CONTEXT.md` and ADR-1045 are as this folder's PR left them and say what shipped

## The walk

A fresh install on the real date, light; `pnpm run walk` uninstalls the app, so everything is typed in it. On Lists'
"Happenings" page make "Kopfweh" and then "Augenmigräne". On Day, in the week before the present one, note Kopfweh once
on its Tuesday and twice on its Thursday, and Augenmigräne once on its Saturday, each from the bolt and saved as the sheet
opens. Tick nothing: the lines of the day-one commitments have rings and faint dots and no green.

- [x] W.1 Week, paged to the week before the present one: under every commitment the heading "Happenings" and two lines. "Kopfweh 3x" has a black dot under Tuesday and a larger one with a white "2" under Thursday; "Augenmigräne 1x" has a dot under Saturday; both figures are small and grey, no other day of the two lines has a mark, and nothing in them is green.
- [x] W.2 Week, one more week back: the commitments' lines, and no heading "Happenings" and no line under them.
- [x] W.3 The week of W.1 at the largest accessibility text size, its list scrolled to the foot: each of the two names with its figure, large, and under it on a line of its own the same marks under the same days, no larger than in W.1. The text size is put back after.
- [ ] W.4 `phone:` On Week, the owner's present week, or the last one that has any, shows their own happenings under "Happenings", each dot under the day it came; a tap on one opens that day.
- [x] W.5 **The handover**: W.1 to W.3 on the final build are posted to the PR with `pnpm run walk -- --post-only <pr>` before hand-back, never with `gh pr comment --attach`, and the implementer ticks this box on that comment's URL: https://github.com/dbugmann-labs/daybyday/pull/501#issuecomment-8289242802

## 8. The gates and the archive handover

- [x] 8.1 `openspec validate show-happenings-in-the-week --strict` exits 0, and `pnpm run checks` is clean
- [x] 8.2 `pnpm run verify` is green, and `pnpm run kit -- --all` passes with 11 more tests than `origin/main` reports, both counts read off runs
- [ ] 8.3 **G7** — the reviewer's findings are answered, and the PR is rebased onto current `main`
- [ ] 8.4 **The archive handover — `implementer` ticks this in its last commit before the archive**, once every other box is ticked, W.4 by the conductor on the owner's word, and the walk comment's URL is in W.5. The janitor runs `openspec archive show-happenings-in-the-week --yes`, never a hand-applied version of the sync, then reads the spec diff: `week` alone moves, gaining three requirements with eight scenarios, changing four others that gain one scenario each but for the one on what cannot be read, and renaming one of those four. **Any other drift is a stop and a report, never a hand-edit**: the archive path is denied to every edit, so a box left unticked here cannot be reached afterwards.
