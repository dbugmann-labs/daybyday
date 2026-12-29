**Anything that fails or surprises is a stop and a report, never a workaround** (`AGENTS.md` rule 5): a
rebase conflict in this folder or in `openspec/specs/`, a scenario that cannot be written as a test
without changing its title, a carried test that has to be edited or turns red, a Kit signature that has to
differ from `design.md` § *The seam*, or a row that does not do in the app what `design.md` § *What the shell
draws* says it did.

Two passes, one after the other in this worktree: **the Kit is §§ 1–5, the shell §§ 6–7 and the walk.** The
Kit's pass ends green and committed before the shell's begins. Both stop before § 8: 8.3 is the review's.

Rule 3 governs §§ 2–5: take the next unticked box, write the one test named for it — the title verbatim —
watch it fail, make it pass, then the next. A test green when first written is shown red with the wrong
implementation its box names, and is listed in the PR body with it.

## 1. Before a line is written

- [x] 1.1 From the repo root, `pnpm run check:scenarios` reports 0 of the eighteen scenarios boxed in §§ 2–5 covered
- [x] 1.2 The new tests go in one new file, `src/DayByDayKit/Tests/DayByDayKitTests/MealsScreenTests.swift`; every place a test opens is a fresh temporary one, never `MealsScreen.mealPlace`; the Kit's new files build on Linux too, where GitHub runs the tests
- [x] 1.3 The rule for a web address is moved out of `PresentIdea.swift` into `WebAddress.swift`, both functions as they are: every carried test of the present ideas passes, and no test file is edited

## 2. A meal and its place

- [x] 2.1 the meal place is a file of the app's own under Application Support, the same every time — catches the place of another store reused
- [x] 2.2 a Meals screen opened where no meal has been kept lists none and writes nothing — catches an empty file written by opening
- [x] 2.3 a meal added from a name and a link holds both as typed, with the blank space around them trimmed — catches the link kept with https:// in front, as a present idea's is
- [x] 2.4 a meal's link opens with https:// in front where it names neither http nor https, and stays as typed — catches https:// put in front of "HTTP://"
- [x] 2.5 a meal keeps its identity when it is selected, taken back and read again — catches an identity made anew each time the file is read

## 3. Adding

- [x] 3.1 a meal added through a Meals screen stands last and not selected, and is there when it is opened again — catches a meal added after the others alone, before a selected one
- [x] 3.2 an add is refused for a name that says nothing, a name in use or a link that is not a web address, and writes nothing — catches a name compared with the others only, or refused with the words as typed
- [x] 3.3 an add whose name and link are both refused is refused for its name — catches the link judged first
- [x] 3.4 a meal its place cannot take is refused as not kept and is not listed — catches a meal listed before it is written

## 4. Selecting and taking back

- [x] 4.1 meals selected stand in the order they were selected, and the others in the order they were added — catches a flag on each meal, which gives one order for both
- [x] 4.2 a meal taken back stands where it stood in the whole list, and selected again it is last — catches a meal taken back put at the end of the list, or the whole list reordered by a selecting
- [x] 4.3 selecting a meal twice, or taking back one that is not selected, changes nothing and writes nothing — catches one act that toggles, and a meal sent to the end by a second tap
- [x] 4.4 a selecting or a taking back that cannot be kept is refused as not kept, and the meal stays where it was — catches a row moved before the write
- [x] 4.5 what a Meals screen tells ends when a field is edited, the sheet closes, the next ask is kept or the screen is shown again — catches a refusal left under a sheet opened again

## 5. A place that cannot be read

- [x] 5.1 a Meals screen that cannot read its meal place lists no meal and leaves the place as it was — catches bytes that cannot be read taken for no meals and written over
- [x] 5.2 a meal place written by a later version makes a Meals screen that says so — catches the version read after the rest
- [x] 5.3 a Meals screen that could not read its meal place reads it again when it is shown — catches a screen that is told it is shown and keeps what it had
- [x] 5.4 meals that contradict themselves are refused whole and left as they were — catches an unknown or a doubled selected meal dropped in silence

## 6. The shell

- [x] 6.1 `ContentView` has the menu's row, the page, and its screen formed, dropped and told it is shown, as `design.md` § *The shell* says
- [x] 6.2 `MealsView.swift` draws the page and its sheet as `design.md` §§ *The shell* and *What the shell draws* say, both groups keyed by the meal's identity
- [x] 6.3 The row's two taps, its VoiceOver element and its move are built the way § *What the shell draws* says they worked
- [x] 6.4 `CommitmentsView.swift`, `BirthdaysView.swift`, `PresentIdeasView.swift` and `SettingsView.swift` are untouched, and so is `DayByDayUITests/` once the walk is done
- [x] 6.5 The app target builds for the simulator with no new warning

## 7. The records

- [x] 7.1 `git diff --stat origin/main...` names nothing under `openspec/specs/` (rule 2), and `CONTEXT.md` is as this folder's PR left it and says what shipped

## The walk

A fresh install, light, birthdays off. The meals are typed with the plus, in the order named here.

- [x] W.1 Lists — the first card with Commitments, Happenings, Days away and, last, Meals with a fork and knife; Settings in its own card below.
- [x] W.2 Meals as installed — the title, a plus at the top right, "No meals yet.", no "Selected".
- [x] W.3 The sheet after "Focaccia" with the link "focaccia rezept" and Add — still open, both fields as typed, "That link is not a web address." in red under them.
- [x] W.4 The page after "Lasagne", "Risotto" with "example.com/risotto", "Ofengemüse", "Chili sin Carne" with "example.com/recipes/chili-sin-carne-with-black-beans" and "Pizza" — five open circles in that order, two links in the accent colour, the long one on one line cut with "…".
- [x] W.5 "Chili sin Carne" tapped, then "Ofengemüse" — both under "Selected" in that order with filled circles in the text colour, the other three below with no heading.
- [x] W.6 "Chili sin Carne" tapped again — "Ofengemüse" alone under "Selected"; below, "Lasagne", "Risotto", "Chili sin Carne" and "Pizza".
- [x] W.7 phone: a tap on a link opens the browser, and back in DayByDay nothing was selected by it.
- [x] W.8 phone: a tap anywhere else on a row — the circle fills, then the row goes to its group in one calm movement, and back again the same way.
- [x] W.9 **The handover** — W.1–W.6, taken on the final build, are posted to the PR with `pnpm run walk -- --post-only <pr>`, never `gh pr comment --attach`, before hand-back, and the implementer ticks this on that comment's URL. https://github.com/dbugmann-labs/daybyday/pull/475#issuecomment-8182759819

## 8. The gates and the archive handover

- [x] 8.1 `openspec validate add-meal --strict` exits 0, and `pnpm run checks` is clean, with no budget warning
- [x] 8.2 `pnpm run verify` green, and `pnpm run kit -- --all` passing with nineteen more tests than a run on `origin/main` reports, both read off runs
- [ ] 8.3 **G7** — the reviewer's findings answered, and the PR rebased onto current `main`
- [ ] 8.4 **The archive handover — `implementer` ticks this in its last commit before the archive**, on the evidence that every other box is ticked, the `phone:` lines by the conductor on the owner's word, and the walk comment's URL is in W.9. The janitor runs `/opsx:archive` itself, never a hand-applied version of the sync it prints, then reads the spec diff: `meal` is new, with its Purpose and nine requirements, and no other spec file moves. **Any other drift is a stop and a report, never a hand-edit** — the archive path is denied to every edit, so a box left unticked here cannot be reached afterwards.
