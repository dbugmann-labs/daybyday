**Anything that fails or surprises is a stop and a report, never a workaround** (`AGENTS.md` rule 5): a
rebase conflict in this folder or in `openspec/specs/`, a scenario that cannot be written as a test
without changing its title, a carried test that has to be edited or turns red but for § 2's, a Kit
signature that has to differ from `design.md` § *The seam*, or something `design.md` § *What the shell
draws* shows that the system's own bar or list does not draw.

Two passes, one after the other in this worktree: **the Kit is §§ 1–6, the shell §§ 7–8 and the walk.** The
Kit's pass ends green and committed before the shell's begins. Both stop before § 9: 9.3 is the review's.

Rule 3 governs §§ 3–6: take the next unticked box, write the one test named for it — the title verbatim —
watch it fail, make it pass, then the next. A test green when first written, as the three about a place that
has gone will be, is shown red with the wrong implementation its box names and is listed in the PR body with it.

## 1. Before a line is written

- [x] 1.1 From the repo root, `pnpm run check:scenarios` reports exactly the thirty titles boxed in §§ 2.3 and 3–6 uncovered and no other
- [x] 1.2 The new tests go in new files under `src/DayByDayKit/Tests/DayByDayKitTests/`; every place a test opens is a fresh temporary one, never a default. "By something else" is a second store or the other screen opened at the same place

## 2. The carried tests — the only four that may be edited

- [x] 2.1 `DayScreenTests.swift`, "a day screen moved off today keeps the day it is showing when the app is shown again": shown on the same Monday, as the delta now says; every expectation stays
- [x] 2.2 `DayScreenTests.swift`, "a day screen shown again on a later day offers the way back to today from the day it stayed on": shown with something open over the day; every expectation stays
- [x] 2.3 a day screen shown again on a later day holds in its week strip the week of the day it then shows — the test of `DayScreenTests.swift` that ends "only where it was showing its today", retitled, its second screen now following and a third added; catches a strip that follows while something is open
- [x] 2.4 `DayScreenKeepingUndoTests.swift`, the loop over being shown and being returned to: the first closure drops the answer `shown` now gives, so both have one type; nothing else in it changes

## 3. The stores

- [x] 3.1 `record`: records kept through two record stores open at one place are both kept — catches a change made on the history read at opening
- [x] 3.2 `record`: a record store refuses a change where something else has written what it cannot read — catches bytes that cannot be read taken for an empty record and written over
- [x] 3.3 `record`: a whole history handed to a record store is refused where its place holds what it has not read — catches the guard put in the changes and not in the one write
- [x] 3.4 `record`: a record store whose place has gone keeps the next change on the history it holds — catches a missing file read as an empty record
- [x] 3.5 `commitment`: commitments taken on through two roster stores open at one place are both kept — catches a change made on the roster read at opening
- [x] 3.6 `commitment`: a roster store refuses a change where something else has written what it cannot read — catches the same for a roster
- [x] 3.7 `commitment`: a whole roster handed to a roster store is refused where its place holds what it has not read — catches a stop or a definition, which hand the store a whole roster, writing over it
- [x] 3.8 `commitment`: a roster store whose place has gone keeps the next change on the roster it holds — catches a missing file read as an empty roster
- [x] 3.9 `happening`: an occurrence and a happening kept through two happening stores open at one place are both kept — catches the loss the tabs would bring first
- [x] 3.10 `happening`: a happening store refuses a change where something else has written what it cannot read — catches the same for happenings
- [x] 3.11 `happening`: a happening store whose place has gone keeps the next change on what it holds — catches a missing file read as no happenings

## 4. A commitments screen's changes

