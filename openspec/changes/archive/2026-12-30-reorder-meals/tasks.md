**Anything that fails or surprises is a stop and a report, never a workaround** (`AGENTS.md` rule 5): a
rebase conflict in this folder or in `openspec/specs/`, a scenario that cannot be written as a test
without changing its title, a carried test that has to be edited or turns red, a Kit signature that has to
differ from `design.md` § *The seam*, or a row, a drag or a drop that does not do in the app what
`design.md` §§ *The shell* and *What the shell draws* say it did.

Two passes, one after the other in this worktree: **the Kit is §§ 1–4, the shell §§ 5–6 and the walk.** The
Kit's pass ends green and committed before the shell's begins. Both stop before § 7: 7.3 is the review's.

Rule 3 governs §§ 2–4: take the next unticked box, write the one test named for it — the title verbatim —
watch it fail, make it pass, then the next. A test green when first written is shown red with the wrong
implementation its box names, and is listed in the PR body with it.

## 1. Before a line is written

- [x] 1.1 From the repo root, `pnpm run check:scenarios` reports 4 of 11 covered: the seven titles boxed in §§ 2–4 are uncovered, and the four carried by the two changed requirements have their tests
- [x] 1.2 The new tests go into `src/DayByDayKit/Tests/DayByDayKitTests/MealsScreenTests.swift`, below the carried ones, which stay as they are; every place a test opens is a fresh temporary one, and a place that cannot be written is made with the helper the carried tests use
- [x] 1.3 `chore/keep-a-dragged-row` has merged and this branch stands on it: in `CommitmentsView.swift` the `if`/`else` of `ReorderingRowElement` stands in a stack

## 2. Moving

- [x] 2.1 a selected meal moved stands before the one it is given or last of the selected ones, and the whole list stays as it was — catches the whole list moved along with the selected ones
- [x] 2.2 a meal moved among the others stands before the one it is given or last of them, and the selected ones stay as they were — catches a place counted with the moved meal still in the list, one off on the way down
- [x] 2.3 a selected meal passed unseen by a move stands, once taken back, where it stood among the ones not moved — catches hidden meals held at their numbers, and "to the end" taken for the end of the whole list

## 3. Moves that move nothing

- [x] 3.1 a move to where a meal already stands changes nothing and writes nothing — catches "own place" judged in the whole list, where a hidden meal stands between
- [x] 3.2 a move of a meal a Meals screen does not list, or before one outside its group, changes nothing and writes nothing — catches a drop in the other group taken for a selecting, or for a move to the end
- [x] 3.3 a move its place cannot keep is refused as not kept, and the meal stays where it was — catches an order drawn before it is written

## 4. What the screen tells

- [x] 4.1 a move that cannot be kept is what a Meals screen then tells, and one that is kept leaves it telling nothing — catches a refusal that a kept move leaves standing
- [x] 4.2 The comments of `MealStore.swift` that call the whole list "in the order the meals were added" and the selected ones "in the order they were selected" say what now holds

## 5. The shell

- [x] 5.1 The reorder toggle is a view of its own in `CommitmentsView.swift` and `ReorderingRowElement` is no longer private there; both pages use both, and no new file is made
- [x] 5.2 Nothing else in `CommitmentsView.swift` changes, the stack and its comment included
- [x] 5.3 `MealsView.swift` has the toggle, `.onMove` on the rows of each group and "Move up" and "Move down", as `design.md` §§ *The shell* and *What the shell draws* say, and its header comment names them
- [x] 5.4 Tried once and not kept: with the meals' folder made read-only, two refused moves in a row each go back to where they were, with the red words under the last card
- [x] 5.5 No other file under `src/DayByDay/DayByDay/` is touched, nor is `DayByDayUITests/` once the walk is done
- [x] 5.6 The app target builds for the simulator with no new warning

## 6. The records

- [x] 6.1 `git diff --stat origin/main...` names nothing under `openspec/specs/` (rule 2), and `CONTEXT.md` and ADR-1037 are as this folder's PR left them and say what shipped

## The walk

A fresh install, light, birthdays off. Typed with the plus, in this order: "Lasagne" with "example.com/lasagne",
"Risotto", "Ofengemüse", "Pizza" and "Chili sin Carne" with "example.com/chili". Then "Chili sin Carne" and "Risotto"
are tapped. The test drags slowly, at about 100 points a second after a hold of a second: a faster pull reports a place
it has already left.

- [x] W.1 The reorder button tapped — it is drawn as on, left of the plus; all five rows have a handle at their right end, "Chili sin Carne" and "Risotto" under "Selected".
- [x] W.2 "Risotto" dragged above "Chili sin Carne" — "Risotto" first under "Selected"; below still "Lasagne", "Ofengemüse", "Pizza".
- [x] W.3 "Pizza" dragged above "Ofengemüse" — below "Lasagne", "Pizza", "Ofengemüse"; the selected ones as in W.2.
- [x] W.4 "Lasagne" dragged up between the two selected ones and let go there — the page as in W.3, "Lasagne" not selected.
- [x] W.5 Reorder mode off — no handle, both groups in the order of W.3.
- [x] W.6 "Risotto" tapped — it stands below between "Lasagne" and "Pizza", with an empty circle; "Chili sin Carne" alone under "Selected".
- [x] W.7 The Commitments page, its second commitment dragged below its fourth and reorder mode turned off — it still stands there.
- [x] W.8 phone: on Meals, a drag with the thumb in both groups, one towards the other group, and a press and hold outside reorder mode — the first two land, the third goes back, the last moves nothing.
- [x] W.9 **The handover** — W.1–W.7, taken on the final build, are posted to the PR with `pnpm run walk -- --post-only <pr>`, never `gh pr comment --attach`, before hand-back, and the implementer ticks this on that comment's URL. https://github.com/dbugmann-labs/daybyday/pull/484#issuecomment-8218247336

## 7. The gates and the archive handover

- [x] 7.1 `openspec validate reorder-meals --strict` exits 0, and `pnpm run checks` is clean, with no budget warning but one that `main` already has
- [x] 7.2 `pnpm run verify` green, and `pnpm run kit -- --all` passing with seven more tests than a run on `origin/main` reports, both read off runs
- [x] 7.3 **G7** — the reviewer's findings answered, and the PR rebased onto current `main`
- [x] 7.4 **The archive handover — `implementer` ticks this in its last commit before the archive**, on the evidence that every other box is ticked, the `phone:` line by the conductor on the owner's word, and the walk comment's URL is in W.9. The janitor runs `/opsx:archive` itself, never a hand-applied version of the sync it prints, then reads the spec diff: `openspec/specs/meal/spec.md` gains two requirements at its end, the one on the order of the two groups takes its new title and text and moves down to stand before them, one changes in place and gains a scenario, and no other spec file moves. **Any other drift is a stop and a report, never a hand-edit** — the archive path is denied to every edit, so a box left unticked here cannot be reached afterwards.
