**Anything that fails or surprises is a stop and a report, never a workaround** (`AGENTS.md` rule 5): a rebase
conflict in this folder or in `openspec/specs/`, a scenario that cannot be written as a test without changing its
title, a carried test that has to be edited or turns red, a Kit signature that has to differ from `design.md`
§ *The seam*, or something `design.md` § *What the shell draws* shows that the system's own list does not draw.

Two passes, one after the other in this worktree: **the Kit is §§ 1–5, the shell § 6 and the walk.** The Kit's pass
ends green and committed before the shell's begins. Both stop before § 8: 8.3 is the review's.

Rule 3 governs §§ 2–5: take the next unticked box, write the one test named for it — the title verbatim — watch it
fail, make it pass, then the next. A test green when first written is shown red with the wrong implementation its box
names, and is listed in the PR body with it.

## 1. Before a line is written

- [x] 1.1 #452, #454, #456 and `chore/shrink-the-head` have merged and this branch is rebased onto the `main` that holds them
- [x] 1.2 From the repo root, `pnpm run check:scenarios` reports exactly the eighteen titles boxed in §§ 2–5 uncovered and no other
- [x] 1.3 The new tests go in one new file under `src/DayByDayKit/Tests/DayByDayKitTests/`; every place a test opens is a fresh temporary one, never a default. No carried test is edited: none asserts what this delta adds

## 2. What a finished group is

- [x] 2.1 a group is finished where every row is kept, declined, moved to another day or of a weekly quota already reached — catches a rule on kept rows alone, and one that asks a quota's week also of a row kept today
- [x] 2.2 a group with one row left to do is not finished, whatever is left — catches a rule that asks whether a row holds a record, or whether it offers anything
- [x] 2.3 a group under no category is never folded, with every row of it kept — catches the group without a heading put away with nothing to bring it back
- [x] 2.4 only the today's groups are folded, and the today's are said alike from the day beside it — catches an answer about the day shown in place of the group's own day

## 3. When finished groups fold unasked

- [x] 3.1 a group whose last row is done stands open until the app is left, and is folded once it is shown again — catches a group folded under the finger, and one folded only while today is shown
- [x] 3.2 the app shown again without having been left folds no group — catches folding in `shown`, which the Control Centre reaches too
- [x] 3.3 a day screen opened folds a finished group that the one before it held open — catches a launch that shows every row, and what was unfolded kept somewhere
- [x] 3.4 an app left with something open folds no group, nor once that is closed — catches a leaving remembered and made good later
- [x] 3.5 a day screen shown on a later day folds the groups finished on that day and no other — catches yesterday's words carried over, and a new today asked only after the app was left
- [x] 3.6 a day screen shown on a later day with something open holds that day's groups open — catches a group that folds behind a sheet

## 4. Folding by hand

- [x] 4.1 a folded group is unfolded when asked and folded when asked again, and nothing is kept of it — catches every group turned at once, rows taken out of the day view, and a fold written to a place
- [x] 4.2 a group folded and one unfolded by hand stand as they were after another day and another tab, until the app is left — catches what is folded forgotten or worked out again whenever the day view is formed
- [x] 4.3 asked to fold a group that is not finished, one under no category or one of another day, a day screen changes nothing — catches a word folded early that puts its group away the moment it is finished

## 5. Something left to do again

- [x] 5.1 a folded group left short by a tick taken back on another day stands open, and still does once the tick is made again — catches the check made only while today is shown
- [x] 5.2 a commitment put into a folded group opens it where its day is open, and leaves it folded where its day is kept — catches a group told by its commitments
- [x] 5.3 a group whose only row left to do is deleted, stopped or put under days away is finished and stands open — catches a group folded on the way back from Lists
- [x] 5.4 a folded group stays folded when a commitment in it is renamed, and stands open under another word — catches a fold that follows the name or the old word
- [x] 5.5 after a restore a folded group stands open where the copy leaves something to do in it, and a group the copy finishes stands open too — catches a way back that forms the day view past the check

## 6. The shell

