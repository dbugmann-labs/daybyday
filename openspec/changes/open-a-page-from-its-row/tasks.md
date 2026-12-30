**Anything that fails or surprises is a stop and a report, never a workaround** (`AGENTS.md` rule 5): a rebase
conflict in this folder or in `openspec/specs/`, a scenario that cannot be written as a test without changing its
title, a carried test that has to be edited or turns red, a Kit signature that has to differ from `design.md`
§ *The seam*, or something `design.md` § *What the shell draws* shows that the system's own menu or bar does not draw.

Two passes, one after the other in this worktree: **the Kit is §§ 1–3, the shell § 4 and the walk.** The Kit's pass
ends green and committed before the shell's begins. Both stop before § 6: 6.3 is the review's.

Rule 3 governs §§ 2–3: take the next unticked box, write the one test named for it — the title verbatim — watch it
fail, make it pass, then the next. A test green when first written is shown red with the wrong implementation its box
names, and is listed in the PR body with it.

## 1. Before a line is written

- [x] 1.1 #454, #456 and `chore/shrink-the-head` have merged and this branch is rebased onto the `main` that holds them; `ContentView` has three tabs and draws its own head
- [x] 1.2 From the repo root, `pnpm run check:scenarios` reports exactly the fourteen titles boxed in §§ 2–3 uncovered and no other
- [x] 1.3 The new tests go in new files under `src/DayByDayKit/Tests/DayByDayKitTests/`; every place a test opens is a fresh temporary one, never a default. No carried test is edited: none asserts what this delta changes

## 2. `commitment`

- [x] 2.1 a rhythm changed on a commitment handed as it was before a rename keeps the name it was renamed to — catches a new era formed from the commitment handed in, which writes the old name back
- [x] 2.2 what has read a commitments screen's lists or a look-back is told to read again once a commitment is renamed — catches lists assigned an equal value, which tells nobody
- [x] 2.3 what has read a commitments screen's lists is told to read again when the screen is returned to after another renamed a commitment — catches telling the readers of a look-back alone

## 3. `day-screen`

- [x] 3.1 a day screen offers a look-back from every row, whatever the row says and whichever day it is on — catches an offer tied to the decline's or the shift's
- [x] 3.2 a day screen offers and opens no look-back where it is not keeping its record, nor from a row of a day either side — catches a blank page, and a neighbour's row opening one
- [x] 3.3 a look-back opened from a past day's row, and from a row of a day to come, is the look-back of today — catches a screen opened as of the day shown
- [x] 3.4 a look-back opened from a past day's row says a commitment renamed and stopped since as it now is — catches a look-back of the row's own commitment
- [x] 3.5 a commitment changed on a look-back opened from a row is kept at the day screen's places and in its copy — catches the default places, or the copy place not handed on
- [x] 3.6 a commitment renamed on a look-back opened from its row is said by its new name there, on the day and on a commitments screen — catches a tick lost with the name it was made under
- [x] 3.7 what has read a day screen's day view is told to read it again when the screen is returned to after a rename — catches a day view assigned an equal value, which tells nobody
- [x] 3.8 changes made in turn on a look-back opened from a row, on its day screen and on a commitments screen all stand, none of the three returned to — catches any of the three writing what it read when it was opened
- [x] 3.9 a look-back opened from a row stands for a commitment stopped on a commitments screen, and says the day it was kept until — catches a look-back over the kept list alone
- [x] 3.10 a commitment deleted on a commitments screen has no look-back left, and a change asked of it brings nothing back — catches a change made on the roster read at opening
- [x] 3.11 after a restore, a look-back opened from a row is answered for a commitment the restored copy holds and for no other — catches a page's screen still on the roster from before the restore

## 4. The shell

