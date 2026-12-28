**Anything that fails or surprises is a stop and a report, never a workaround** (`AGENTS.md` rule 5): a
rebase conflict in this folder or in `openspec/specs/`, a scenario that cannot be written as a test
without changing its title, a test that passes before the code it names is written, a carried test that
has to be edited or turns red but for § 2.3's form sweep, or a Kit signature that has to differ from
`design.md` § *The seam*.

Rule 3 governs §§ 3–9, 13 and 15: take the next unticked box, write the one test named for it — the title verbatim,
which `pnpm run check:scenarios` checks — watch it fail, make it pass, then the next.

## 1. Before a line is written

- [x] 1.1 From the repo root, `pnpm run check:scenarios` reports exactly the titles boxed in §§ 3–9 uncovered and no other
- [x] 1.2 The new tests go in new files under `src/DayByDayKit/Tests/DayByDayKitTests/`, one per section or so; every place a test opens is a fresh temporary one, never a default

## 2. The form

- [x] 2.1 The roster form is 13, a shift's mark judged shape-against-form at the form it was first written at, as `design.md` § *Migration* says; the record form and the copy form are not moved
- [x] 2.2 `Commitment.keepings` goes wherever a commitment's shifts go: a rename, a further era, a stop, a taking up again, and the store's own check that what it wrote reads back
- [x] 2.3 The form sweep, the one sanctioned edit of carried tests: the lines naming roster form 13 as the later form or 12 as the current one, in `RosterStoreTests.swift`, `DayScreenTests.swift` and `CommitmentsScreenTests.swift`, name the later or the current form again and assert what they asserted before — each listed before and after in the PR body

## 3. `day-screen` — which days wait, and what the row says

- [x] 3.1 an every-N-days due day that went by with nothing recorded waits on the today, in its commitment's own place — catches the row put last, or held by every page
- [x] 3.2 a due day waits until the day before its commitment's next due day, and is let go on it — catches a second row on the next due day's own page
- [x] 3.3 a due day holding any record does not wait, a decline and a total short of its target included — catches "nothing recorded" read as "not kept"
- [x] 3.4 a due day does not wait while something of its commitment stands after it — catches the due day before a shifted one brought back
- [x] 3.5 nothing waits while days away cover the today, and the count begun again after them is waited for from there — catches the count read from the era and not through days away
- [x] 3.6 a commitment on any other schedule, one due every day and one stopped have no day waiting — catches a row waiting on a stopped commitment, or on a day of the month
- [x] 3.7 a day a shift put a due day on waits as any other due day does — catches only days the schedule names are looked at
- [x] 3.8 a day screen that cannot read its record draws no waiting row — catches an unread record taken for an empty one
- [x] 3.9 a waiting row says the day it waits since in place of its rhythm, by weekday and date — catches the weekday said without its date
- [x] 3.10 a waiting row says the day it waits since in the rhythm's place while the rhythm switch is off, and while it is on — catches words the quiet screen leaves out
- [x] 3.11 a waiting row carries the mark Waiting until it is kept — catches one mark answered for every row that waits or owes
- [x] 3.12 a waiting row is a different row from the one its due day makes once shifted to the today — catches `waitsSince` left out of what makes two rows equal

## 4. `commitment` — the marked shift, and where it is kept

- [x] 4.1 a roster makes a keeping's shift only from the day waiting on the date it is handed — catches a keeping asked for on any two days
- [x] 4.2 a commitment is not due on a day one shift put a due day on and another took it from, and its count runs on from the last — catches the count run on from the day between
- [x] 4.3 a roster store opened again tells a keeping's shift from one a person made — catches one mark for the whole commitment
- [x] 4.4 a roster written before a keeping's shift was told apart is read with every shift a person's, and left as it was — catches an old shift read as a keeping, or the file rewritten at opening
- [x] 4.5 a roster store whose shape and declared form disagree about which shifts a keeping made is refused — catches a missing mark read as false
- [x] 4.6 a roster store whose eras of one commitment disagree about which shift a keeping made is refused — catches eras compared by their shifts alone

## 5. `day-screen` — keeping

- [x] 5.1 a tick on a waiting row keeps the today and moves its due day there, its count running on from it — catches the tick kept and the due day left
- [x] 5.2 a number, a note and a total's first addition kept on a waiting row each move its due day as a tick does — catches one of the entries writing the record alone
- [x] 5.3 a value refused or blank on a waiting row shifts nothing and leaves it waiting — catches the shift made before the value is read
- [x] 5.4 a keeping its record place cannot take is refused, and leaves the due day where it was — catches the shift left behind
- [x] 5.5 a keeping its roster place cannot take is refused, and keeps no record — catches the record written first
- [x] 5.6 a waiting day a shift put there is moved on, and both shifts stand — catches the person's shift replaced
- [x] 5.7 a row of a day one shift put a due day on and another took it from says where the due day went — catches "from" said of the day between
- [x] 5.8 a waiting day kept on its own page ends the wait and leaves the count where it was — catches every keeping of a past day made to shift

