**Anything that fails or surprises is a stop and a report, never a workaround** (`AGENTS.md` rule 5). That
includes a rebase conflict in this folder or in `openspec/specs/`, a scenario that cannot be written as a test
without changing its title, a carried test beyond those 1.2 names that has to be edited or turns red, and
a signature that has to differ from `design.md` § *The seam*.

Rule 3 governs § 2 to § 6: take the next unticked box, write the one test named for it, its title the scenario's
verbatim, watch it fail, make it pass, then take the next. A test that passes as written is a guard: prove it by
breaking the rule its box names in a copy (`pnpm run kit -- --copy <name>`), watching it fail there. Every test
reaches its look-back through `CommitmentsScreen.lookBack(at:)`.

## 1. Before a rule is written

- [x] 1.1 From the repo root, `pnpm run check:scenarios` reports exactly the 12 titles boxed in § 2 to § 6 uncovered and no other, on a branch rebased onto current `main`
- [x] 1.2 The types and members of `design.md` § *The seam* exist, a month holding its days and each day answering no occurrence for now; the three carried tests that build a `HappeningLookBack.Month` to compare with (the counts of each month, the turn of the year, the occurrence after today) compare its name and its count instead; and every other carried test passes unedited
- [x] 1.3 `LookBack.Month.rows` and `Happenings.occurrences(of:on:)` take their layout and their order from the two functions now shared, and no carried test of either changes

## 2. The months and their days

- [x] 2.1 a happening's look-back says a month calendar for each month it counts, one with no occurrence among them — catches an empty month left without a calendar, or a stop that ends the months
- [x] 2.2 a happening's month calendar says every day of its month in the place of its weekday, Monday first — catches a week begun on Sunday, or a sixth row lost

## 3. How many times

- [x] 3.1 a happening's month calendar says how many times the happening came on each day — catches occurrences alike counted once, or another happening's counted in

## 4. Still to come

- [x] 4.1 a happening's month calendar says the days after today as still to come, and none before the earliest occurrence — catches a commitment's fade carried over to the days before the first
- [x] 4.2 a day after today that holds an occurrence is not still to come in a happening's month calendar — catches the date alone deciding it
- [x] 4.3 days away change nothing a happening's month calendar says — catches a day read as a commitment's is

## 5. What a day says

- [x] 5.1 a happening's month calendar reads out a day's occurrences earliest first, those with no time last — catches the list's order, or that order reversed
- [x] 5.2 a happening's month calendar reads out an occurrence's note whole, every line break kept — catches the two lines cut in the Kit
- [x] 5.3 a happening's month calendar reads out the days the happening came on and no other, one after today included — catches a read-out of an empty today, or none for a day to come
- [x] 5.4 a happening's month calendar says a day in words as its date, whether it is today, and how many times it came — catches "0 times" said of an empty day, or "1 times"
- [x] 5.5 a happening's month calendar says a day read out aloud with each occurrence's time and note — catches the date said twice, or the list's order

## 6. What a month is

- [x] 6.1 two of a happening's month calendars that say a day differently are not the same, however alike their lines — catches an equality over the month's name and count

## 7. The shell (ADR-1019: no rule the Kit does not state)

- [x] 7.1 The happening's page draws its months as `design.md` § *The shell* and § *What the shell draws* have them: lines that open and shut, the newest open as the page opens, the marks, the pill, the bubble and its taps; `LookBackGridLine` is gone, and "Since", the count, the list and "Nothing noted yet." are as they were
- [x] 7.2 Gym's page before and after this diff, on one simulator and the same record, in light and in dark, with a day tapped: the pictures are the same but for the clock
- [x] 7.3 A tap on a day evaluates neither `HappeningLookBackView.body` nor a month's card again, read off a `Self._logChanges()` that is not committed
- [x] 7.4 With a bubble open, a card of the list, folded or with nothing to unfold, and another month's line leave it standing, a folded card and the line still taking one tap as before; and an occurrence taken back on the Day tab takes its mark and its bubble with it, by a UI test that is not committed
- [x] 7.5 In dark, and at the largest accessibility text size on a 375 pt phone: the number in a dot is legible on and off the pill, a "10" stands inside its mark, and the bubble keeps inside the cards' edges with each note under its time; the simulator's settings put back after
- [x] 7.6 VoiceOver's label of a day is `inWords`, a tapped day's `readAloud`, and a day it did not happen on is no button, by a UI test that is not committed
- [x] 7.7 `git diff --stat origin/main... -- src/DayByDay/` lists `LookBackMonths.swift` and `LookBackView.swift` alone; the app target builds for the simulator with no new warning, and `WalkthroughUITests` passes unedited

## 8. The records

- [x] 8.1 `git diff --stat origin/main... -- openspec/specs/` reports nothing (rule 2), and `CONTEXT.md` and ADR-1045 are as this folder's PR left them and say what shipped

## The walk

A fresh install, walked on the simulator, light only; `pnpm run walk` uninstalls the app, so everything is typed
in it. On Lists' "Happenings" page make "Kopfweh" and "Augenmigräne". Then, on the day screen, note "Kopfweh" on
8 December 2026 at 18:40 with the note "Behind the left eye, then both sides until late in the evening, and gone by
the next morning", on that day again at 07:15 with "Woke up with it.", on 20 December 2026 with no time and no note,
and on today at the time the sheet offers. Note nothing of "Augenmigräne".

- [x] W.1 Kopfweh's page as it opens: "Since" 8 December 2026; the present month open and saying "1 time", today's number in the accent colour over a dark dot with no number in it, every day before today at full strength and every day after it, where the month has any left, faded; December 2026 shut and saying "3 times"; under them "4 times" and the first card of the list.
- [x] W.2 The same visit, December 2026 opened and its 8th tapped: that number and a dot with "2" in it on a dark pill, and a bubble at the day saying "07:15" beside "Woke up with it.", "18:40" beside two lines of the longer note, the second ending in "…", and "8 December 2026"; the 20th over a dot with no number, no green anywhere, and no day of the month faded.
- [x] W.3 Augenmigräne's page: its name and "Nothing noted yet.", and no "Since", no months and no count.
- [x] W.4 `phone:` On the page of one of the owner's own happenings, open and shut its months and tap a day it happened on: each tap meets the day it means, and what it says is what they noted.
- [x] W.5 **The handover**: W.1 to W.3 on the final build are posted to the PR with `pnpm run walk -- --post-only <pr>` before hand-back, never with `gh pr comment --attach`, and the implementer ticks this box on that comment's URL: https://github.com/dbugmann-labs/daybyday/pull/498#issuecomment-8286136517

## 9. The gates and the archive handover

- [x] 9.1 `openspec validate add-happening-month-calendar --strict` exits 0, and `pnpm run checks` is clean
- [x] 9.2 `pnpm run verify` is green, and `pnpm run kit -- --all` passes with 12 more tests than `origin/main` reports, both counts read off runs
- [x] 9.3 **G7** — the reviewer's findings are answered, and the PR is rebased onto current `main`
- [x] 9.4 **The archive handover — `implementer` ticks this in its last commit before the archive**, once every other box is ticked, W.4 by the conductor on the owner's word, and the walk comment's URL is in W.5. The janitor runs `openspec archive add-happening-month-calendar --yes`, never a hand-applied version of the sync, then reads the spec diff: `happening` alone moves, gaining six requirements and 12 scenarios and changing one requirement. **Any other drift is a stop and a report, never a hand-edit**: the archive path is denied to every edit, so a box left unticked here cannot be reached afterwards.
