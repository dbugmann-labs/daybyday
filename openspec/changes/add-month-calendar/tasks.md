**Anything that fails or surprises is a stop and a report, never a workaround** (`AGENTS.md` rule 5).
That includes a rebase conflict in this folder or in `openspec/specs/`, a scenario that cannot be
written as a test without changing its title, a carried test other than 1.3's that has to be edited or
turns red, and a Kit signature that has to differ from `design.md` § *The seam*.

Rule 3 governs § 2 to § 6: take the next unticked box and write the one test named for it, its title the
scenario's verbatim, which `pnpm run check:scenarios` checks. Watch it fail, make it pass, then take the
next. A test that passes as written, on code an earlier box asked for, is a guard: prove it by breaking
the rule its box names, watching it fail, and putting the code back. Every test reaches its look-back
through `CommitmentsScreen.lookBack(at:)`.

## 1. Before a rule is written

- [x] 1.1 From the repo root, `pnpm run check:scenarios` reports exactly this change's 24 new scenarios uncovered and no other, and `openspec validate add-month-calendar --strict` exits 0 on a branch rebased onto current `main`
- [x] 1.2 `Month`, `Week`, `Day` and `DayOutcome` exist with the signatures in `design.md` § *The seam*, and `months` takes the place of `lines`, holding for now only the months that hold a line, each week line in the month of the last of its days said in weeks, which `WeekTally` has already; a helper in the test target reads the lines off the months in order, and every carried test but 1.3's passes with its assertions unedited
- [x] 1.3 a look-back says nothing between the lines either side of a boundary — carried, its expected order changed as the delta has it: March's month line, its two weeks, then February and January

## 2. The months and the lines they hold

- [x] 2.1 a look-back at a commitment of any kind says a month calendar for each month since the day it is kept from, newest first — catches months said only where a line stands, or none on an empty number's page
- [x] 2.2 a stopped commitment's month calendars end with the month of the day it was kept until — catches a calendar for the present month
- [x] 2.3 a look-back at a commitment kept from a day after today says no month calendar — catches an empty calendar for the month to come
- [x] 2.4 a month calendar says every day of its month in the place of its weekday, Monday first — catches a week starting on Sunday, a row too many, or days before the kept-from day left out
- [x] 2.5 a week two months share stands in the month its last counted day falls in, and is said once — catches a week placed by its Monday, its first counted day or its Sunday, or said in both months
- [x] 2.6 a week a gap cuts short stands in the month of its last counted day, and a week a gap fills in the month of its last day — catches a gap day read as a counted one, or a week without a counted day left out

## 3. What each day was

- [x] 3.1 a month calendar says each day of a weekday set as kept, missed, declined or not due — catches a decline said as missed, or a day not due as missed
- [x] 3.2 a month calendar says a due day of a number or a note that holds nothing as missed — catches the calendar formed for a tick alone
- [x] 3.3 a month calendar says a day short of its own era's target as missed, whatever the newest target is — catches the newest target read for every day
- [x] 3.4 a month calendar says an unkept day of a weekly quota as not due and never as missed — catches a quota's days read as due every day
- [x] 3.5 a month calendar reads each day against the rhythm of the era that holds it — catches the newest schedule read for every day
- [x] 3.6 a month calendar says a shifted due day on the day it landed and the day it came from as not due — catches the schedule asked with no shift, on either side of a month's end
- [x] 3.7 a month calendar says a waiting row's due day as missed until it is kept, and then not due — catches a waiting day said as something else, or a ring left on a day that was kept later
- [x] 3.8 a month a weekday set and a weekly quota share holds its month line and its week lines — catches a quota's day counted into the month line, or the one mixed month said twice

## 4. The days the look-back does not count

- [x] 4.1 a month calendar counts no day before the day the commitment is kept from, and none after today — catches a day to come said missed or not due
- [x] 4.2 a stopped commitment's month calendar counts no day after the day it was kept until, a tick there included — catches a kept day after the stop
- [x] 4.3 a month calendar counts no day of a gap, a record there included — catches a month all in a gap left out, or its record said
- [x] 4.4 a month calendar counts no day days away hide, and says one holding a record — catches a missed day under days away, or the kept one hidden
- [x] 4.5 a month calendar says an every-N-days commitment's due days on the count begun again after days away — catches the count carried on from before

## 5. Today

- [x] 5.1 a month calendar says no outcome on a due today until it is kept or declined — catches a ring on today, or a fraction changed to agree with it
- [x] 5.2 a month calendar says a today the commitment is not due on as not due — catches every today left without an outcome
- [x] 5.3 a stopped commitment's month calendar still says which day is today — catches today read off the last day counted

## 6. The words

- [x] 6.1 a month calendar says a day in words as its date and its outcome — catches a word said for a day not counted
- [x] 6.2 a month calendar says today in words after its date, and an outcome only where it has one — catches the two words the other way round