## 6. `day-screen` — taking back

- [x] 6.1 a kept waiting row unticked waits again, its due day and its count where they were — catches the mark held only in memory
- [x] 6.2 a number, a note and a total's last addition taken back make the day wait again, and an addition left keeps the shift — catches the shift taken back at the first addition removed
- [x] 6.3 a kept waiting row unticked on a later day puts its due day back — catches only a today's keeping taken back
- [x] 6.4 a shift a person made to the today stays when its day is ticked and unticked — catches every shift onto an emptied day taken back
- [x] 6.5 a keeping taken back leaves the shift a person made before it — catches the whole chain taken back
- [x] 6.6 a kept waiting day unticked while a later day is kept keeps its shift, as one a person made — catches a later record stranded, or the mark left on
- [x] 6.7 a take-back either place cannot take leaves the day kept and its due day moved — catches the record lost when the roster refuses
- [x] 6.8 a keeping's shift is still one once its commitment is renamed and put under another category — catches the mark lost when an entry is formed again

## 7. `day-screen` — a keeping stopped part-way

- [x] 7.1 a keeping whose record was never kept is undone when a day screen is opened, shown again or returned to — catches the undo run at opening alone
- [x] 7.2 a keeping that could not be undone is undone once the roster place can be written — catches one failed undo remembered for good
- [x] 7.3 a day screen that cannot read its record undoes no keeping — catches an unread record taken for an empty one

## 8. `day-screen` — the waiting row's menu

- [x] 8.1 a waiting row offers the days its due day's own row offers, the today among them, and shifted past the today it leaves it — catches the days counted from the today
- [x] 8.2 a waiting row declined leaves the today, and its due day says it is declined, with the reason — catches the decline put on the today
- [x] 8.3 a waiting row's decline taken back on its due day's own page makes it wait again — catches a declined day never asked about again

## 9. `restore`

- [x] 9.1 a waiting row ticked, and ticked again, writes one copy each time, holding both places as they then stand — catches one copy for each place written
- [x] 9.2 a keeping refused at either place writes no copy at the copy place — catches a copy made between the two writes
- [x] 9.3 a kept waiting row, restored from a copy, is unticked back to waiting — catches the mark dropped on the way through a copy
- [x] 9.4 a keeping undone when a day screen is opened writes no copy at the copy place — catches the undo counted as a change a person made

## 10. The shell

- [x] 10.1 `commitmentLine` draws `clock` where the row is waiting and `exclamationmark.circle` otherwise, alike in size and colour, read aloud as the mark; no other line of `src/DayByDay/DayByDay/` changes, and no word is composed there

## 11. The records

- [x] 11.1 `git diff --stat origin/main... -- openspec/specs/` reports nothing (rule 2); `CONTEXT.md` and ADRs 1049, 1066 and 1070 are as this folder's PR left them, and not edited since the last G4

## 12. The gates and the archive handover

- [x] 12.1 `openspec validate wait-for-an-interval-day --strict` exits 0, and `pnpm run checks` is clean but for `check:budgets` warnings on the carried requirements
- [x] 12.2 `pnpm run verify` green, and `swift test` in `src/DayByDayKit` passing with one more test for each scenario box of §§ 3–9, 13 and 15 than a run on `origin/main` reports, and one more for each unit test the PR body names, both read off runs
- [ ] 12.3 **G7** — the reviewer's findings answered, and the PR rebased onto current `main`
- [ ] 12.4 **The archive handover — `implementer` ticks this in its last commit before the archive**, on the evidence that every other box is ticked and the walk comment's URL is in W.6. The janitor runs `/opsx:archive` itself, never a hand-applied version of the sync it prints, then reads the spec diff: `day-screen`, `commitment`, `restore`, `look-back` and `record` move, and no other spec file does. **Any other drift is a stop and a report, never a hand-edit** — the archive path is denied to every edit, so a box left unticked here cannot be reached afterwards.

## 13. The day a shift had left

Worked before the reopened boxes of § 12. The boxes share three corrections: which of two shifts leading
to each other is due, how long a day waits, and the days away its decline is read with. A test green when
first written, an earlier box's correction answering it, is shown red with that correction taken out and
named in the PR body.

