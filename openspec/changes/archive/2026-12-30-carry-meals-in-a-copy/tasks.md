Anything that fails or surprises is a stop and a report, never a workaround (`AGENTS.md` rule 5): a rebase
conflict in this folder or in `openspec/specs/`, a scenario that cannot be written as a test without changing
its title, a new test that passes before the code it names is written, a carried test turning red or needing an
edit § 10 does not name, or a fix reaching outside the files `proposal.md` § *Impact* names. Rule 3 throughout:
take the next unticked scenario box, write the one test named for it, watch it fail, make it pass, then the next.

Two passes: the Kit, §§ 1–10, then the shell with the walk, §§ 11–13 and *The walk*.

## 1. Before a line is written

- [x] 1.1 `pnpm run check:scenarios` names this change's uncovered scenarios; they are exactly the titles boxed in §§ 3–9. Any other uncovered title is a stop.
- [x] 1.2 New tests go in a new `src/DayByDayKit/Tests/DayByDayKitTests/MealCopyTests.swift`; every place is a fresh directory, and a meal place a test does not name is left to the default beside its record place.
- [x] 1.3 A copy in an earlier form is made there from one this build writes: its form set back and the lists that form did not have taken out, which is what the version before wrote for the same lists.

## 2. The seam

- [x] 2.1 The members in `design.md` § *The seam* exist with those signatures, and 3.1 is red before `Copy` holds any meal
- [x] 2.2 `CopyDocument.currentVersion` is 5, and every fixture at forms 1 to 4 in the carried tests still reads
- [x] 2.3 The meal store and the copy refuse through the one `MealDocument.formMeals()`

## 3. `restore`: a copy's meals

- [x] 3.1 a copy holds every meal the meal place holds and the selected ones in their order, and none where nothing has been kept there — catches the selected ones written in the whole list's order
- [x] 3.2 a copy is refused whole where the meals cannot be read, naming them only where the other six stores read — catches the meals named before the present ideas
- [x] 3.3 a change kept where the meals cannot be read is kept, and the stop names the meals — catches `StopRecord` reading `meals` back as the record
- [x] 3.4 a copy place given no meal place copies the meals kept beside its record place — catches a copy place defaulting to the app's real file

## 4. `restore`: reading a copy

- [x] 4.1 a copy made before copies held meals is read as saying nothing of them, and restoring it leaves the meals on the phone as they are — catches an older copy read as holding none
- [x] 4.2 a copy whose meals contradict each other is refused as a damaged copy, and one whose meals are of a later form as a copy from a later version — catches the meals left out of the later-version check, and missing ones at form 5 read as an older copy

## 5. `restore`: what the sheet is told

- [x] 5.1 a commitments screen asked to restore says how many meals the copy and the phone hold, selected and not selected together — catches a count left at its default
- [x] 5.2 a commitments screen asked to restore from a copy that holds no meals counts none for it, and does not say the phone's stay — catches an empty list taken for silence
- [x] 5.3 a commitments screen asked to restore from a copy that says nothing of meals gives it no count, and says the phone's stay unless there are none — catches "yours stay" on a phone with no meals, and its loss where they cannot be read
- [x] 5.4 a commitments screen asked to restore where the meal place cannot be read says the meals cannot be read in place of their count

## 6. `restore`: a restore

- [x] 6.1 a restore confirmed makes the meal place hold the copy's meals, and the meals there are gone — catches a merge
- [x] 6.2 a restore confirmed of a copy that holds no meals leaves the phone with none
- [x] 6.3 a restore confirmed of a copy that says nothing of meals leaves a meal place that cannot be read, or cannot be written, as it was — catches an empty meal file written there
- [x] 6.4 meals a restore put back take further changes, and keep the rest of what the copy held — catches identities or an order lost on the way through the copy
- [x] 6.5 a restore refused where the meal place cannot be written leaves the seven places as they were — catches a rollback of six, and one that deletes the meals after an older copy
- [x] 6.6 a restore stopped before it was whole is undone at the meal place when the places are next opened — catches a day screen undoing six places
- [x] 6.7 a stopped restore that says nothing of the meal place is undone leaving the meals as they stand — catches an absent entry undone as "nothing stood there"

## 7. `restore`: a meal change's copy

- [x] 7.1 a meal added, changed, selected, moved, taken back and deleted through a Meals screen each write a copy at the copy place
- [x] 7.2 an ask of a Meals screen that is refused, or that asks for no change, writes no copy at the copy place — catches the copy written before the store has answered
- [x] 7.3 a meal added where the copy place cannot be written is kept and is not refused

## 8. `restore`: the take-out

- [x] 8.1 a take-out hands out the file at the meal place byte-for-byte under the name it lies under
- [x] 8.2 a commitments screen offers a take-out over meals that cannot be read, naming them after the present ideas — catches every store named where an undo fails
- [x] 8.3 a commitments screen that restored a copy saying nothing of meals still offers a take-out over meals that cannot be read
- [x] 8.4 a commitments screen that restored a copy holding no meals over meals that cannot be read offers no take-out
- [x] 8.5 a commitments screen asked for a take-out answers the meals' file after the present ideas' and before a save in progress
- [x] 8.6 a take-out refused over the meal place names the meals and hands out none of the others

