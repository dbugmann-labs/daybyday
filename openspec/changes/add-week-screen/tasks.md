**Anything that fails or surprises is a stop and a report, never a workaround** (`AGENTS.md` rule 5): a
rebase conflict in this folder or in `openspec/specs/`, a scenario that cannot be written as a test without
changing its title, a carried test that has to be edited or turns red, a Kit signature that has to differ from
`design.md` § *The seam*, or something `design.md` § *What the shell draws* shows that the system does not draw.

Two passes, one after the other in this worktree: **the Kit is §§ 1–6, the shell §§ 7–8 and the walk.** The
Kit's pass ends green and committed before the shell's begins. Both stop before § 9: 9.3 is the review's.

Rule 3 governs §§ 2–6: take the next unticked box, write the one test named for it — the title verbatim — watch
it fail, make it pass, then the next. A test green when first written is shown red with the wrong
implementation its box names, and is listed in the PR body with it.

## 1. Before a line is written

- [x] 1.1 The branch is rebased onto current `main`, and again whenever `read-a-day-in-the-calendar` (#451, PR #474) merges; a conflict in `CONTEXT.md` keeps both texts, any in `LookBack.swift` or `LookBackMonth.swift` keeps #451's and does 1.3 again on it
- [x] 1.2 From the repo root, `pnpm run check:scenarios` reports exactly the twenty-three titles boxed in §§ 2–6 uncovered and no other
- [x] 1.3 `LookBack` gives up its private chain and lookup for `WeekQuota`'s, a day's spoken words come from one function, and `Roster.groups(on:recordedIn:)` is formed from `entryGroups`, as `design.md` §§ *One path for what a day was* and *The day screen's groups* say: every carried test passes unedited, before the week screen exists
- [x] 1.4 The new tests go in new files under `src/DayByDayKit/Tests/DayByDayKitTests/`; every place a test opens is a fresh temporary one, never a default. What the month calendar says is asked through `CommitmentsScreen.lookBack(at:)`, never through what the two share

## 2. The week and what a day was

- [x] 2.1 a week screen says its week in words, and each day by its letter and its date — catches a week starting on Sunday, or a year left out
- [x] 2.2 a week at either end of the calendar holds seven letters, and no date past that end — catches a crash, or a week left short
- [x] 2.3 the week says what the month calendar says of a shifted day, a declined one and one that waited — catches the schedule asked with no shift, or a ring left on a day kept later
- [x] 2.4 the week says what the month calendar says of a week two rhythms share, one a gap cuts and one whose target changed — catches the newest era read for every day, or a record in a gap said
- [x] 2.5 the week says what the month calendar says of a weekly quota's part week, and of days away with and without a record — catches a quota's day said missed, or a kept day hidden
- [x] 2.6 a week screen says no outcome on a due today until it is kept or declined, and none on a day to come — catches a ring on today, a dot on a day to come, or its record said
- [x] 2.7 a week screen says a day in the words the month calendar says it in — catches words of the week's own

## 3. The rows and their groups

- [x] 3.1 a commitment has a row only in a week that counts a day of it — catches a row for every commitment on the roster, or none for one stopped on the Monday
- [x] 3.2 a commitment stands once in a week its rhythm changed in or it was stopped and taken up again in, under its present name — catches a row for each era
- [x] 3.3 a week screen's groups and rows stand in the day screen's order, those under no category last — catches an order read off the rows alone
- [x] 3.4 a commitment stands in the group the day screen shows it in on the last day of the week it was kept on — catches the newest era's category read for every week, or the first day's
- [x] 3.5 a weekly quota's row says the days kept out of what the week owes — catches a day to come counted as kept, a figure held at five, or none for a number
- [x] 3.6 a part week's figure is out of the part it owes, and a row no weekly quota holds says none — catches the quota said whole

## 4. Paging

- [x] 4.1 a week screen opens on the present week and pages back to the week its earliest commitment began in, and no further — catches a stopped commitment left out of the earliest, or a week without a row skipped
- [x] 4.2 a week screen whose commitments all begin after its week, or that has none, offers no other week — catches an arrow to a week before anything began
- [x] 4.3 the week on either side is answered whole, and paging there shows that same week — catches a neighbour formed without its rows

## 5. Returned to, and shown again

- [x] 5.1 a week screen returned to keeps its week and says what has been kept since — catches a screen that never reads again, or reads at every page
- [x] 5.2 a week screen returned to after its earliest commitment was deleted keeps its week and offers only the one after — catches the week moved under the person
- [x] 5.3 a week screen shown again on the same day keeps its week, and on a later day stands on the present one — catches a week after the present one left standing when the clock goes back
- [x] 5.4 a week screen asked for the present week shows it, and stays where it shows it already — catches a way back of one week

## 6. What cannot be read, and nothing written

- [x] 6.1 a week screen that cannot read its record or its roster says which, as the day screen does, and shows no row — catches an unreadable record drawn as a week missed
- [x] 6.2 a week screen shows no row while a restore or a save left unfinished stands beside its record — catches half a restore drawn as the record
- [x] 6.3 a week screen leaves every place byte for byte as it was, one it cannot read among them — catches an earlier form moved up, or an unfinished save undone

## 7. The shell

- [x] 7.1 The Week tab stands between Day and Lists, and is formed, returned to, shown again and tapped again as `design.md` § *The shell* says; leaving it for Day or Lists tells those two what it told them before
- [x] 7.2 `WeekView.swift` draws `design.md` § *What the shell draws*, and reads every day, mark, figure and arrow off the Kit; no date is reckoned in the shell
- [x] 7.3 The lines about the record, the roster and the copy are one view that the day screen and the week draw, and the day screen looks as it did
- [x] 7.4 At the largest text all seven columns stand on the screen, no number is cut and no name covers a mark, read off a run on this worktree's own simulator
- [x] 7.5 VoiceOver reaches a row's name with its figure, then each of its seven days in the Kit's words, and nothing of the two pages beside, checked as the labels a UI test reads, by a test that is not committed
- [x] 7.6 `WalkthroughUITests` passes unedited, and the app target builds for the simulator with no new warning

## 8. The records

- [x] 8.1 `git diff --stat origin/main...` names nothing under `openspec/specs/` (rule 2); ADR-1045 and `CONTEXT.md` are as this folder's PR left them and say what shipped

## The walk

A fresh install, light, on the real date, birthdays off. The day-one roster began on 4 September 2026 and has no
groups. First, under Lists, put Creatine and Magnesium under "Supplements" and Gym, Run and Yuno under "Sport". Then,
on Day, in the week before this one: tick most of what is due, leave two due days alone, decline Gym once with a
long press, and tick Yuno on four days. Tick two rows on today as well. If the walk runs early in a week, little
stands in the present one, and that is right.

- [x] W.1 Week chosen, on the present week — the three tabs with Week between Day and Lists, the week's words with the arrow after faded, today's letter and number in blue over a light band, a green dot on what was ticked today, nothing on a due today not ticked and nothing on the days to come.
- [x] W.2 The week before, reached by its arrow — green dots, rings, one dash and small faint dots in one picture, "Yuno 4/5", the headings "Supplements" and "Sport", the rest last with no heading, both arrows in blue and no band.
- [x] W.3 The first week, "31 Aug – 6 Sep 2026", reached by the arrow — the arrow before faded, nothing under Monday to Thursday, and "Yuno 0/2".
- [x] W.4 The week before at the largest text — each name above its seven marks, all seven days on the screen under their numbers.
- [ ] W.5 phone: swiping from week to week, slowly and fast, and going between the three tabs — the days and the list slide together under words that stand still, no empty list shows, and each tab stands as it was left.
- [x] W.6 **The handover** — W.1 to W.4, taken on the final build, are posted to the PR with `pnpm run walk -- --post-only <pr>`, never `gh pr comment --attach`, before hand-back, and the implementer ticks this on that comment's URL https://github.com/dbugmann-labs/daybyday/pull/476#issuecomment-8183902479

## 9. The gates and the archive handover

- [x] 9.1 `openspec validate add-week-screen --strict` exits 0, and `pnpm run checks` is clean, with no budget warning
- [x] 9.2 `pnpm run verify` green, and `pnpm run kit -- --all` passing with twenty-three more tests than a run on `origin/main` reports, both read off runs
- [ ] 9.3 **G7** — the reviewer's findings answered, and the PR rebased onto current `main`
- [ ] 9.4 **The archive handover — `implementer` ticks this in its last commit before the archive**, on the evidence that every other box is ticked, W.5 by the conductor on the owner's word, and the walk comment's URL is in W.6. The janitor runs `/opsx:archive` itself, never a hand-applied version of the sync it prints, then reads the spec diff: `openspec/specs/week/spec.md` alone appears, with ten requirements and twenty-three scenarios, and no other capability moves. **Any other drift is a stop and a report, never a hand-edit**: the archive path is denied to every edit, so a box left unticked here cannot be reached afterwards.
