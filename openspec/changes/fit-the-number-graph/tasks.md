**Anything that fails or surprises is a stop and a report, never a workaround** (`AGENTS.md` rule 5).
That includes a rebase conflict in this folder or in `openspec/specs/`, a scenario that cannot be
written as a test without changing its title, a test that passes before the code it names is
written (but for the guards below), a carried test outside § 3 that has to be edited or turns red,
and a Kit signature that has to differ from `design.md` § *The seam*.

Rule 3 governs § 2: take the next unticked box and write the one test named for it, its title the
scenario's verbatim, which `pnpm run check:scenarios` checks. Watch it fail, make it pass, then take
the next. A test names the days shown as places in the graph's `days`. **2.4 to 2.8 are guards**: one
may pass as written, on code an earlier box asked for. Prove it by breaking the rule it names,
watching it fail, and putting the code back.

## 1. Before a line is written

- [x] 1.1 From the repo root, `pnpm run check:scenarios` reports exactly this change's 8 new scenarios uncovered and no other, and `openspec validate fit-the-number-graph --strict` exits 0 on a branch rebased onto current `main`
- [x] 1.2 `bounds(over:)` and `Bounds` exist with the signatures in `design.md` § *The seam*, beside the four stored members and answering what they answer whatever days are shown, and every carried test still passes

## 2. `LookBack` — the bounds of the days shown

- [x] 2.1 a number commitment's graph with a range too wide to pick from runs between the values its points say — catches the range's ends still taken, a second short-range rule with its limit elsewhere, or an older era's range deciding
- [x] 2.2 a number commitment's graph says the lowest and the highest of the points on the days shown — catches a run one day too long or too short at either end, or bounds taken over every day
- [x] 2.3 a number commitment's graph with no point on the days shown says the lowest and the highest of every point it says — catches a crash, zeros, or the nearest value alone
- [x] 2.4 a number commitment's graph keeps a short range whole on days shown that hold no point — catches the rule of 2.3 reaching a short range
- [x] 2.5 a number commitment's graph with fewer days than are shown says the lowest and the highest of the points it has — catches a run past either end of `days` trapping or refused
- [x] 2.6 a number commitment's graph widens a short range only while a point outside it is on a day shown — catches widening by every point the graph says
- [x] 2.7 a number commitment's graph takes neither its lowest nor its highest from its trend — catches trend points read beside the points
- [x] 2.8 a total commitment's graph says the same lowest and highest whichever of its days are shown — catches a total fitted to the days shown

## 3. The carried tests

- [x] 3.1 `Graph` no longer holds `lowest`, `lowestInWords`, `highest` or `highestInWords`, and the eight carried tests in `LookBackTests.swift` that read them read `bounds(over:)` for every day of the graph instead, seven with their expected values untouched
- [x] 3.2 a look-back says a number below zero with a leading minus — the eighth: its graph now says "-3" and "-3", its range of -10 to 10 being too wide to pick from
- [x] 3.3 a number commitment's graph runs between the range its newest era declares — gains the range of 0 to 10, which catches a short range of ten numbers rather than eleven
- [x] 3.4 `Commitment.Range.isShort` is the one short-range rule in the Kit, read by `DayView` and `LookBack` alike, and no day-screen test is edited

## 4. The shell (ADR-1019: no rule the Kit does not state)

- [ ] 4.1 The graph card's axis, gridlines and two labels read `bounds(over:)` for the days shown, as `design.md` § *The shell* has them, taken on opening, on a change of span and when the scroll phase returns to `idle`, and at no other moment
- [ ] 4.2 The scroll's state lives in a view that is handed the graph, and scrolling does not evaluate `LookBackView.body`, read off a `Self._printChanges()` that is not committed
- [ ] 4.3 A change of span leaves the graph where the shipped page leaves it, and the labels say the days then on screen
- [ ] 4.4 Nothing is drawn above or below the plot, the dots at the lowest and the highest are whole, and the label lane keeps one width through a scroll
- [ ] 4.5 The comments in `LookBackView.swift` and `LookBack.swift` that say the bounds never move, or come from the range, say what is now so
- [ ] 4.6 `git diff --stat origin/main... -- src/DayByDay/` lists `LookBackView.swift` alone; the app target builds for the simulator, and `WalkthroughUITests` passes unedited

## 5. The records

- [ ] 5.1 `git diff --stat origin/main... -- openspec/specs/` reports nothing (rule 2), and `CONTEXT.md` is as this folder's PR left it and has not been edited since G4

## 6. The gates and the archive handover

- [ ] 6.1 `openspec validate fit-the-number-graph --strict` exits 0, and `pnpm run checks` is clean
- [ ] 6.2 `pnpm run verify` is green, and `swift test` in `src/DayByDayKit` passes with 8 more tests than a run on `origin/main` reports, both counts read off runs
- [ ] 6.3 **G7** — the reviewer's findings are answered, and the PR is rebased onto current `main`
- [ ] 6.4 **The archive handover — `implementer` ticks this in its last commit before the archive**, once every other box is ticked and the walk comment's URL is in W.6. The janitor runs `/opsx:archive` itself, never a hand-applied version of the sync it prints, then reads the spec diff: `look-back` alone moves, gaining one requirement and 8 scenarios and changing three requirements. **Any other drift is a stop and a report, never a hand-edit**: the archive path is denied to every edit, so a box left unticked here cannot be reached afterwards.

## The walk

A fresh install, walked on the simulator, light only; `pnpm run walk` uninstalls the app, so every
value is typed through the day screen, on days reached by its day picker. "Weight" is on the day-one
roster, daily since 4 September 2026 on a range of 40 to 150. It takes about ten values over the last
ten weeks: half on the newest 31 days, between 73.6 and 74.9 and both of these among them, and half
spread over the weeks before, between 76 and 80, the last within ten days of the newest 31. "Mood", a number
between 1 and 10 kept every day, is added on the commitments screen and takes two or three values
between 5 and 8.

- [ ] W.1 Weight's look-back on Month, as it opens: "74.9" over "73.6" at the axis, a trace that rises and falls between them, and nothing drawn above or below the plot where the trace comes in from an older value.
- [ ] W.2 The same visit after tapping "Year": "73.6" still at the foot and the greatest of the older values at the top, every value on screen.
- [ ] W.3 A fresh visit, on Month, swiped back until only the older values are on screen, and at rest: both labels between 76 and 80, being the least and the greatest of the values drawn, and the average card saying the figure W.1's did.
- [ ] W.4 Mood's look-back on Month: "10" over "1", its few values between them.
- [ ] W.5 phone: on the owner's phone, Weight's graph is no longer flat, and scrolling it back leaves the top and bottom alone under the finger, then lets them settle without a jolt.
- [ ] W.6 **The handover**: W.1 to W.4, taken on the final build, are posted to the PR with `pnpm run walk -- --post-only <pr>` before hand-back, never with `gh pr comment --attach`, and this box is ticked on that comment's URL.
