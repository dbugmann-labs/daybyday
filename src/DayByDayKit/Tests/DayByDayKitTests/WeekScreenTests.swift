import Foundation
import Testing

@testable import DayByDayKit

/// Fresh places, a record and a roster in one temporary directory.
struct WeekPlaces {
    let directory: URL
    let record: URL
    let roster: URL
    let oneOffs: URL

    init() {
        directory = FileManager.default.temporaryDirectory
            .appendingPathComponent(UUID().uuidString, isDirectory: true)
        record = directory.appendingPathComponent("record.json")
        roster = directory.appendingPathComponent("roster.json")
        oneOffs = directory.appendingPathComponent("one-offs.json")
    }

    @MainActor
    func week(asOf today: CalendarDate) -> WeekScreen {
        WeekScreen(asOf: today, keepingRecordAt: record, keepingRosterAt: roster)
    }
}

private func date(_ year: Int, _ month: Int, _ day: Int) -> CalendarDate {
    CalendarDate(year: year, month: month, day: day)!
}

private let letters = ["M", "T", "W", "T", "F", "S", "S"]

private let gymDays: Schedule = .weekdays([.monday, .wednesday, .saturday])
private let everyDay: Schedule = .weekdays([
    .monday, .tuesday, .wednesday, .thursday, .friday, .saturday, .sunday,
])

private func commitment(
    _ name: String, _ schedule: Schedule = everyDay, keptFrom: CalendarDate = date(2026, 8, 1),
    kind: Commitment.Kind = .tick
) -> Commitment {
    Commitment(name: name, schedule: schedule, keptFrom: keptFrom, kind: kind)!
}

private let lenses = commitment(
    "Contact lenses", .everyNDays(DayInterval(days: 14)!, from: date(2026, 8, 25)),
    keptFrom: date(2026, 8, 25))

private func quota(_ times: Int) -> Schedule {
    .weeklyQuota(WeeklyQuota(timesPerWeek: times)!)
}

/// Says days away from `first` through `last` over `commitments`, through a commitments screen.
@MainActor
private func sayDaysAway(
    from first: CalendarDate, through last: CalendarDate, over commitments: [Commitment],
    at places: WeekPlaces
) {
    let screen = CommitmentsScreen(
        asOf: first, keepingRosterAt: places.roster, keepingRecordAt: places.record,
        keepingOneOffsAt: places.oneOffs)
    #expect(screen.sayDaysAway(named: "", from: first, through: last, over: commitments) == nil)
}

@MainActor
private func row(_ name: String, in screen: WeekScreen) throws -> WeekScreen.Row {
    try #require(screen.week.groups.flatMap(\.rows).first { $0.name == name })
}

@MainActor
private func outcomes(_ name: String, in screen: WeekScreen) throws -> [DayOutcome?] {
    try row(name, in: screen).marks.map(\.outcome)
}

/// What the month calendar of the look-back at `name` says of each day of `dates`, asked for
/// through a commitments screen opened at `places` as of `today`.
@MainActor
private func calendar(
    of name: String, on dates: [CalendarDate], at places: WeekPlaces, asOf today: CalendarDate
) throws -> [LookBack.Day?] {
    let screen = CommitmentsScreen(
        asOf: today, keepingRosterAt: places.roster, keepingRecordAt: places.record,
        keepingOneOffsAt: places.oneOffs)
    let held = try #require((screen.kept + screen.stopped).first { $0.name == name })
    let months = try #require(screen.lookBack(at: held)).months
    return dates.map { day in
        let inWords = "\(LookBackWords.monthNames[day.month]!) \(day.year)"
        return months.first { $0.inWords == inWords }?.rows.flatMap { $0 }
            .compactMap { $0 }.first { $0.number == day.day }
    }
}

/// Holds each of `names` on the week shown against what its month calendar says, day for day.
@MainActor
private func expectTheMonthCalendar(
    of names: [String], in screen: WeekScreen, at places: WeekPlaces, asOf today: CalendarDate
) throws {
    let dates = screen.week.days.compactMap(\.date)
    for name in names {
        let said = try calendar(of: name, on: dates, at: places, asOf: today)
        for (mark, (day, held)) in zip(try row(name, in: screen).marks, zip(dates, said)) {
            #expect(mark.outcome == (day.days(until: today) >= 0 ? held?.outcome : nil))
            if day.days(until: today) >= 0 {
                #expect(mark.inWords == held?.inWords)
            }
        }
    }
}

@MainActor
@Test("a week screen says its week in words, and each day by its letter and its date")
func aWeekScreenSaysItsWeekInWordsAndEachDayByItsLetterAndItsDate() {
    let screen = WeekPlaces().week(asOf: date(2026, 12, 24))

    #expect(screen.week.inWords == "21–27 Dec 2026")
    #expect(screen.week.days.map(\.letter) == letters)
    #expect(screen.week.days.map(\.date) == (21...27).map { date(2026, 12, $0) })
    #expect(screen.week.days.map(\.isToday) == [false, false, false, true, false, false, false])

    let turn = WeekPlaces().week(asOf: date(2027, 1, 1))
    #expect(turn.week.inWords == "28 Dec 2026 – 3 Jan 2027")
    #expect(turn.week.days.first?.date == date(2026, 12, 28))
    #expect(turn.week.days.last?.date == date(2027, 1, 3))
}

@MainActor
@Test("a week at either end of the calendar holds seven letters, and no date past that end")
func aWeekAtEitherEndOfTheCalendarHoldsSevenLettersAndNoDatePastThatEnd() {
    let first = WeekPlaces().week(asOf: date(1583, 1, 1))

    #expect(first.week.inWords == "1–2 Jan 1583")
    #expect(first.week.days.map(\.letter) == letters)
    #expect(
        first.week.days.map(\.date) == [nil, nil, nil, nil, nil, date(1583, 1, 1), date(1583, 1, 2)])

    let last = WeekPlaces().week(asOf: date(9999, 12, 31))
    #expect(last.week.inWords == "27–31 Dec 9999")
    #expect(last.week.days.map(\.letter) == letters)
    #expect(last.week.days.map(\.date).suffix(2) == [nil, nil])

    #expect(first.previousWeek == nil)
    #expect(first.nextWeek == nil)
    #expect(last.previousWeek == nil)
    #expect(last.nextWeek == nil)
}