- [x] 4.1 a commitment changed on a commitments screen keeps a shift made on a day screen since that screen was opened — catches a roster worked out from the lists the screen drew
- [x] 4.2 a commitment ticked on a day screen and then stopped on a commitments screen opened before the tick is still due that day — catches a stop judged on the record read at opening
- [x] 4.3 a commitment deleted on a commitments screen takes no other commitment's tick made since that screen was opened — catches an erasure written from the record read at opening
- [x] 4.4 a deletion a commitments screen takes back leaves a tick made on a day screen since that screen was opened — catches the record put back as it was at opening
- [x] 4.5 days away are refused over a day recorded on a day screen since the commitments screen was opened — catches a refusal judged on the record read at opening
- [x] 4.6 a happening made on a commitments screen loses no occurrence noted on a day screen since that screen was opened — catches a happening kept beside the occurrences read at opening
- [x] 4.7 Every act of `CommitmentsScreen` that keeps something in the three stores catches up as its first line, before it looks at a list or a store: read through one by one, and the acts named in the PR body

## 5. A commitments screen returned to

- [x] 5.1 `commitment`: a commitments screen returned to lists and looks back on what has been kept since it was opened — catches lists read again and a look-back still on the old record
- [x] 5.2 `commitment`: a commitments screen returned to goes on telling what it refused and asking what it asked — catches being returned to built on being shown
- [x] 5.3 `commitment`: a commitments screen returned to where a place can no longer be read lists what it listed and writes nothing there — catches a page emptied under the person, or a file they could still recover written over
- [x] 5.4 `commitment`: a commitments screen returned to does not start keeping a roster it was not keeping — catches a place opened anew before the app is shown
- [x] 5.5 `commitment`: a torn save is undone when a commitments screen is returned to — catches the three places read without the save in progress beside them
- [x] 5.6 `look-back`: a look-back asked for with a commitment read before a shift counts the shift — catches a look-back of the value handed in

## 6. A day screen's changes, and the app shown again

- [x] 6.1 a tick and a shift made on a day screen bring back no deleted commitment's record and lose no commitment defined since — catches a deletion undone by the next tick
- [x] 6.2 an occurrence noted on a day screen loses no happening made since the screen was opened — catches the same for happenings
- [x] 6.3 the app shown again on a later day with nothing open is to stand on the day, on that day — catches a day once moved to kept into the next morning
- [x] 6.4 the app shown again on the same day or an earlier one is to stand where it was — catches every return sent to Day
- [x] 6.5 the app shown again on a later day with something open over the day stays on that day, and what is entered is kept on it — catches a number typed before midnight dropped or kept on the next day
- [x] 6.6 the app shown again on a later day with something open over another page shows that day behind it — catches the day held back by a sheet that is not over it
- [x] 6.7 The comments of `DayScreen.shown`, of the week strip (which names the requirement by its old title) and of the three stores say what now holds

## 7. The shell

- [x] 7.1 `ContentView` draws the two tabs, the menu and the four pages as `design.md` §§ *The shell* and *What the shell draws* say; the trailing icons, their two destinations and what drove them are gone, and `Today` stays
- [x] 7.2 Choosing and tapping again do what § *The shell* says, and tell the screens what § *Returned to, under tabs* says; both are read off the selection's setter
- [x] 7.3 On being shown, what is open is read first; every living screen is still told of the day; the tab goes to Day exactly where the day screen answers so, and Lists keeps its page
- [x] 7.4 `CommitmentsView` draws one page of three, each with its own refusals, questions, sheets and footers and with no section header repeating the page's title; "New happening" and "New days away" are its plus; reorder mode ends on leaving by the bar
- [x] 7.5 `PageSlide`, the head, the week strip, the rows, every sheet, `BirthdaysView.swift`, `SettingsView.swift` and `LookBackView.swift` are untouched, and so is `DayByDayUITests/` once the walk is done
- [x] 7.6 The comments that stop being true are put right where the code moves: in `ContentView.swift` on the copy place ("the toolbar button below pushes"), the Birthdays screen ("the gift on the day screen opened"), the Settings button, the trailing group and the callers of `commitFocusedOneOffField`; in `CommitmentsView.swift` its own header and those on the days away and happenings sections
- [x] 7.7 The app target builds for the simulator with no new warning

## 8. The records