## 9. `restore`: the Meals page's restore line

- [x] 9.1 a Meals screen that cannot read its meals says a copy can be restored, and says nothing of it where they were written by a later version

## 10. The carried tests

- [x] 10.1 The `laterFormBytes` helpers in `CopyTests.swift` and `TakeOutTests.swift` each gain the `case .meals:` arm the enum now needs, handing back meals of a form one later than the meal store writes
- [x] 10.2 Two tests compare the whole count of a copy at form 1 and must now expect no count of meals, `meals: nil`, in place of the default 0: *a copy holding stores in the earliest forms they are read in is read as what those forms hold* (`RestoreTests.swift`) and *a copy made before copies held birthday ticks is read as holding none, and restoring it leaves the birthday place holding none* (`BirthdayCopyTests.swift`). Nothing else in either changes
- [x] 10.3 Every other test in the suite passes unedited
- [x] 10.4 Every comment in the Kit that counts the places says seven, the take-out's list nine files, and the one that quotes the renamed requirement (`CommitmentsScreen.swift`) quotes its new title

## 11. The shell (ADR-1019: no rule the Kit does not state)

- [x] 11.1 `SettingsView.swift` — the meals' line wherever a store is named, and the last line of each side of the restore sheet, in the words of `design.md` § *What the shell draws*
- [x] 11.2 `MealsView.swift` — the restore line under the sentence that is there, only while the screen says it
- [x] 11.3 `ContentView.swift` hands the Meals screen the one copy place it has, and changes in nothing else

## 12. Records

- [x] 12.1 `CONTEXT.md` (*Meal place*, *Copy*, *Restore*, *Take-out*, *Meal store*), ADR-1056 and ADR-1071 say what was built, or the Story stops

## The walk

A fresh install, light, calendar access refused. Typed on the Meals page, in this order: "Lasagne", "Risotto", "Pizza"; then
"Risotto" is tapped. *Make a copy* is tapped in Settings, and the file the app wrote for the share sheet, in its container's
temporary folder, is put twice into On My iPhone: once as it is, and once as **the older copy**, its form set to 4 and its
meals taken out, which is what the version before wrote for the same lists. The test runner reaches both folders on a
simulator: the app's container stands beside its own, and On My iPhone is the shared container whose metadata names
`group.com.apple.FileProvider.LocalStorage`. All of it lives in the throwaway `WalkUITests.swift`; the committed
`WalkthroughUITests.swift` is not touched. "Focaccia" is added after the copy is made.

- [x] W.1 The restore sheet for the copy as it is — *The copy* ends "3 meal(s)", *Your phone* ends "4 meal(s)", each under its present ideas.
- [x] W.2 The Meals page after that restore — "Risotto" selected, "Lasagne" and "Pizza" below, no "Focaccia".
- [x] W.3 "Focaccia" added again, the restore sheet for the older copy — *The copy* ends "No meals in this copy, yours stay.", whole on one line, *Your phone* ends "4 meal(s)".
- [x] W.4 The Meals page after that restore — as before it: "Risotto" selected, then "Lasagne", "Pizza" and "Focaccia".
- [x] W.5 The Meals page with `meals.json` replaced by a run of bytes — "The meals could not be read or could not be written.", and under it, smaller and grey, "A copy can be restored from Settings"; no plus.
- [x] W.6 Settings then — "Take out the files" with "Your meals could not be read." in red under it.
- [x] W.7 The restore sheet for the older copy with `meals.json` taken away — *The copy* ends "No meals in this copy." and *Your phone* "0 meal(s)".
- [x] W.8 **The handover** — W.1–W.7, taken on the final build, are posted to the PR with `pnpm run walk -- --post-only <pr>`, never `gh pr comment --attach`, before hand-back, and the implementer ticks this on that comment's URL. https://github.com/dbugmann-labs/daybyday/pull/487#issuecomment-8227319611

## 13. Gates and the archive handover

- [x] 13.1 `openspec validate carry-meals-in-a-copy --strict` exits 0, and `pnpm run checks` is clean, with no budget warning but one that `main` already has
- [x] 13.2 `pnpm run verify` green, and `pnpm run kit -- --all` passing with twenty-eight more tests, one of them the review's and no scenario's, than a run on `origin/main` reports, both read off runs
- [x] 13.3 **G7** — the reviewer's findings answered, and the PR rebased onto current `main`
- [x] 13.4 **The archive handover — `implementer` ticks this in its last commit before the archive**, on the evidence that every other box is ticked and the walk comment's URL is in W.8. The janitor runs `/opsx:archive` itself, never a hand-applied version of the sync it prints, then reads the spec diff: `openspec/specs/restore/spec.md` gains eight requirements, renames one, changes that one and six others in place with six scenarios more, and no other spec file moves. **Any other drift is a stop and a report, never a hand-edit** — the archive path is denied to every edit, so a box left unticked here cannot be reached afterwards.