## 7. The shell (ADR-1019: no rule the Kit does not state)

- [x] 7.1 One view draws the four marks and takes a size, as `design.md` § *The shell* has them, and nothing else draws a kept, missed or declined day in the calendar
- [x] 7.2 The months are a view of their own that holds which are open; opening or shutting one and scrolling the page evaluate neither `LookBackView.body` nor `lookBack(at:)`, read off a `Self._logChanges()` that is not committed
- [x] 7.3 The months stand on each page where `design.md` § *Which pages change* has them, an empty number's, total's and note's included, always under the heading "Months"
- [x] 7.4 At the largest accessibility text size all seven columns stand on the screen with no number cut, no month's name breaks inside a word, and each fraction is whole; read off a run on this worktree's own simulator, `DayByDay walk daybyday-add-month-calendar`, its text size set with `xcrun simctl ui <udid> content_size accessibility-extra-extra-extra-large` and put back after to what it was
- [x] 7.5 VoiceOver reads a month line and a day as `design.md` § *The shell* has them, checked as the labels and values a UI test reads off the page, by a test that is not committed
- [x] 7.6 `heading(for:)`, `linesSection` and `LookBackGridLine`'s caption are gone, and the comments in `LookBackView.swift` and `LookBack.swift` that speak of lines in one order, of "Weeks" or of "Months and weeks" say what is now so
- [x] 7.7 `git diff --stat origin/main... -- src/DayByDay/` lists `LookBackView.swift` and the one new file alone; the app target builds for the simulator, and `WalkthroughUITests` passes unedited

## 8. The records

- [x] 8.1 `git diff --stat origin/main... -- openspec/specs/` reports nothing (rule 2), and `CONTEXT.md` and `docs/adr/` are as this folder's PR left them and have not been edited since G4

## 9. The gates and the archive handover

- [x] 9.1 `openspec validate add-month-calendar --strict` exits 0, and `pnpm run checks` is clean
- [x] 9.2 `pnpm run verify` is green, and `swift test` in `src/DayByDayKit` passes with 24 more tests than a run on `origin/main` reports, both counts read off runs
- [x] 9.3 **G7** — the reviewer's findings are answered, and the PR is rebased onto current `main`
- [x] 9.4 **The archive handover — `implementer` ticks this in its last commit before the archive**, once every other box is ticked and the walk comment's URL is in W.6. The janitor runs `/opsx:archive` itself, never a hand-applied version of the sync it prints, then reads the spec diff: `look-back` alone moves, gaining six requirements and 24 scenarios and changing three requirements. **Any other drift is a stop and a report, never a hand-edit**: the archive path is denied to every edit, so a box left unticked here cannot be reached afterwards.

## The walk

A fresh install, walked on the simulator, light only; `pnpm run walk` uninstalls the app, so every tick is
made on the day screen, on past days reached by its day picker and its week strip. "The earlier month" is
the calendar month before the one the walk runs in. All three commitments are on the day-one roster since 4
September 2026: "Gym" on Monday, Wednesday and Saturday, "Yuno" five times a week, and "Weight" every day
on a range of 40 to 150.

W.1 is taken first, with nothing typed. Then, in the earlier month, tick Gym on four of its days, decline
it on one through the row's long press, and leave the rest of its days alone. Tick Yuno on a few days of
the present month and of the weeks before. Type Weight on three of the last fourteen days; its field opens
holding the last number typed, so clear it before typing the next. On the first days of a month the
present month holds little, and that is right: tick and type on today too, and in W.5 open the earlier
month as well.

- [x] W.1 Weight's page with no number yet: "No number yet.", then "Months" at the same left edge, the present month open with a ring under each day that is over and none under today, whose number is blue.
- [x] W.2 Gym's page as it opens: "Months", the present month open under its fraction, the letters M T W T F S S over the numbers, today's number blue, the days still to come paler, and every earlier month a line with its fraction and a chevron.
- [x] W.3 The same visit after a tap on the earlier month, scrolled until its whole calendar is on screen: green circles, rings, one dash and bare numbers in one picture, as many circles as its fraction says kept, and "1 declined" under its name.
- [x] W.4 Yuno's page: the present month open with green circles and no ring anywhere, its week lines under the numbers in the same card, the running week first, each with its fraction, and the months' own lines with none.
- [x] W.5 Weight's page scrolled to below its graph: the average, then "Months", a green circle under each day typed and a ring under every other day that is over, and the shut months names alone.
- [x] W.6 **The handover**: W.1 to W.5 on the final build are posted to the PR with `pnpm run walk -- --post-only <pr>` before hand-back, never with `gh pr comment --attach`, and this box is ticked on that comment's URL. https://github.com/dbugmann-labs/daybyday/pull/469#issuecomment-8161545983