- [x] 8.1 `git diff --stat origin/main...` names nothing under `openspec/specs/` (rule 2); ADR-1071, ADR-1026 and `CONTEXT.md` are as this folder's PR left them and say what shipped
- [x] 8.2 `docs/open-questions.md` no longer holds the two entries this Story closes, *A commitments screen writes the record place from the copy it read* and *A commitment's look-back is built from the value handed in*: the conductor's commit, and a stop where it is missing

## The walk

A fresh install, light, on the real date, birthdays off, nothing swiped away. The bar's two buttons are the tab
bar's own: "Day" is also the spoken name of the date line.

- [x] W.1 Day as installed, on today — the bar with Day chosen and Lists beside it, "New one-off" above it, no icon at the top right.
- [x] W.2 Lists chosen — "Lists" over Commitments, Happenings and Days away, each with a symbol and a chevron, no Birthdays, and Settings in a card of its own with no chevron.
- [x] W.3 Commitments, scrolled to its end — the reorder and plus buttons at the top, nothing below the Stopped list, the bar over the foot.
- [x] W.4 Happenings as installed — "No happenings yet.", a plus at the top right, no "New happening" row.
- [x] W.5 Happenings after "Kopfweh" was made with the plus — its one row.
- [x] W.6 Days away as installed — "No days away yet.", a plus at the top right, no "New days away" row.
- [x] W.7 Days away after "Mallorca" was said with the plus, from tomorrow for three days over "Nails" — its one row.
- [x] W.8 Day, "Buy milk" typed in "New one-off" and not yet sent — the field and its green check above the keyboard, the bar covered.
- [x] W.9 Commitments' "Magnesium" opened under Lists, then Day chosen and "Magnesium" ticked there, then Lists chosen — its look-back still open, the whole and this month each counting one kept.
- [x] W.10 phone: swiping from day to day, slowly and fast, and going between the two tabs — no list jumps up or down as it lands, and each tab stands as it was left.
- [x] W.11 phone: birthdays on — the Birthdays row between Commitments and Happenings, its page with the bar and its search, and Lists tapped again from someone's page back to the menu.
- [x] W.12 phone: the app left on a page under Lists in the evening and opened the next morning — Day, on today; the page still stands under Lists. Not yet seen on the phone: accepted so at G7 on 2026-12-29, a miss to be mended on its own.
- [x] W.13 **The handover** — W.1–W.9, taken on the final build, are posted to the PR with `pnpm run walk -- --post-only <pr>`, never `gh pr comment --attach`, before hand-back, and the implementer ticks this on that comment's URL: https://github.com/dbugmann-labs/daybyday/pull/473#issuecomment-8168701207

## 9. The gates and the archive handover

- [x] 9.1 `openspec validate move-to-tabs --strict` exits 0, and `pnpm run checks` is clean but for `check:budgets`' warning on *A day screen re-reads its day…*, carried over budget from `main`
- [x] 9.2 `pnpm run verify` green, and `pnpm run kit -- --all` passing with thirty-two more tests than a run on `origin/main` reports, both read off runs: twenty-nine of them scenarios of this delta, one for a take-back that the roster place refuses, which put a deleted commitment's record back, one for a page being told to draw again when its screen is returned to, and one for two screens open over a roster kept before a commitment had an identity
- [x] 9.3 **G7** — the reviewer's findings answered, and the PR rebased onto current `main`
- [x] 9.4 **The archive handover — `implementer` ticks this in its last commit before the archive**, on the evidence that every other box is ticked, the `phone:` lines by the conductor on the owner's word, and the walk comment's URL is in W.13. The janitor runs `/opsx:archive` itself, never a hand-applied version of the sync it prints, then reads the spec diff: `day-screen`, `commitment`, `look-back`, `record` and `happening` move, one requirement of `day-screen` goes and comes back at its foot under its new name, and no other spec file moves. **Any other drift is a stop and a report, never a hand-edit** — the archive path is denied to every edit, so a box left unticked here cannot be reached afterwards.