- [x] 6.1 A group's heading, its rows, the slide, none under Reduce Motion, and the air below are as `design.md` §§ *The shell* and *What the shell draws* say, on all three pages of the swipe, the headings of birthdays, one-offs and happenings untouched
- [x] 6.2 At `background`, and at no other phase, the day screen is told that the app is left with what is open, after the one-off field and the swipe have been settled
- [x] 6.3 The app left from a row's page standing on the Day tab, and from Lists, opens with the finished groups folded; left from a number's sheet it does not: driven on the simulator
- [x] 6.4 With every group folded and a list longer than the screen, Day tapped again comes back to the top: driven on the simulator
- [x] 6.5 VoiceOver's words are as `design.md` § *The shell* says, and read off the accessibility tree
- [x] 6.6 The comment on `scrollToTop` and the one on the heading's measured insets say what now holds; the head, the week strip, the day swipe, `PageSlide`, every row and sheet and every other file of the target are untouched, and so is `DayByDayUITests/` once the walk is done
- [x] 6.7 The app target builds for the simulator with no new warning

## 7. The records

- [x] 7.1 `git diff --stat origin/main...` names nothing under `openspec/specs/` (rule 2), and `CONTEXT.md` and ADR-1045 are as this folder's PR left them and say what shipped

## The walk

A fresh install, light, on the real date, nothing swiped away. First, under Lists, "Creatine" and "Magnesium" are put under
"Supplements" and "Weight" and "Yuno" under "Body". "Left" is the home button, "opened" the icon.

- [x] W.1 "Creatine" and "Magnesium" ticked — "Supplements" with an arrow pointing down at the very right and no check, its two rows struck through; "Body" with neither.
- [x] W.2 The app left and opened — "Supplements" one line with a green check and the arrow pointing right, no card; "Body" open, "Weight" and "Yuno" under it.
- [x] W.3 That line tapped at its middle — the two rows there again, struck through, the arrow down, no check.
- [x] W.4 "Weight" entered and "Yuno" ticked, the app left and opened — two lines, one under the other, then the rows without a heading in their card with more air above it.
- [x] W.5 The day before, reached by the week strip, "Creatine" and "Magnesium" ticked there — both rows there, no arrow and no check on a heading.
- [x] W.6 The same day as W.4 at the largest text size, "Supplements" unfolded — a heading with its arrow and a line with its check and arrow, nothing cut off.
- [x] W.7 phone: the app left and opened by the home gesture and by the lock button — finished groups are lines from the first moment, nothing is seen to move; the Control Centre pulled down and closed folds nothing.
- [x] W.8 phone: a line and its heading tapped with the thumb, then slow and fast swipes between today with folded groups and yesterday — the rows slide, today looks beside yesterday as it lands, and no list jumps.
- [x] W.9 **The handover** — W.1–W.6, taken on the final build, are posted to the PR with `pnpm run walk -- --post-only <pr>`, never `gh pr comment --attach`, before hand-back, and the implementer ticks this on that comment's URL. https://github.com/dbugmann-labs/daybyday/pull/481#issuecomment-8236213267

## 8. The gates and the archive handover

- [x] 8.1 `openspec validate fold-a-finished-group --strict` exits 0, and `pnpm run checks` is clean
- [x] 8.2 `pnpm run verify` green, and `pnpm run kit -- --all` passing with nineteen more tests, one of them the review's and no scenario's, than a run on `origin/main` reports, both read off runs
- [x] 8.3 **G7** — the reviewer's findings answered, and the PR rebased onto current `main`
- [x] 8.4 **The archive handover — `implementer` ticks this in its last commit before the archive**, on the evidence that every other box is ticked, the `phone:` lines by the conductor on the owner's word, and the walk comment's URL is in W.9. The janitor runs `/opsx:archive` itself, never a hand-applied version of the sync it prints, then reads the spec diff: `day-screen` gains four requirements at its foot, and no other spec file moves. **Any other drift is a stop and a report, never a hand-edit** — the archive path is denied to every edit, so a box left unticked here cannot be reached afterwards.
