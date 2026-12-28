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

- [x] 4.1 The graph card's axis, gridlines and two labels read `bounds(over:)` for the days shown, as `design.md` § *The shell* has them, taken on opening and when the scroll phase returns to `idle`, and at no other moment
- [x] 4.2 The scroll's state lives in a view that is handed the graph, and scrolling does not evaluate `LookBackView.body`, read off a `Self._printChanges()` that is not committed
- [x] 4.3 The graph card is a new view for each span, so a change of span shows that span's newest days with the axis fitted to them and no point picked, wherever the graph was; nothing writes the new span's left edge into the old chart
- [x] 4.4 On Month and 3 months the dates follow the graph as `design.md` § *The dates follow the graph* has them, one of them whole wherever it stands, on a history shorter than the window and at both ends of a scroll; Year's and All's are placed as shipped
- [x] 4.5 Nothing of a number's graph is drawn outside the plot, which a total's need not be clipped for; the dots at the lowest and the highest are whole, and the label lane keeps one width through a scroll
- [x] 4.6 The comments in `LookBackView.swift` and `LookBack.swift` that say the bounds never move, or come from the range, say what is now so, as do those on how the dates are placed
- [x] 4.7 `git diff --stat origin/main... -- src/DayByDay/` lists `LookBackView.swift` alone; the app target builds for the simulator, and `WalkthroughUITests` passes unedited

## 5. The records

- [x] 5.1 `git diff --stat origin/main... -- openspec/specs/` reports nothing (rule 2), and `CONTEXT.md` is as this folder's PR left it and has not been edited since G4

## 6. The gates and the archive handover

- [x] 6.1 `openspec validate fit-the-number-graph --strict` exits 0, and `pnpm run checks` is clean
- [x] 6.2 `pnpm run verify` is green, and `swift test` in `src/DayByDayKit` passes with 8 more tests than a run on `origin/main` reports, both counts read off runs
- [x] 6.3 **G7** — the reviewer's findings are answered, and the PR is rebased onto current `main`
- [x] 6.4 **The archive handover — `implementer` ticks this in its last commit before the archive**, once every other box is ticked and the walk comment's URL is in W.8. The janitor runs `/opsx:archive` itself, never a hand-applied version of the sync it prints, then reads the spec diff: `look-back` alone moves, gaining one requirement and 8 scenarios and changing three requirements. **Any other drift is a stop and a report, never a hand-edit**: the archive path is denied to every edit, so a box left unticked here cannot be reached afterwards.

## 7. The date held at larger text, and the lane

Built before the boxes open above and the walk below. 4.4 stands but for the date held where none is
whole, which 7.1 corrects; 7.2 changes nothing that is drawn.

- [x] 7.1 Where no date is whole on the plot, the one held is chosen by its own day, as `design.md` § *The dates follow the graph* has it, and the comment above `dayLabels` says so. First run W.7 on the build as it stands and see it say a day off the plot — catches the nearest measured by where the label is drawn, a kept date taken though its day is off the plot, no date where every day on the plot was left out as crowded, and a date changed at the default text size
- [x] 7.2 The width of the lane of the two value labels is measured once for a graph and a text size, and not at each step of a scroll, read off a count of the measurements that is not committed — catches the values measured again in `body`, a lane left at its old width when the text size changes with the page open, and a total's target labels, which are placed later, no longer widening it

## The walk

A fresh install, walked on the simulator, light only; `pnpm run walk` uninstalls the app, so every
value is typed through the day screen, on days reached by its day picker. "Weight" is on the day-one
roster, daily since 4 September 2026 on a range of 40 to 150. It takes about ten values over the last
ten weeks: half on the newest 31 days, between 73.6 and 74.9 and both of these among them, and half
spread over the weeks before, between 76 and 80, the last within ten days of the newest 31. "Mood", a number
between 1 and 10 kept every day, is added on the commitments screen and takes two or three values
between 5 and 8.

W.7 is a run of its own after the others, with a test that types two values and attaches that picture
alone; `walk/` keeps the rest. The text size is that of this worktree's own simulator, `DayByDay walk
daybyday-fit-the-number-graph`, and of no other. With it booted, `xcrun simctl ui <udid> content_size`
reads the size it has, `xcrun simctl ui <udid> content_size accessibility-extra-extra-extra-large` sets
the largest, and the same command with the size that was read puts it back once the run is over,
passed or failed. A picture that comes out at the default size is a stop.

- [x] W.1 Weight's look-back on Month, as it opens: "74.9" over "73.6" at the axis, a trace that rises and falls between them. Where it comes in from an older, higher value it passes a little above the top gridline, into the plot's 6pt margin, and is cut at the plot's edge: that is right, since the gridline is the highest value shown and the older one is higher.
- [x] W.2 The same visit after tapping "Year": "73.6" still at the foot and the greatest of the older values at the top, every value on screen.
- [x] W.3 A fresh visit, on Month, swiped back until only the older values are on screen, and at rest: both labels between 76 and 80, being the least and the greatest of the values drawn, at least one date whole under the graph, on its own gridline and among the days drawn, and the average card saying the figure W.1's did.
- [x] W.4 From W.3, after tapping "3 months", swiping a little back and tapping "Month": the newest days again, with W.1's two labels, trace and dates.
- [x] W.5 Mood's look-back on Month: "10" over "1", its few values between them.
- [x] W.6 phone: on the owner's phone, Weight's graph is no longer flat; scrolling it back is smooth, moves the dates with it and leaves the top and bottom alone under the finger, then lets them settle without a jolt; and a change of span does not flash. A number kept for long, flung back on Month and on Year with the trend on, does not stutter. Walked by the owner on their phone on 28 December 2026.
- [x] W.7 Weight's look-back on Month at the largest accessibility text size, its two values typed 34 and 55 days back and both with a decimal, such as 78.4 and 76.2, dragged back until both dots are on screen: the date under the graph is that of a day on it, between the two dots. It may be wider than the plot and run out to its left, below the values.
- [x] W.8 **The handover**: W.1 to W.5 and W.7, all taken again on the final build, are posted to the PR with `pnpm run walk -- --post-only <pr>` before hand-back, never with `gh pr comment --attach`, and this box is ticked on that comment's URL. https://github.com/dbugmann-labs/daybyday/pull/461#issuecomment-8149921701