- [x] 13.1 a commitment is due on the later of two days a shift leads from each to the other, and its count runs on from it — catches the rule hung on the keeping's mark, which two shifts of a person's do not carry
- [x] 13.2 a due day waiting on the day a shift took it from is kept there, and both shifts stand — catches the day made due and its row still saying "to"
- [x] 13.3 a keeping on the day a shift had taken its due day from, taken back, leaves that shift as it was — catches the person's shift taken back with the keeping's
- [x] 13.4 a keeping on the day a shift had taken its due day from, unticked while a later day is kept, leaves that day due — catches the due day lost with the mark
- [x] 13.5 a due day shifted from the today to a day gone by waits on the today until kept on its own page, and the today then says where it went — catches a waiting row that offers nothing
- [x] 13.6 a waiting row declined on the day a shift took its due day from leaves that day saying where the due day went — catches the decline refused there, or the today left with no row
- [x] 13.7 a waiting row declined after days away declines the day its commitment's count was begun again on — catches the decline asked of a commitment read without its days away, which keeps nothing and says nothing
- [x] 13.8 a due day waits for fewer days than its interval, though days away put the next due day further off — catches a row that stands past the day its next due day would have been
- [x] 13.9 a due day shifted more than once is counted once, where it last landed — catches the look-back counting the day between

## 14. What the review asked for

Unit tests of code already written, each shown red by breaking the line it guards and named in the PR body.

- [x] 14.1 a keeping's shift a person shifts again is a person's from then on
- [x] 14.2 a keeping's shift is still one once its commitment is stopped and taken up again
- [x] 14.3 a kept waiting day unticked once a later era is kept keeps its shift, as one a person made
- [x] 14.4 a keeping's shift is still one once its commitment's range, target or rhythm is changed
- [x] 14.5 The doc comment of `commitmentLine` is wrapped at its neighbours' width

## 15. `record` — a rhythm, a range or a count changed after a due day was moved

Worked before the reopened boxes of § 12. The boxes share four corrections: what `CommitmentRecord` writes
beside a record and what it reads back, the commitment a corrected number keeps, and which shifts a count runs
on from. A test green when first written is shown red with the correction it rests on taken out, and named in
the PR body.

- [x] 15.1 a due day shifted to the day its rhythm is then shortened on is kept there, and read back after the app is closed and opened again — catches the shift kept beside a record it no longer fits
- [x] 15.2 a due day of a weekday set shifted to the day its rhythm becomes every few days on is kept there, and read back after the app is closed and opened again — catches the rule asked only of an interval made shorter
- [x] 15.3 a waiting row kept, its rhythm then shortened, taken back and kept again, is read back after the app is closed and opened again — catches the rule asked only of a shift a person made, or a decline kept the old way
- [x] 15.4 a record on a day a count runs on to from a shift made under a longer rhythm is read back after the app is closed and opened again — catches the shift left out only beside a record on its landing
- [x] 15.5 a store holding a record beside a shift as long as its interval is read rather than refused — catches a file the app left before this still refused, or only the landing's read
- [x] 15.6 a number corrected after its range is widened is kept with the range it was corrected under, and read back after the app is closed and opened again — catches the number replaced and its commitment not
- [x] 15.7 a store holding a number outside the range kept beside it is read rather than refused — catches the range judged again where the number is read
- [x] 15.8 a due day shifted to before days away and kept after them runs its count on from the today, whatever is unticked later — catches the count begun at the end of the days away, or a store that then refuses the next due day's record
- [x] 15.9 The tests of *a store holding a number its commitment would refuse is refused* and *a store holding a record beside an every-N-days shift that could not be one is refused* lose the one case each that the delta takes out, with 15.7 and 15.5, and keep every other
- [x] 15.10 The comment over the limit in `Roster.waitingDay` says why a day waits no longer, which is no more what the record's place can form

## The walk

A fresh install, light, on the real date, the rhythm switch off. Nothing is made: the day-one "Nails",
every 4 days, and "Contact Lenses", every 14 days, are walked as they stand. On a date when only one of
them waits, W.4 is that one: its tick is taken back, it waits again, and it is declined. The one W.4
declines is one whose due day was not yesterday, which W.5 goes on from.

- [x] W.1 Today as installed — the waiting row in its commitment's usual place, "- since" and a weekday and date in small grey words, then the small clock in the name's colour; the other rows carry no clock.
- [x] W.2 The same day, that row ticked — its name grey and struck, "- from" and the same weekday and date, the green check, no clock.
- [x] W.3 The day it came from, paged back to — the row says "- to" and today's weekday and date, the whole row faded.
- [x] W.4 Today, the other waiting row declined with no reason from its long-press menu — its row is gone, and the ticked row stands.
- [x] W.5 Today as the day a hand shift had left — W.4's decline taken back on its due day's page, that commitment shifted from its waiting row to the day one interval before today, which makes it due today, and then from that row to yesterday: the row says "- since" and yesterday's weekday and date, then the clock, its name in the label colour and nothing faded.
- [x] W.6 **The handover** — W.1–W.5, taken on the final build, are posted to the PR with `pnpm run walk -- --post-only <pr>`, never `gh pr comment --attach`, before hand-back, and this box is ticked on that comment's URL. https://github.com/dbugmann-labs/daybyday/pull/465#issuecomment-8153727903
