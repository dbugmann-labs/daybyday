**Anything that fails or surprises is a stop and a report, never a workaround** (`AGENTS.md` rule 5): a
rebase conflict in this folder or in `openspec/specs/`, a scenario that cannot be written as a test
without changing its title, a carried test that has to be edited or turns red, a Kit signature that has to
differ from `design.md` § *The seam*, or a row, a sheet or a question that does not do in the app what
`design.md` §§ *The shell* and *What the shell draws* say it did.

Two passes, one after the other in this worktree: **the Kit is §§ 1–4, the shell §§ 5–6 and the walk.** The
Kit's pass ends green and committed before the shell's begins. Both stop before § 7: 7.3 is the review's.

Rule 3 governs §§ 2–4: take the next unticked box, write the one test named for it — the title verbatim —
watch it fail, make it pass, then the next. A test green when first written is shown red with the wrong
implementation its box names, and is listed in the PR body with it.

## 1. Before a line is written

- [x] 1.1 From the repo root, `pnpm run check:scenarios` reports 1 of 12 covered: the eleven titles boxed in §§ 2–4 are uncovered, and the one carried by the changed requirement has its test
- [x] 1.2 The new tests go into `src/DayByDayKit/Tests/DayByDayKitTests/MealsScreenTests.swift`, below the carried ones, which stay as they are; every place a test opens is a fresh temporary one, and a place that cannot be written is made with the helper the carried tests use

## 2. Changing

- [x] 2.1 a meal changed through a Meals screen keeps its identity, its group and its place in both orders — catches a change made as a deletion and an add, which sends the meal to the end
- [x] 2.2 a change of a meal's link alone adds it, changes it or takes it away — catches an empty link read as no change of it
- [x] 2.3 a change of the capitals of a meal's own name is kept, and another meal's name is refused — catches a meal's own name counted as one in use, or the others alone compared
- [x] 2.4 a change is refused for its name first and then for its link, and leaves the meal as it was — catches rules of its own beside those of an add
- [x] 2.5 a change to the name and the link a meal has writes nothing and is not refused — catches a write of the same again, which the place would refuse
- [x] 2.6 a change its place cannot take is refused as not kept, and the meal stays as it was — catches a name drawn before it is written
- [x] 2.7 a change of a meal a Meals screen does not list is refused as not kept and writes nothing — catches a change passed over in silence, which would close the sheet over the words typed

## 3. Deleting

- [x] 3.1 asking to delete a meal changes nothing until it is confirmed, and a cancel changes nothing — catches a question that stands on when the screen is shown again, or an ask about a meal not listed that leaves the last one awaiting
- [x] 3.2 a confirmed deletion takes a meal out of both orders, and every other meal stays where it stood — catches the identity left among the selected ones, after which the file is refused whole
- [x] 3.3 a deletion its place cannot keep is refused as not kept, and the meal stays where it was — catches a row gone before the write

## 4. What the screen tells

- [x] 4.1 what a Meals screen tells of a change or a deletion ends with the next one that is kept, and not with a question — catches a refusal ended by asking

## 5. The shell

- [x] 5.1 `MealsView.swift` has the two swipes on the row of both groups, the question and the one sheet, as `design.md` §§ *The shell* and *What the shell draws* say, and its header comment names them
- [x] 5.2 The bin is red by its tint and has no destructive role, and "Edit" and "Delete" stand on the images: filmed or stepped through once, no row moves behind the question before it is answered
- [x] 5.3 No other file under `src/DayByDay/DayByDay/` is touched, nor is `DayByDayUITests/` once the walk is done
- [x] 5.4 The app target builds for the simulator with no new warning

## 6. The records

- [x] 6.1 `git diff --stat origin/main...` names nothing under `openspec/specs/` (rule 2), and `CONTEXT.md` is as this folder's PR left it and says what shipped

## The walk

A fresh install, light, birthdays off. Typed with the plus, in this order: "Lasagne" with "example.com/lasagne",
"Pizza", "Chili sin Carne" with "example.com/chili" and "Risotto". Then "Chili sin Carne" and "Risotto" are tapped.

- [x] W.1 "Chili sin Carne" swiped right — a pencil in the accent colour at its left; both selected ones still under "Selected" with filled circles, nothing opened.
- [x] W.2 The pencil tapped — the sheet "Change Chili sin Carne" with Cancel and Save, "Chili sin Carne" and "example.com/chili" in its two fields.
- [x] W.3 The page after the name was changed to "Chili con Carne" and the link to "example.com/chili-con-carne" — it still stands first under "Selected", with the new link, "Risotto" second; "Lasagne" and "Pizza" below.
- [x] W.4 "Lasagne" swiped left — a red bin at its right; it is still not selected.
- [x] W.5 The bin tapped — 'Delete "Lasagne"?' in the middle of the page, Cancel and a red Delete; behind it both groups as before.
- [x] W.6 The page after Delete — "Pizza" alone below, the two selected ones as before.
- [x] W.7 phone: a swipe either way on a row with a link, begun on the link — it neither opens the browser nor selects the meal.
- [x] W.8 **The handover** — W.1–W.6, taken on the final build, are posted to the PR with `pnpm run walk -- --post-only <pr>`, never `gh pr comment --attach`, before hand-back, and the implementer ticks this on that comment's URL. https://github.com/dbugmann-labs/daybyday/pull/480#issuecomment-8203402143

## 7. The gates and the archive handover

- [x] 7.1 `openspec validate change-or-delete-meal --strict` exits 0, and `pnpm run checks` is clean, with no budget warning but one that `main` already has
- [x] 7.2 `pnpm run verify` green, and `pnpm run kit -- --all` passing with eleven more tests than a run on `origin/main` reports, both read off runs
- [x] 7.3 **G7** — the reviewer's findings answered, and the PR rebased onto current `main`
- [x] 7.4 **The archive handover — `implementer` ticks this in its last commit before the archive**, on the evidence that every other box is ticked, the `phone:` line by the conductor on the owner's word, and the walk comment's URL is in W.8. The janitor runs `/opsx:archive` itself, never a hand-applied version of the sync it prints, then reads the spec diff: `openspec/specs/meal/spec.md` gains two requirements, one of its own changes in place and gains a scenario, and no other spec file moves. **Any other drift is a stop and a report, never a hand-edit** — the archive path is denied to every edit, so a box left unticked here cannot be reached afterwards.