@MainActor
@Test("the week says what the month calendar says of a shifted day, a declined one and one that waited")
func theWeekSaysWhatTheMonthCalendarSaysOfAShiftedDayADeclinedOneAndOneThatWaited() throws {
    let places = WeekPlaces()
    let gym = commitment("Gym", gymDays, keptFrom: date(2026, 8, 25))
    let roster = try RosterStore(at: places.roster)
    try roster.add(gym)
    try roster.add(lenses)
    #expect(try roster.shift(gym, from: date(2026, 9, 7), to: date(2026, 9, 8)))
    let shifted = try #require(roster.roster.commitments.first)
    let record = try RecordStore(at: places.record)
    try record.add(try #require(Tick(shifted, on: date(2026, 9, 8))))
    try record.add(
        try #require(Decline(for: shifted, on: date(2026, 9, 9), reason: nil)))
    let thursday = date(2026, 9, 10)
    let day = DayScreen(
        startingFrom: [], asOf: thursday, keepingRecordAt: places.record,
        keepingRosterAt: places.roster, keepingOneOffsAt: places.oneOffs)

    let beforeTheTick = places.week(asOf: thursday)
    let monthBeforeTheTick = try calendar(
        of: "Contact lenses", on: [date(2026, 9, 8), thursday], at: places, asOf: thursday)

    try day.tick(try #require(day.dayView.rows.first { $0.name == "Contact lenses" }))
    let sunday = date(2026, 9, 13)
    let screen = places.week(asOf: sunday)

    #expect(
        try outcomes("Gym", in: screen)
            == [.notDue, .kept, .declined, .notDue, .notDue, .missed, .notDue])
    #expect(
        try outcomes("Contact lenses", in: screen)
            == [.notDue, .notDue, .notDue, .kept, .notDue, .notDue, .notDue])
    try expectTheMonthCalendar(
        of: ["Gym", "Contact lenses"], in: screen, at: places, asOf: sunday)

    let before = try outcomes("Contact lenses", in: beforeTheTick)
    #expect(before[1] == .missed)
    #expect(before[3] == .notDue)
    #expect(monthBeforeTheTick.map { $0?.outcome } == [.missed, .notDue])
}

@MainActor
@Test("the week says what the month calendar says of a week two rhythms share, one a gap cuts and one whose target changed")
func theWeekSaysWhatTheMonthCalendarSaysOfAWeekTwoRhythmsShareOneAGapCutsAndOneWhoseTargetChanged()
    throws
{
    let places = WeekPlaces()
    let run = commitment("Run", gymDays)
    let journal = commitment("Journal", kind: .note)
    let protein = commitment("Protein", kind: .total(target: Commitment.Target(120)!))
    let newerRun = try #require(
        Commitment(
            era: run, schedule: .weekdays([.tuesday, .thursday]), keptFrom: date(2026, 9, 9),
            kind: .tick))
    let newerProtein = try #require(
        Commitment(
            era: protein, schedule: everyDay, keptFrom: date(2026, 9, 9),
            kind: .total(target: Commitment.Target(100)!)))
    let roster = try RosterStore(at: places.roster)
    for held in [run, journal, protein] {
        try roster.add(held)
    }
    #expect(try roster.put(era: newerRun, on: run, keptUntil: date(2026, 9, 8), under: nil))
    #expect(try roster.put(era: newerProtein, on: protein, keptUntil: date(2026, 9, 8), under: nil))
    #expect(try roster.retire(journal, keptUntil: date(2026, 9, 8)))
    #expect(try roster.keepAgain(journal, from: date(2026, 9, 11)))

    let record = try RecordStore(at: places.record)
    try record.add(try #require(Tick(run, on: date(2026, 9, 7))))
    for day in [7, 9, 11] {
        try record.add(try #require(Note("A line", for: journal, on: date(2026, 9, day))))
    }
    try record.add(try #require(Addition(110, for: protein, on: date(2026, 9, 7))))
    try record.add(try #require(Addition(110, for: newerProtein, on: date(2026, 9, 9))))
    try record.add(try #require(Addition(90, for: newerProtein, on: date(2026, 9, 10))))

    let sunday = date(2026, 9, 13)
    let screen = places.week(asOf: sunday)

    #expect(
        try outcomes("Run", in: screen)
            == [.kept, .notDue, .notDue, .missed, .notDue, .notDue, .notDue])
    #expect(
        try outcomes("Journal", in: screen) == [.kept, .missed, nil, nil, .kept, .missed, nil])
    #expect(
        try outcomes("Protein", in: screen)
            == [.missed, .missed, .kept, .missed, .missed, .missed, nil])
    try expectTheMonthCalendar(
        of: ["Run", "Journal", "Protein"], in: screen, at: places, asOf: sunday)
}

@MainActor
@Test("the week says what the month calendar says of a weekly quota's part week, and of days away with and without a record")
func theWeekSaysWhatTheMonthCalendarSaysOfAWeeklyQuotasPartWeekAndOfDaysAwayWithAndWithoutARecord()
    throws
{
    let places = WeekPlaces()
    let yuno = commitment("Yuno", quota(5), keptFrom: date(2026, 9, 9))
    let creatine = commitment("Creatine")
    let roster = try RosterStore(at: places.roster)
    try roster.add(yuno)
    try roster.add(creatine)
    sayDaysAway(
        from: date(2026, 9, 8), through: date(2026, 9, 10), over: [creatine], at: places)
    let record = try RecordStore(at: places.record)
    for day in [7, 9] {
        try record.add(try #require(Tick(creatine, on: date(2026, 9, day))))
    }
    for day in [9, 11] {
        try record.add(try #require(Tick(yuno, on: date(2026, 9, day))))
    }

    let sunday = date(2026, 9, 13)
    let screen = places.week(asOf: sunday)

    #expect(
        try outcomes("Yuno", in: screen)
            == [nil, nil, .kept, .notDue, .kept, .notDue, .notDue])
    #expect(
        try outcomes("Creatine", in: screen)
            == [.kept, nil, .kept, nil, .missed, .missed, nil])
    try expectTheMonthCalendar(of: ["Yuno", "Creatine"], in: screen, at: places, asOf: sunday)
}

@MainActor
@Test("a week screen says no outcome on a due today until it is kept or declined, and none on a day to come")
func aWeekScreenSaysNoOutcomeOnADueTodayUntilItIsKeptOrDeclinedAndNoneOnADayToCome() throws {
    let wednesday = date(2026, 9, 9)
    let gym = commitment("Gym", gymDays)
    let protein = commitment("Protein", kind: .total(target: Commitment.Target(120)!))

    /// The places holding both, Gym ticked on the Saturday to come, and whatever `today` adds.
    func places(_ today: (RecordStore) throws -> Void = { _ in }) throws -> WeekPlaces {
        let places = WeekPlaces()
        let roster = try RosterStore(at: places.roster)
        try roster.add(gym)
        try roster.add(protein)
        let record = try RecordStore(at: places.record)
        try record.add(try #require(Tick(gym, on: date(2026, 9, 12))))
        try record.add(try #require(Addition(50, for: protein, on: wednesday)))
        try today(record)
        return places
    }

    let screen = try places().week(asOf: wednesday)
    #expect(try outcomes("Gym", in: screen) == [.missed, .notDue, nil, nil, nil, nil, nil])
    #expect(try outcomes("Protein", in: screen)[2] == nil)

    let kept = try places { try $0.add(try #require(Tick(gym, on: wednesday))) }
    #expect(try outcomes("Gym", in: kept.week(asOf: wednesday))[2] == .kept)

    let declined = try places {
        try $0.add(try #require(Decline(for: gym, on: wednesday, reason: nil)))
    }
    #expect(try outcomes("Gym", in: declined.week(asOf: wednesday))[2] == .declined)
}

@MainActor
@Test("a week screen says a day in the words the month calendar says it in")
func aWeekScreenSaysADayInTheWordsTheMonthCalendarSaysItIn() throws {
    let places = WeekPlaces()
    let gym = commitment("Gym", gymDays)
    try RosterStore(at: places.roster).add(gym)
    try RecordStore(at: places.record).add(try #require(Tick(gym, on: date(2026, 9, 7))))

    let screen = places.week(asOf: date(2026, 9, 9))

    #expect(
        try row("Gym", in: screen).marks.prefix(4).map(\.inWords) == [
            "7 September 2026, kept", "8 September 2026, not due", "9 September 2026, today",
            "10 September 2026",
        ])
}

@MainActor
private func names(in screen: WeekScreen) -> [String] {
    screen.week.groups.flatMap(\.rows).map(\.name)
}

@MainActor
@Test("a commitment has a row only in a week that counts a day of it")
func aCommitmentHasARowOnlyInAWeekThatCountsADayOfIt() throws {
    let places = WeekPlaces()
    let gym = commitment("Gym", keptFrom: date(2026, 9, 14))
    let run = commitment("Run", keptFrom: date(2026, 9, 13))
    let pool = commitment("Pool")
    let sauna = commitment("Sauna")
    let walk = commitment("Walk")
    let swim = commitment("Swim")
    let bike = commitment("Bike")
    let roster = try RosterStore(at: places.roster)
    for held in [gym, run, pool, sauna, walk, swim, bike] {
        try roster.add(held)
    }
    #expect(try roster.retire(pool, keptUntil: date(2026, 9, 6)))
    #expect(try roster.retire(sauna, keptUntil: date(2026, 9, 7)))
    #expect(try roster.delete(bike))
    sayDaysAway(from: date(2026, 9, 7), through: date(2026, 9, 13), over: [walk], at: places)
    sayDaysAway(from: date(2026, 9, 7), through: date(2026, 9, 12), over: [swim], at: places)

    let screen = places.week(asOf: date(2026, 9, 13))

    #expect(Set(names(in: screen)) == ["Run", "Sauna", "Swim"])
    screen.showPreviousWeek()
    #expect(Set(names(in: screen)) == ["Pool", "Sauna", "Walk", "Swim"])
}

@MainActor
@Test("a commitment stands once in a week its rhythm changed in or it was stopped and taken up again in, under its present name")
func aCommitmentStandsOnceInAWeekItsRhythmChangedInOrItWasStoppedAndTakenUpAgainInUnderItsPresentName()
    throws
{
    let places = WeekPlaces()
    let run = commitment("Run", gymDays)
    let journal = commitment("Journal")
    let newerRun = try #require(
        Commitment(
            era: run, schedule: .weekdays([.tuesday, .thursday]), keptFrom: date(2026, 9, 9),
            kind: .tick))
    let roster = try RosterStore(at: places.roster)
    try roster.add(run)
    try roster.add(journal)
    #expect(try roster.put(era: newerRun, on: run, keptUntil: date(2026, 9, 8), under: nil))
    #expect(try roster.rename(newerRun, to: "Jog"))
    #expect(try roster.retire(journal, keptUntil: date(2026, 9, 8)))
    #expect(try roster.keepAgain(journal, from: date(2026, 9, 11)))

    let screen = places.week(asOf: date(2026, 9, 13))

    #expect(names(in: screen) == ["Jog", "Journal"])
    screen.showPreviousWeek()
    #expect(names(in: screen) == ["Jog", "Journal"])
}

/// Each group of `screen`'s week: its category and its rows' names.
@MainActor
private func groups(in screen: WeekScreen) -> [Roster.Group.Named] {
    screen.week.groups.map { Roster.Group.Named($0.category, $0.rows.map(\.name)) }
}

private extension Roster.Group {
    struct Named: Equatable {
        let category: String?
        let names: [String]

        init(_ category: String?, _ names: [String]) {
            self.category = category
            self.names = names
        }
    }
}

@MainActor
@Test("a week screen's groups and rows stand in the day screen's order, those under no category last")
func aWeekScreensGroupsAndRowsStandInTheDayScreensOrderThoseUnderNoCategoryLast() throws {
    let places = WeekPlaces()
    let roster = try RosterStore(at: places.roster)
    try roster.add(commitment("Zinc", keptFrom: date(2026, 9, 21)), under: "Supplements")
    try roster.add(commitment("Sweep"))
    try roster.add(commitment("Gym"), under: "Sport")
    try roster.add(commitment("Creatine"), under: "Supplements")
    try roster.add(commitment("Run"), under: "Sport")

    let sunday = date(2026, 9, 13)
    let screen = places.week(asOf: sunday)

    let expected = [
        Roster.Group.Named("Supplements", ["Creatine"]),
        Roster.Group.Named("Sport", ["Gym", "Run"]),
        Roster.Group.Named(nil, ["Sweep"]),
    ]
    #expect(groups(in: screen) == expected)
    let day = DayScreen(
        startingFrom: [], asOf: sunday, keepingRecordAt: places.record,
        keepingRosterAt: places.roster, keepingOneOffsAt: places.oneOffs)
    #expect(
        day.dayView.groups.map { Roster.Group.Named($0.category, $0.rows.map(\.name)) } == expected)
}

/// The names of the rows under each category of `screen`'s week, whatever order they stand in.
@MainActor
private func categories(in screen: WeekScreen) -> [String?: Set<String>] {
    Dictionary(
        uniqueKeysWithValues: screen.week.groups.map { ($0.category, Set($0.rows.map(\.name))) })
}

@MainActor
@Test("a commitment stands in the group the day screen shows it in on the last day of the week it was kept on")
func aCommitmentStandsInTheGroupTheDayScreenShowsItInOnTheLastDayOfTheWeekItWasKeptOn() throws {
    let places = WeekPlaces()
    let gym = commitment("Gym")
    let run = commitment("Run")
    let yoga = commitment("Yoga")
    let newerGym = try #require(
        Commitment(era: gym, schedule: gymDays, keptFrom: date(2026, 9, 9), kind: .tick))
    let roster = try RosterStore(at: places.roster)
    for held in [gym, run, yoga] {
        try roster.add(held, under: "Sport")
    }
    #expect(try roster.put(era: newerGym, on: gym, keptUntil: date(2026, 9, 8), under: "Body"))
    #expect(try roster.retire(run, keptUntil: date(2026, 9, 8)))
    #expect(try roster.put(yoga, under: "Body"))

    let screen = places.week(asOf: date(2026, 9, 13))

    #expect(categories(in: screen) == ["Body": ["Gym", "Yoga"], "Sport": ["Run"]])
    screen.showPreviousWeek()
    #expect(categories(in: screen) == ["Sport": ["Gym", "Run"], "Body": ["Yoga"]])
}

@MainActor
@Test("a weekly quota's row says the days kept out of what the week owes")
func aWeeklyQuotasRowSaysTheDaysKeptOutOfWhatTheWeekOwes() throws {
    let places = WeekPlaces()
    let yuno = commitment("Yuno", quota(5))
    let weight = commitment("Weight", quota(3), kind: .number(range: nil))
    let roster = try RosterStore(at: places.roster)
    try roster.add(yuno)
    try roster.add(weight)
    let record = try RecordStore(at: places.record)
    let ticked =
        (24...31).map { date(2026, 8, $0) } + [1, 3, 4, 7, 10].map { date(2026, 9, $0) }
    for day in ticked {
        try record.add(try #require(Tick(yuno, on: day)))
    }
    try record.add(try #require(Number(72.5, for: weight, on: date(2026, 9, 7))))

    let screen = places.week(asOf: date(2026, 9, 8))

    #expect(try row("Yuno", in: screen).quotaInWords == "1/5")
    #expect(try row("Weight", in: screen).quotaInWords == "1/3")
    screen.showPreviousWeek()
    #expect(try row("Yuno", in: screen).quotaInWords == "4/5")
    screen.showPreviousWeek()
    #expect(try row("Yuno", in: screen).quotaInWords == "7/5")
}

@MainActor
@Test("a part week's figure is out of the part it owes, and a row no weekly quota holds says none")
func aPartWeeksFigureIsOutOfThePartItOwesAndARowNoWeeklyQuotaHoldsSaysNone() throws {
    let places = WeekPlaces()
    let yuno = commitment("Yuno", quota(5), keptFrom: date(2026, 9, 9))
    let swim = commitment("Swim", quota(3))
    let gym = commitment("Gym", gymDays)
    let newerSwim = try #require(
        Commitment(era: swim, schedule: gymDays, keptFrom: date(2026, 9, 9), kind: .tick))
    let roster = try RosterStore(at: places.roster)
    for held in [yuno, swim, gym] {
        try roster.add(held)
    }
    #expect(try roster.put(era: newerSwim, on: swim, keptUntil: date(2026, 9, 8), under: nil))
    let record = try RecordStore(at: places.record)
    for day in [9, 11] {
        try record.add(try #require(Tick(yuno, on: date(2026, 9, day))))
    }
    try record.add(try #require(Tick(swim, on: date(2026, 9, 7))))
    try record.add(try #require(Tick(newerSwim, on: date(2026, 9, 9))))
    try record.add(try #require(Tick(gym, on: date(2026, 9, 7))))

    let sunday = date(2026, 9, 13)
    let screen = places.week(asOf: sunday)

    #expect(try row("Yuno", in: screen).quotaInWords == "2/4")
    #expect(try row("Swim", in: screen).quotaInWords == "1/1")
    #expect(try row("Gym", in: screen).quotaInWords == nil)

    screen.showPreviousWeek()
    #expect(try row("Swim", in: screen).quotaInWords == "0/3")

    sayDaysAway(from: date(2026, 9, 12), through: sunday, over: [yuno], at: places)
    #expect(try row("Yuno", in: places.week(asOf: sunday)).quotaInWords == "2/2")

    // A quota that begins after today holds no counted day of its week, so the row says none.
    let later = WeekPlaces()
    let run = commitment("Run")
    let asAQuota = try #require(
        Commitment(era: run, schedule: quota(2), keptFrom: date(2026, 9, 11), kind: .tick))
    let other = try RosterStore(at: later.roster)
    try other.add(run)
    #expect(try other.put(era: asAQuota, on: run, keptUntil: date(2026, 9, 10), under: nil))
    #expect(try row("Run", in: later.week(asOf: date(2026, 9, 9))).quotaInWords == nil)
}

@MainActor
@Test("a week screen opens on the present week and pages back to the week its earliest commitment began in, and no further")
func aWeekScreenOpensOnThePresentWeekAndPagesBackToTheWeekItsEarliestCommitmentBeganInAndNoFurther()
    throws
{
    let places = WeekPlaces()
    let pool = commitment("Pool", keptFrom: date(2026, 8, 20))
    let roster = try RosterStore(at: places.roster)
    try roster.add(pool)
    try roster.add(commitment("Gym", keptFrom: date(2026, 9, 1)))
    #expect(try roster.retire(pool, keptUntil: date(2026, 8, 23)))

    let screen = places.week(asOf: date(2026, 9, 13))

    #expect(screen.week.inWords == "7–13 Sep 2026")
    #expect(screen.previousWeek != nil)
    #expect(screen.nextWeek == nil)
    screen.showNextWeek()
    #expect(screen.week.inWords == "7–13 Sep 2026")

    screen.showPreviousWeek()
    #expect(screen.week.inWords == "31 Aug – 6 Sep 2026")
    screen.showPreviousWeek()
    #expect(screen.week.inWords == "24–30 Aug 2026")
    #expect(screen.week.groups.isEmpty)
    screen.showPreviousWeek()
    #expect(screen.week.inWords == "17–23 Aug 2026")
    #expect(names(in: screen) == ["Pool"])

    #expect(screen.nextWeek != nil)
    #expect(screen.previousWeek == nil)
    screen.showPreviousWeek()
    #expect(screen.week.inWords == "17–23 Aug 2026")

    screen.showNextWeek()
    screen.showNextWeek()
    screen.showNextWeek()
    #expect(screen.week.inWords == "7–13 Sep 2026")
}

@MainActor
@Test("a week screen whose commitments all begin after its week, or that has none, offers no other week")
func aWeekScreenWhoseCommitmentsAllBeginAfterItsWeekOrThatHasNoneOffersNoOtherWeek() throws {
    let places = WeekPlaces()
    try RosterStore(at: places.roster).add(commitment("Gym", keptFrom: date(2026, 10, 1)))

    for screen in [places.week(asOf: date(2026, 9, 13)), WeekPlaces().week(asOf: date(2026, 9, 13))] {
        #expect(screen.week.inWords == "7–13 Sep 2026")
        #expect(screen.week.groups.isEmpty)
        #expect(screen.previousWeek == nil)
        #expect(screen.nextWeek == nil)
    }
}

/// Each row of `week` under its name: its outcomes and its figure.
private func row(_ name: String, of week: WeekScreen.Week?) throws -> WeekScreen.Row {
    try #require(week?.groups.flatMap(\.rows).first { $0.name == name })
}

@MainActor
@Test("the week on either side is answered whole, and paging there shows that same week")
func theWeekOnEitherSideIsAnsweredWholeAndPagingThereShowsThatSameWeek() throws {
    let places = WeekPlaces()
    let gym = commitment("Gym", gymDays)
    let yuno = commitment("Yuno", quota(5))
    let roster = try RosterStore(at: places.roster)
    try roster.add(gym)
    try roster.add(yuno)
    let record = try RecordStore(at: places.record)
    for day in [date(2026, 8, 24), date(2026, 9, 7)] {
        try record.add(try #require(Tick(gym, on: day)))
    }
    for day in [date(2026, 8, 25), date(2026, 9, 8)] {
        try record.add(try #require(Tick(yuno, on: day)))
    }
    let screen = places.week(asOf: date(2026, 9, 13))
    screen.showPreviousWeek()

    let before = try #require(screen.previousWeek)
    let after = try #require(screen.nextWeek)

    #expect(before.inWords == "24–30 Aug 2026")
    let gymBefore = try row("Gym", of: before).marks.map(\.outcome)
    #expect(gymBefore[0] == .kept)
    #expect(gymBefore[2] == .missed)
    #expect(gymBefore[5] == .missed)
    #expect(try row("Yuno", of: before).quotaInWords == "1/5")
    #expect(after.inWords == "7–13 Sep 2026")
    #expect(try row("Gym", of: after).marks[0].outcome == .kept)
    #expect(try row("Yuno", of: after).quotaInWords == "1/5")
    #expect(screen.week.inWords == "31 Aug – 6 Sep 2026")

    screen.showPreviousWeek()
    #expect(screen.week == before)
    screen.showNextWeek()
    screen.showNextWeek()
    #expect(screen.week == after)
}

@MainActor
@Test("a week screen returned to keeps its week and says what has been kept since")
func aWeekScreenReturnedToKeepsItsWeekAndSaysWhatHasBeenKeptSince() throws {
    let places = WeekPlaces()
    let gym = commitment("Gym")
    let run = commitment("Run")
    let pool = commitment("Pool")
    let roster = try RosterStore(at: places.roster)
    for held in [gym, run, pool] {
        try roster.add(held)
    }
    let sunday = date(2026, 9, 13)
    let saturdayBefore = date(2026, 9, 5)
    let screen = places.week(asOf: sunday)
    screen.showPreviousWeek()

    let day = DayScreen(
        startingFrom: [], asOf: sunday, keepingRecordAt: places.record,
        keepingRosterAt: places.roster, keepingOneOffsAt: places.oneOffs)
    day.showDay(saturdayBefore)
    try day.tick(try #require(day.dayView.rows.first { $0.name == "Gym" }))
    let changing = try RosterStore(at: places.roster)
    #expect(try changing.delete(run))
    #expect(try changing.rename(pool, to: "Swim"))

    screen.showNextWeek()
    screen.showPreviousWeek()
    #expect(try outcomes("Gym", in: screen)[5] == .missed)
    #expect(names(in: screen) == ["Gym", "Run", "Pool"])

    screen.returnedTo()

    #expect(screen.week.inWords == "31 Aug – 6 Sep 2026")
    #expect(names(in: screen) == ["Gym", "Swim"])
    #expect(try outcomes("Gym", in: screen)[5] == .kept)
}

@MainActor
@Test("a week screen returned to after its earliest commitment was deleted keeps its week and offers only the one after")
func aWeekScreenReturnedToAfterItsEarliestCommitmentWasDeletedKeepsItsWeekAndOffersOnlyTheOneAfter()
    throws
{
    let places = WeekPlaces()
    let pool = commitment("Pool", keptFrom: date(2026, 8, 3))
    let roster = try RosterStore(at: places.roster)
    try roster.add(pool)
    try roster.add(commitment("Gym", keptFrom: date(2026, 9, 1)))
    let screen = places.week(asOf: date(2026, 9, 13))
    for _ in 0..<5 {
        screen.showPreviousWeek()
    }
    #expect(screen.week.inWords == "3–9 Aug 2026")
    #expect(try RosterStore(at: places.roster).delete(pool))

    screen.returnedTo()

    #expect(screen.week.inWords == "3–9 Aug 2026")
    #expect(screen.week.groups.isEmpty)
    #expect(screen.previousWeek == nil)
    #expect(screen.nextWeek != nil)
}

@MainActor
@Test("a week screen shown again on the same day keeps its week, and on a later day stands on the present one")
func aWeekScreenShownAgainOnTheSameDayKeepsItsWeekAndOnALaterDayStandsOnThePresentOne() throws {
    let places = WeekPlaces()
    try RosterStore(at: places.roster).add(commitment("Gym"))
    let sunday = date(2026, 9, 13)
    let screen = places.week(asOf: sunday)
    screen.showPreviousWeek()

    screen.shown(asOf: sunday)
    #expect(screen.week.inWords == "31 Aug – 6 Sep 2026")

    screen.shown(asOf: date(2026, 9, 14))
    #expect(screen.week.inWords == "14–20 Sep 2026")
    #expect(screen.week.days.first { $0.isToday }?.date == date(2026, 9, 14))
    #expect(screen.nextWeek == nil)

    screen.shown(asOf: sunday)
    #expect(screen.week.inWords == "7–13 Sep 2026")
    #expect(screen.nextWeek == nil)
}

@MainActor
@Test("a week screen asked for the present week shows it, and stays where it shows it already")
func aWeekScreenAskedForThePresentWeekShowsItAndStaysWhereItShowsItAlready() throws {
    let places = WeekPlaces()
    try RosterStore(at: places.roster).add(commitment("Gym"))
    let screen = places.week(asOf: date(2026, 9, 13))
    for _ in 0..<3 {
        screen.showPreviousWeek()
    }

    screen.showPresentWeek()

    #expect(screen.week.inWords == "7–13 Sep 2026")
    #expect(screen.nextWeek == nil)
    let shown = screen.week
    let before = screen.previousWeek
    screen.showPresentWeek()
    #expect(screen.week == shown)
    #expect(screen.previousWeek == before)
}

private func write(_ text: String, at place: URL) throws {
    try FileManager.default.createDirectory(
        at: place.deletingLastPathComponent(), withIntermediateDirectories: true)
    try Data(text.utf8).write(to: place)
}

/// A day screen opened at `places` as of `today`, taking on nothing.
@MainActor
private func dayScreen(at places: WeekPlaces, asOf today: CalendarDate) -> DayScreen {
    DayScreen(
        startingFrom: [], asOf: today, keepingRecordAt: places.record,
        keepingRosterAt: places.roster, keepingOneOffsAt: places.oneOffs)
}

@MainActor
@Test("a week screen that cannot read its record or its roster says which, as the day screen does, and shows no row")
func aWeekScreenThatCannotReadItsRecordOrItsRosterSaysWhichAsTheDayScreenDoesAndShowsNoRow()
    throws
{
    let sunday = date(2026, 9, 13)
    let places = WeekPlaces()
    try RosterStore(at: places.roster).add(commitment("Gym"))
    try write("not a record", at: places.record)

    let screen = places.week(asOf: sunday)

    #expect(screen.recordState == .unreadable)
    #expect(screen.rosterState == .kept)
    #expect(screen.week.groups.isEmpty)
    #expect(screen.week.inWords == "7–13 Sep 2026")
    #expect(screen.previousWeek == nil)
    #expect(screen.saysACopyCanBeRestored)

    try write(#"{"version": 99, "ticks": []}"#, at: places.record)
    let later = places.week(asOf: sunday)
    #expect(later.recordState == .writtenByALaterVersion)
    #expect(later.week.groups.isEmpty)
    #expect(!later.saysACopyCanBeRestored)

    for bytes in ["not a roster", #"{"version": 99, "commitments": []}"#] {
        let other = WeekPlaces()
        try write(bytes, at: other.roster)
        let week = other.week(asOf: sunday)
        #expect(week.rosterState == dayScreen(at: other, asOf: sunday).rosterState)
        #expect(week.rosterState != .kept)
        #expect(week.recordState == .kept)
        #expect(week.week.groups.isEmpty)
    }

    try FileManager.default.removeItem(at: places.record)
    screen.returnedTo()
    #expect(names(in: screen) == ["Gym"])
    #expect(screen.previousWeek != nil)
}

@MainActor
@Test("a week screen shows no row while a restore or a save left unfinished stands beside its record")
func aWeekScreenShowsNoRowWhileARestoreOrASaveLeftUnfinishedStandsBesideItsRecord() throws {
    let sunday = date(2026, 9, 13)
    let gym = commitment("Gym")

    let restoring = WeekPlaces()
    try RosterStore(at: restoring.roster).add(gym)
    try write("not a restore", at: RestoreInProgress.place(besideRecordAt: restoring.record))
    let midRestore = restoring.week(asOf: sunday)
    #expect(midRestore.recordState == .unreadable)
    #expect(midRestore.rosterState == .notKept)
    #expect(midRestore.week.groups.isEmpty)

    let saving = WeekPlaces()
    try RosterStore(at: saving.roster).add(gym)
    try write("not a save", at: SaveInProgress.place(besideRecordAt: saving.record))
    let midSave = saving.week(asOf: sunday)
    #expect(midSave.recordState == .unreadable)
    #expect(midSave.rosterState == .kept)
    #expect(midSave.week.groups.isEmpty)

    for (places, week) in [(restoring, midRestore), (saving, midSave)] {
        let day = dayScreen(at: places, asOf: sunday)
        #expect(day.recordState == week.recordState)
        #expect(day.rosterState == week.rosterState)
    }
}

/// Every file and directory at and below `directory`, each file with its bytes; nothing where
/// there is no such directory.
private func contents(of directory: URL) throws -> [String: Data?] {
    let manager = FileManager.default
    guard manager.fileExists(atPath: directory.path) else {
        return [:]
    }
    var held: [String: Data?] = ["": nil]
    for path in try manager.subpathsOfDirectory(atPath: directory.path) {
        held[path] = try? Data(contentsOf: directory.appendingPathComponent(path))
    }
    return held
}

/// A roster and a record in the earliest form each was written in: "Gym" every day, ticked on
/// 12 September 2026.
private let earliestFormGym = """
    {"name": "Gym", "keptFrom": {"year": 2026, "month": 8, "day": 1},
     "schedule": {"weekdays": ["monday", "tuesday", "wednesday", "thursday", "friday",
     "saturday", "sunday"]}}
    """
private let earliestFormRoster =
    #"{"version": 1, "commitments": [{"commitment": \#(earliestFormGym)}]}"#
private let earliestFormRecord = """
    {"version": 1, "ticks": [{"commitment": \(earliestFormGym),
     "date": {"year": 2026, "month": 9, "day": 12}}]}
    """

/// Opens a week screen at `places` and asks it everything, expecting the directory to stand as
/// it did.
@MainActor
private func expectNothingWritten(at places: WeekPlaces) throws {
    let before = try contents(of: places.directory)
    let screen = places.week(asOf: date(2026, 9, 13))
    screen.showPreviousWeek()
    screen.showNextWeek()
    screen.showPreviousWeek()
    screen.showPresentWeek()
    screen.returnedTo()
    screen.shown(asOf: date(2026, 9, 13))
    screen.shown(asOf: date(2026, 9, 14))
    screen.showPreviousWeek()
    #expect(try contents(of: places.directory) == before)
}

@MainActor
@Test("a week screen leaves every place byte for byte as it was, one it cannot read among them")
func aWeekScreenLeavesEveryPlaceByteForByteAsItWasOneItCannotReadAmongThem() throws {
    let gym = commitment("Gym")

    /// Places holding "Gym" with a tick on 12 September.
    func kept() throws -> WeekPlaces {
        let places = WeekPlaces()
        try RosterStore(at: places.roster).add(gym)
        try RecordStore(at: places.record).add(try #require(Tick(gym, on: date(2026, 9, 12))))
        return places
    }

    try expectNothingWritten(at: try kept())

    let badRecord = try kept()
    try write("not a record", at: badRecord.record)
    try expectNothingWritten(at: badRecord)

    let badRoster = try kept()
    try write("not a roster", at: badRoster.roster)
    try expectNothingWritten(at: badRoster)

    let earlier = WeekPlaces()
    try write(earliestFormRoster, at: earlier.roster)
    try write(earliestFormRecord, at: earlier.record)
    // Read as a day screen would settle it, the tick shown, and nothing moved up.
    #expect(try outcomes("Gym", in: earlier.week(asOf: date(2026, 9, 13)))[5] == .kept)
    try expectNothingWritten(at: earlier)

    // A restore stopped after two of its writes, and a save that a day screen would undo.
    let unfinished = try kept()
    let copy = Copy(
        moment: Moment(on: date(2026, 9, 13), hour: 14, minute: 32)!, history: History(),
        roster: Roster(), oneOffs: OneOffs())
    try RestoreInProgress.restore(
        copy, recordAt: unfinished.record, rosterAt: unfinished.roster,
        oneOffsAt: unfinished.oneOffs,
        birthdayTicksAt: DayScreen.birthdayPlace(besideRecordAt: unfinished.record),
        stoppingAfter: 2)
    try SaveInProgress(carriedFrom: gym, to: commitment("Gym", gymDays))
        .keep(at: SaveInProgress.place(besideRecordAt: unfinished.record))
    try expectNothingWritten(at: unfinished)

    let torn = try kept()
    try SaveInProgress(carriedFrom: gym, to: commitment("Gym", gymDays))
        .keep(at: SaveInProgress.place(besideRecordAt: torn.record))
    try expectNothingWritten(at: torn)

    let empty = WeekPlaces()
    try expectNothingWritten(at: empty)
    #expect(!FileManager.default.fileExists(atPath: empty.directory.path))
}

@MainActor
@Test("a week screen says a week inside one month, across two months and across two years")
func aWeekScreenSaysAWeekInsideOneMonthAcrossTwoMonthsAndAcrossTwoYears() {
    #expect(WeekPlaces().week(asOf: date(2026, 9, 13)).week.inWords == "7–13 Sep 2026")
    #expect(WeekPlaces().week(asOf: date(2026, 9, 2)).week.inWords == "31 Aug – 6 Sep 2026")
    #expect(WeekPlaces().week(asOf: date(2026, 1, 4)).week.inWords == "29 Dec 2025 – 4 Jan 2026")
}

@MainActor
@Test("a part week's figure rounds what the week owes to the nearest whole number")
func aPartWeeksFigureRoundsWhatTheWeekOwesToTheNearestWholeNumber() throws {
    let sunday = date(2026, 3, 8)
    func figure(_ times: Int, keptFrom: CalendarDate, kept: [CalendarDate] = []) throws -> String? {
        let places = WeekPlaces()
        let gym = commitment("Gym", quota(times), keptFrom: keptFrom)
        try RosterStore(at: places.roster).add(gym)
        let record = try RecordStore(at: places.record)
        for day in kept {
            try record.add(try #require(Tick(gym, on: day)))
        }
        return try row("Gym", in: places.week(asOf: sunday)).quotaInWords
    }

    #expect(try figure(1, keptFrom: date(2026, 3, 3)) == "0/1")
    #expect(try figure(3, keptFrom: date(2026, 3, 7)) == "0/1")
    #expect(try figure(3, keptFrom: sunday) == "0/0")
    #expect(try figure(3, keptFrom: sunday, kept: [sunday]) == "1/0")
}

@MainActor
@Test("a week a gap cuts says its figure out of the days its quota holds, days to come included")
func aWeekAGapCutsSaysItsFigureOutOfTheDaysItsQuotaHoldsDaysToComeIncluded() throws {
    let places = WeekPlaces()
    let gym = commitment("Gym", quota(3), keptFrom: date(2026, 1, 1))
    let again = try #require(
        Commitment(era: gym, schedule: quota(3), keptFrom: date(2026, 3, 5), kind: .tick))
    let roster = try RosterStore(at: places.roster)
    try roster.add(gym)
    #expect(try roster.put(era: again, on: gym, keptUntil: date(2026, 3, 2), under: nil))
    let record = try RecordStore(at: places.record)
    try record.add(try #require(Tick(gym, on: date(2026, 3, 2))))
    try record.add(try #require(Tick(again, on: date(2026, 3, 5))))

    let screen = places.week(asOf: date(2026, 3, 5))

    #expect(try row("Gym", in: screen).quotaInWords == "2/2")
}

@MainActor
@Test("a week two weekly quotas share says its figure out of both their parts, rounded once")
func aWeekTwoWeeklyQuotasShareSaysItsFigureOutOfBothTheirPartsRoundedOnce() throws {
    let places = WeekPlaces()
    let gym = commitment("Gym", quota(3), keptFrom: date(2026, 2, 23))
    let newer = try #require(
        Commitment(era: gym, schedule: quota(5), keptFrom: date(2026, 3, 4), kind: .tick))
    let roster = try RosterStore(at: places.roster)
    try roster.add(gym)
    #expect(try roster.put(era: newer, on: gym, keptUntil: date(2026, 3, 3), under: nil))
    let record = try RecordStore(at: places.record)
    try record.add(try #require(Tick(gym, on: date(2026, 3, 2))))
    try record.add(try #require(Tick(newer, on: date(2026, 3, 5))))

    let screen = places.week(asOf: date(2026, 3, 8))

    #expect(try row("Gym", in: screen).quotaInWords == "2/4")
    screen.showPreviousWeek()
    #expect(try row("Gym", in: screen).quotaInWords == "0/3")
}

@MainActor
@Test("the week says which way a due day went from a day, one to come included, as the month calendar does")
func theWeekSaysWhichWayADueDayWentFromADayOneToComeIncluded() throws {
    let places = WeekPlaces()
    let gym = commitment("Gym", gymDays)
    let roster = try RosterStore(at: places.roster)
    try roster.add(gym)
    #expect(try roster.shift(gym, from: date(2026, 9, 7), to: date(2026, 9, 8)))
    #expect(
        try roster.shift(
            roster.roster.commitments[0], from: date(2026, 9, 12), to: date(2026, 9, 11)))
    _ = try RecordStore(at: places.record)
    let wednesday = date(2026, 9, 9)

    let screen = places.week(asOf: wednesday)
    let marks = try row("Gym", in: screen).marks

    #expect(marks.map(\.dueDayWent) == [.later, nil, nil, nil, nil, .earlier, nil])
    #expect(marks[0].outcome == .notDue)
    #expect(marks[5].outcome == nil)
    #expect(marks[5].inWords == "12 September 2026")
    try expectTheMonthCalendar(of: ["Gym"], in: screen, at: places, asOf: wednesday)
    let said = try calendar(
        of: "Gym", on: screen.week.days.compactMap(\.date), at: places, asOf: wednesday)
    #expect(marks.map(\.dueDayWent) == said.map { $0?.dueDayWent })

    let lensPlaces = WeekPlaces()
    let monday = commitment(
        "Contact lenses", .everyNDays(DayInterval(days: 14)!, from: date(2026, 9, 7)),
        keptFrom: date(2026, 9, 7))
    let lensRoster = try RosterStore(at: lensPlaces.roster)
    try lensRoster.add(monday)
    #expect(try lensRoster.shift(monday, from: date(2026, 9, 7), to: wednesday))
    _ = try RecordStore(at: lensPlaces.record)
    let friday = date(2026, 9, 11)
    let day = DayScreen(
        startingFrom: [], asOf: friday, keepingRecordAt: lensPlaces.record,
        keepingRosterAt: lensPlaces.roster, keepingOneOffsAt: lensPlaces.oneOffs)
    try day.tick(try #require(day.dayView.rows.first))

    let lensMarks = try row("Contact lenses", in: lensPlaces.week(asOf: friday)).marks

    #expect(lensMarks.map(\.dueDayWent) == [.later, nil, .later, nil, nil, nil, nil])
    #expect(lensMarks[4].outcome == .kept)
}

@MainActor
@Test("the week says which way a due day went from a day in a month that has no calendar yet")
func theWeekSaysWhichWayADueDayWentFromADayInAMonthWithNoCalendarYet() throws {
    let places = WeekPlaces()
    let gym = commitment("Gym", gymDays)
    let roster = try RosterStore(at: places.roster)
    try roster.add(gym)
    #expect(try roster.shift(gym, from: date(2026, 10, 3), to: date(2026, 10, 2)))
    _ = try RecordStore(at: places.record)
    let today = date(2026, 9, 30)

    let screen = places.week(asOf: today)

    #expect(screen.week.inWords == "28 Sep – 4 Oct 2026")
    #expect(
        try row("Gym", in: screen).marks.map(\.dueDayWent)
            == [nil, nil, nil, nil, nil, .earlier, nil])
    let october = try calendar(of: "Gym", on: [date(2026, 10, 3)], at: places, asOf: today)
    #expect(october == [nil])
}

@MainActor
@Test("the week says no due day went from a day after the one a commitment was kept until")
func theWeekSaysNoDueDayWentFromADayAfterTheOneACommitmentWasKeptUntil() throws {
    let places = WeekPlaces()
    let gym = commitment("Gym", gymDays)
    let roster = try RosterStore(at: places.roster)
    try roster.add(gym)
    #expect(try roster.shift(gym, from: date(2026, 9, 12), to: date(2026, 9, 11)))
    try roster.retire(roster.roster.commitments[0], keptUntil: date(2026, 9, 9))
    _ = try RecordStore(at: places.record)

    let marks = try row("Gym", in: places.week(asOf: date(2026, 9, 9))).marks

    #expect(marks[0].outcome == .missed)
    #expect(marks.map(\.dueDayWent) == Array(repeating: nil, count: 7))
}