- [x] 4.1 `ContentView`'s row menu is as `design.md` §§ *The shell* and *What the shell draws* say, on every row `offersLookBack` names and on no other; a tap still acts as it did, and a one-off's "Remove" is untouched
- [x] 4.2 The Day tab's stack holds at most the one page, opened after a one-off being typed is committed and the swipe settled, and every line of `design.md` § *When the page goes* holds, `whatIsOpen()` among them
- [x] 4.3 `LookBackView` has the pencil from both ways in; closing its sheet on Day tells the day screen it is returned to; `HappeningLookBackView` has none
- [x] 4.4 `CommitmentSheet` is one view opened from two places, moved nowhere, its title taking the name its own field starts from; `CommitmentsView.body` no longer reads `sheetTarget`, and its comment says why the other three stay
- [x] 4.5 The comments that stop being true are put right: `LookBackView`'s "Reached by a `NavigationLink` on `CommitmentsView`'s kept or stopped row", `CommitmentSheet`'s on how it is reached, and `rowView`'s on which rows carry a menu
- [x] 4.6 The head, the week strip, the day swipe, `PageSlide`, `WeekView`, `BirthdaysView.swift`, `SettingsView.swift` and the Meals page are untouched, and so is `DayByDayUITests/` once the walk is done
- [x] 4.7 The app target builds for the simulator with no new warning

## 5. The records

- [x] 5.1 `git diff --stat origin/main...` names nothing under `openspec/specs/` (rule 2), and `CONTEXT.md` is as this folder's PR left it and says what shipped
- [x] 5.2 `docs/open-questions.md` says of *A long press on a row with nothing in its menu ticks it…* that it holds for no commitment's row any more, of the redraw *not understood* on the commitments screen what it was, and holds the look-back Purpose that no delta can change: the conductor's commit, and a stop where it is missing

## The walk

A fresh install, light, on the real date, nothing swiped away. "The weekday's row" is the day-one commitment on named
weekdays that is due today: Gym on Monday, Wednesday and Saturday, Run on Tuesday, Thursday and Sunday, Public Pool on Friday.

- [x] W.1 The menu on the weekday's row, open — "Shift to" and "Decline", a line, "Look back", each with its symbol.
- [x] W.2 The menu on "Magnesium" after a tap ticked it — "Look back" alone with no line, the row above it still struck through with its check.
- [x] W.3 The menu on "Yuno", a weekly quota's — "Look back" alone.
- [x] W.4 The menu on the weekday's row, declined with "Sore knee" — the reason in grey, "Reason" and a red "Take back", "Look back", a line between the three parts.
- [x] W.5 The page of "Yuno" opened from that menu — its name large, the back arrow, the pencil at the top right, the bar with Day chosen.
- [x] W.6 The sheet from that pencil — "Change Yuno", its fields filled.
- [x] W.7 The page after "Yuno walk" was saved — the new name, nothing else changed.
- [x] W.8 The day after a swipe from the left edge — the row says "Yuno walk", and the list stands where it stood.
- [x] W.9 Commitments under Lists, then its row "Yuno walk" opened — the page there with the pencil too, the bar with Lists chosen.
- [x] W.10 The sheet from that pencil — "Change Yuno walk".
- [ ] W.11 phone: long presses with the thumb on a kept row and on an open one — the menu opens, nothing is ticked or unticked, and a tap still ticks.
- [ ] W.12 phone: the list scrolled to its end, a page opened from its last row, and back by a slow swipe from the edge — the day stands where it stood and no list jumps.
- [x] W.13 **The handover** — W.1–W.10, taken on the final build, are posted to the PR with `pnpm run walk -- --post-only <pr>`, never `gh pr comment --attach`, before hand-back, and the implementer ticks this on that comment's URL. https://github.com/dbugmann-labs/daybyday/pull/478#issuecomment-8215888217

## 6. The gates and the archive handover

- [x] 6.1 `openspec validate open-a-page-from-its-row --strict` exits 0, and `pnpm run checks` is clean
- [x] 6.2 `pnpm run verify` green, and `pnpm run kit -- --all` passing with fourteen more tests than a run on `origin/main` reports, both read off runs
- [ ] 6.3 **G7** — the reviewer's findings answered, and the PR rebased onto current `main`
- [ ] 6.4 **The archive handover — `implementer` ticks this in its last commit before the archive**, on the evidence that every other box is ticked, the `phone:` lines by the conductor on the owner's word, and the walk comment's URL is in W.13. The janitor runs `/opsx:archive` itself, never a hand-applied version of the sync it prints, then reads the spec diff: `day-screen` gains three requirements and `commitment` two, at their feet, and no other spec file moves. **Any other drift is a stop and a report, never a hand-edit** — the archive path is denied to every edit, so a box left unticked here cannot be reached afterwards.
