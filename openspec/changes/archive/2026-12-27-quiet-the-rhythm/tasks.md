A command that fails or does something unexplained is a stop and a report, not a thing to work
around (`AGENTS.md` rule 5): a rebase conflict in this folder or in `openspec/specs/`, a scenario
that cannot be written as a test without changing its title, a test that passes before the code it
names is written, or any shipped test turning red or needing an edit. Rule 3 throughout: one
scenario, one acceptance test named identically to it, one red-green cycle.

## 1. Before a line is written

- [x] 1.1 From the repo root, `pnpm run check:scenarios` names this change's uncovered scenarios; they
  are exactly the thirteen titles boxed in § 3. Any other uncovered title is a stop.
- [x] 1.2 The tests of 3.1–3.7 go in a new `DayScreenRhythmTests.swift` and those of 3.8–3.13 in a new
  `RhythmSwitchTests.swift`, both under `src/DayByDayKit/Tests/DayByDayKitTests/`; every place a test
  opens, the switch's included, is a fresh temporary one, never a default.

## 2. The seam

- [x] 2.1 `RhythmSwitch`, `DayScreen.wordsInRhythmsPlace(of:)`, the day screen's new argument and
  `Row.saysNews` exist with the signatures in `design.md` § *The seam*, and 3.1 is red before any of
  them does more than compile
- [x] 2.2 `rhythmInWords`, `mark(on:)` and what makes two rows equal are untouched; the switch is read at
  the ask and never when a day view is formed
- [x] 2.3 The form on disk is `design.md` § *A switch of its own, in the birthday switch's shape*, and
  opening a switch writes nothing

## 3. The thirteen new scenarios — one test each

- [x] 3.1 a row on a weekday set, an interval or a day of the month says nothing in the rhythm's place while the rhythm switch is off — catches hiding "Every day" alone
- [x] 3.2 a weekly-quota row says its standing in the rhythm's place while the rhythm switch is off, met or not and on any day — catches a met quota, or a day other than today, going quiet
- [x] 3.3 a shifted row says where its due day came from or went in the rhythm's place while the rhythm switch is off — catches a shift read as a plain rhythm
- [x] 3.4 a row that is kept, declined or on a day not yet arrived says nothing in the rhythm's place while the rhythm switch is off — catches quiet decided by what the row offers
- [x] 3.5 a total row's entry says its sum of its target whether the rhythm switch is off or on — catches the sum hidden with the rhythm
- [x] 3.6 every row says its own words in the rhythm's place while the rhythm switch is on — catches a second wording, or a shift overwritten by its rhythm
- [x] 3.7 a rhythm switch turned on or off is followed at once, and changes nothing else a day screen holds — catches the switch read at forming, or stored in the row
- [x] 3.8 a rhythm switch opened where nothing has been kept is off — catches a switch on by default, or one sharing the birthday switch's file
- [x] 3.9 a rhythm switch opened again is on or off as it was left — catches a switch held only in memory
- [x] 3.10 a rhythm switch opened where what is kept cannot be read is off, and leaves it as it was — catches a later form read as on, or cleaned up at opening
- [x] 3.11 a rhythm switch turned the way it already is changes nothing at its place — catches a write on every turn
- [x] 3.12 a rhythm switch whose place cannot be written is still turned for as long as it is open — catches a failed write turning it back
- [x] 3.13 a restore confirmed leaves the rhythm switch as it was before the restore — catches the switch carried in a copy

## 4. The shell

- [x] 4.1 `ContentView.init` builds one `RhythmSwitch` and hands it to the day screen and to
  `SettingsView`, as `design.md` § *The shell* says
- [x] 4.2 The day screen's rows draw what `wordsInRhythmsPlace(of:)` answers; for `nil` the name stands
  alone, with no hyphen, and VoiceOver reads the name alone
- [x] 4.3 `SettingsView` draws the card in `design.md` § *What the shell draws*, directly after
  Birthdays, with "Rhythm" and "Every commitment's rhythm, on the day screen." verbatim
- [x] 4.4 The app target builds for the simulator; `CommitmentsView.swift` and `LookBackView.swift` are
  untouched, and `git diff --stat origin/main -- src/DayByDayKit/Sources` lists `RhythmSwitch.swift`,
  `DayScreen.swift` and `DayView.swift` alone

## 5. The records

- [x] 5.1 Confirm ADR-1034's 2026-12-27 amendment and `CONTEXT.md` § *Rhythm switch* describe what
  shipped; a sentence that turns out wrong is a stop and a report, never an edit
- [x] 5.2 Confirm `openspec/specs/` was not hand-edited on this branch (rule 2):
  `git diff --stat origin/main... -- openspec/specs/` reports nothing

## The walk

A fresh install, light only, on the real date. "Protein" is made on Commitments, a total with a target
of 140 on every day, kept from today, and 37 is added to it on today. "Nails"' latest due day on or
before today is shifted through its menu: to today where it is before today, to the day before where it
is today. Either way today holds a shifted "Nails" row.

- [x] W.1 Today, the switch never touched — "Creatine", "Magnesium" and "Weight" by name alone with no hyphen, "Yuno" with its count of 5x a week, "Protein" over "37 of 140", "Nails" with "from" or "to" and a date.
- [x] W.2 Settings — the *Rhythm* card directly after *Birthdays*, off, its own footer below it.
- [x] W.3 Today, straight after the switch is turned on and Settings closed with Done — the same rows in the same places, "Every day" after "Creatine", "Magnesium", "Protein" and "Weight", "Yuno" and "Nails" saying what W.1 shows.
- [x] W.4 Commitments, the switch turned off again — every commitment still with its rhythm, "Nails - Every 4 days" and "Yuno - 5x a week" among them.
- [x] W.5 **The handover** — W.1–W.4, taken on the final build, are posted to the PR with `pnpm run walk -- --post-only <pr>`, never `gh pr comment --attach`, before hand-back, and the implementer ticks this on that comment's URL. https://github.com/dbugmann-labs/daybyday/pull/462#issuecomment-8128209190

## 6. Gates and the archive handover

- [x] 6.1 `pnpm run verify` green, and `swift test` from `src/DayByDayKit` reporting every test passing
  and thirteen more than a run on `main` reports — both counts read off runs
- [x] 6.2 `openspec validate quiet-the-rhythm --strict` exits 0 and `pnpm run checks` is clean but for the
  one word-budget warning `design.md` § *Risks* names
- [x] 6.3 **G7** — the reviewer's findings answered, and the PR rebased onto current `main`
- [x] 6.4 The **implementer** ticks this box in its last commit before the archive, on the evidence that
  the change folder is committed, no other box here is unticked and W.5 carries its URL. The janitor
  then runs `/opsx:archive` itself and checks afterwards that `openspec/specs/day-screen/spec.md`
  gained this delta's four requirements and thirteen scenarios, that *A row gives back what a screen
  draws and what a tap makes* gained one sentence and kept its fourteen scenarios, and that no other
  spec file moved. **Any drift there is a stop and a report, never a hand-edit.**
