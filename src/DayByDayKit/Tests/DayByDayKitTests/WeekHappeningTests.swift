import Foundation
import Testing

@testable import DayByDayKit

private func date(_ year: Int, _ month: Int, _ day: Int) -> CalendarDate {
    CalendarDate(year: year, month: month, day: day)!
}

private let everyDay: Schedule = .weekdays([
    .monday, .tuesday, .wednesday, .thursday, .friday, .saturday, .sunday,
])

private func commitment(
    _ name: String, keptFrom: CalendarDate = date(2026, 8, 1)
) -> Commitment {
    Commitment(name: name, schedule: everyDay, keptFrom: keptFrom, kind: .tick)!
}

/// The happening place a week screen given none of its own reads: beside the record place.
private func happeningPlace(at places: WeekPlaces) -> URL {
    places.directory.appendingPathComponent("happenings.json")
}

@discardableResult
private func makeHappenings(_ names: [String], at places: WeekPlaces) throws -> [Happening] {
    let store = try HappeningStore(at: happeningPlace(at: places))
    return try names.map { name in
        let happening = try #require(Happening(name: name))
        try store.add(happening)
        return happening
    }
}

/// An occurrence of `happening` noted on `day`.
private func note(
    _ happening: Happening, on day: CalendarDate, time: TimeOfDay? = nil,
    at places: WeekPlaces
) throws {
    let store = try HappeningStore(at: happeningPlace(at: places))
    #expect(try store.note(Occurrence(of: happening, on: day, at: time, saying: nil)))
}

@MainActor
private func lineNames(_ screen: WeekScreen) -> [String] {
    screen.week.happenings?.lines.map(\.name) ?? []
}

@MainActor
@Test("a happening has a line only in a week it came in, under the name it now has")
func aHappeningHasALineOnlyInAWeekItCameInUnderTheNameItNowHas() throws {
    let places = WeekPlaces()
    let made = try makeHappenings(
        ["Kopfweh", "Augenmigräne", "Schlecht geschlafen", "Fieber", "Krank"], at: places)
    try note(made[0], on: date(2026, 9, 2), at: places)
    try note(made[0], on: date(2026, 9, 7), at: places)
    try note(made[1], on: date(2026, 9, 6), at: places)
    try note(made[2], on: date(2026, 9, 14), at: places)
    try note(made[4], on: date(2026, 9, 9), at: places)
    let store = try HappeningStore(at: happeningPlace(at: places))
    #expect(try store.rename(made[0], to: "Migräne"))
    #expect(try store.delete(made[4]))

    let screen = places.week(asOf: date(2026, 9, 13))

    #expect(lineNames(screen) == ["Migräne"])
    screen.showPreviousWeek()
    #expect(screen.week.inWords == "31 Aug – 6 Sep 2026")
    #expect(lineNames(screen) == ["Migräne", "Augenmigräne"])
}

@MainActor
@Test(
    "the happening lines stand under one heading in the order the happenings were made, a stopped one among them"
)
func theHappeningLinesStandUnderOneHeadingInTheOrderTheHappeningsWereMadeAStoppedOneAmongThem()
    throws
{
    let places = WeekPlaces()
    let bare = WeekPlaces()
    let gym = commitment("Gym")
    let sweep = commitment("Sweep")
    for place in [places, bare] {
        let roster = try RosterStore(at: place.roster)
        try roster.add(gym, under: "Sport")
        try roster.add(sweep)
    }
    let made = try makeHappenings(["Kopfweh", "Augenmigräne", "Schlecht geschlafen"], at: places)
    try note(made[1], on: date(2026, 9, 11), at: places)
    try note(made[2], on: date(2026, 9, 7), at: places)
    try note(made[0], on: date(2026, 9, 9), at: places)
    try HappeningStore(at: happeningPlace(at: places)).stop(made[0])
    let sunday = date(2026, 9, 13)

    let screen = places.week(asOf: sunday)

    let group = try #require(screen.week.happenings)
    #expect(group.heading == "Happenings")
    #expect(group.lines.map(\.name) == ["Kopfweh", "Augenmigräne", "Schlecht geschlafen"])
    #expect(screen.week.groups.map(\.category) == ["Sport", nil])
    #expect(screen.week.groups.map { $0.rows.map(\.name) } == [["Gym"], ["Sweep"]])
    #expect(screen.week.groups == bare.week(asOf: sunday).week.groups)
}

@MainActor
@Test(
    "a week nothing happened in holds no happenings, and a week with no row holds its happening lines alone"
)
func aWeekNothingHappenedInHoldsNoHappeningsAndAWeekWithNoRowHoldsItsHappeningLinesAlone() throws {
    let places = WeekPlaces()
    let gym = commitment("Gym", keptFrom: date(2026, 9, 1))
    try RosterStore(at: places.roster).add(gym)
    let commitments = CommitmentsScreen(
        asOf: date(2026, 9, 7), keepingRosterAt: places.roster, keepingRecordAt: places.record,
        keepingOneOffsAt: places.oneOffs)
    #expect(
        commitments.sayDaysAway(
            named: "", from: date(2026, 9, 7), through: date(2026, 9, 13), over: [gym]) == nil)
    let kopfweh = try makeHappenings(["Kopfweh"], at: places)[0]
    try note(kopfweh, on: date(2026, 9, 8), at: places)

    let screen = places.week(asOf: date(2026, 9, 13))

    #expect(screen.week.groups.isEmpty)
    #expect(lineNames(screen) == ["Kopfweh"])
    screen.showPreviousWeek()
    #expect(screen.week.inWords == "31 Aug – 6 Sep 2026")
    #expect(screen.week.groups.flatMap(\.rows).map(\.name) == ["Gym"])
    #expect(screen.week.happenings == nil)
}

@MainActor
private func line(_ name: String, in screen: WeekScreen) throws -> WeekScreen.HappeningLine {
    try #require(screen.week.happenings?.lines.first { $0.name == name })
}

@MainActor
@Test(
    "a happening line says how many times the happening came on each day, one to come included, and in the week"
)
func aHappeningLineSaysHowManyTimesTheHappeningCameOnEachDayOneToComeIncludedAndInTheWeek() throws {
    let places = WeekPlaces()
    let made = try makeHappenings(["Kopfweh", "Augenmigräne"], at: places)
    for day in [6, 7, 9, 9, 11, 14] {
        try note(made[0], on: date(2026, 9, day), at: places)
    }
    try note(made[1], on: date(2026, 9, 8), at: places)

    let screen = places.week(asOf: date(2026, 9, 9))

    let kopfweh = try line("Kopfweh", in: screen)
    #expect(kopfweh.marks.map(\.times) == [1, 0, 2, 0, 1, 0, 0])
    #expect(kopfweh.timesInWords == "4x")
    #expect(kopfweh.timesReadAloud == "4 times")
    let migraene = try line("Augenmigräne", in: screen)
    #expect(migraene.marks.map(\.times) == [0, 1, 0, 0, 0, 0, 0])
    #expect(migraene.timesInWords == "1x")
    #expect(migraene.timesReadAloud == "1 time")
}

@MainActor
@Test("a happening line says a day in the words the happening's month calendar says it in")
func aHappeningLineSaysADayInTheWordsTheHappeningsMonthCalendarSaysItIn() throws {
    let places = WeekPlaces()
    let kopfweh = try makeHappenings(["Kopfweh"], at: places)[0]
    for day in [7, 9, 9] {
        try note(kopfweh, on: date(2026, 9, day), at: places)
    }
    let wednesday = date(2026, 9, 9)

    let screen = places.week(asOf: wednesday)

    let marks = try line("Kopfweh", in: screen).marks
    #expect(
        marks.prefix(4).map(\.inWords) == [
            "7 September 2026, 1 time", "8 September 2026", "9 September 2026, today, 2 times",
            "10 September 2026",
        ])
    let commitments = CommitmentsScreen(
        asOf: wednesday, keepingRosterAt: places.roster, keepingRecordAt: places.record,
        keepingOneOffsAt: places.oneOffs, keepingHappeningsAt: happeningPlace(at: places))
    let lookBack = try #require(commitments.lookBack(at: kopfweh))
    let september = try #require(lookBack.months.first { $0.inWords == "September 2026" })
    let calendar = september.rows.flatMap { $0 }.compactMap { $0 }
        .filter { (7...13).contains($0.number) }
    #expect(calendar.count == 7)
    #expect(marks.map(\.times) == calendar.map(\.occurrences.count))
    #expect(marks.map(\.inWords) == calendar.map(\.inWords))

    let later = WeekPlaces()
    let fieber = try makeHappenings(["Fieber"], at: later)[0]
    try note(fieber, on: date(2026, 10, 1), at: later)
    let sunday = date(2026, 10, 4)
    let october = later.week(asOf: sunday)
    #expect(try line("Fieber", in: october).marks[2].inWords == "30 September 2026")
    let months = try #require(
        CommitmentsScreen(
            asOf: sunday, keepingRosterAt: later.roster, keepingRecordAt: later.record,
            keepingOneOffsAt: later.oneOffs, keepingHappeningsAt: happeningPlace(at: later)
        ).lookBack(at: fieber)
    ).months
    #expect(months.filter { !$0.rows.isEmpty }.map(\.inWords) == ["October 2026"])

    let first = WeekPlaces()
    let husten = try makeHappenings(["Husten"], at: first)[0]
    let newYear = date(1583, 1, 1)
    try note(husten, on: newYear, at: first)
    let firstMarks = try line("Husten", in: first.week(asOf: newYear)).marks
    #expect(firstMarks.map(\.times) == [0, 0, 0, 0, 0, 1, 0])
    #expect(
        firstMarks.map(\.inWords) == [
            nil, nil, nil, nil, nil, "1 January 1583, today, 1 time", "2 January 1583",
        ])
}

@MainActor
@Test(
    "the day under a happening's mark is the day the day screen then stands on, with that happening's row"
)
func theDayUnderAHappeningsMarkIsTheDayTheDayScreenThenStandsOnWithThatHappeningsRow() throws {
    let places = WeekPlaces()
    let kopfweh = try makeHappenings(["Kopfweh"], at: places)[0]
    try note(kopfweh, on: date(2026, 9, 3), time: TimeOfDay(hour: 18, minute: 40), at: places)
    try note(kopfweh, on: date(2026, 9, 3), time: TimeOfDay(hour: 7, minute: 15), at: places)
    try note(kopfweh, on: date(2026, 9, 4), time: TimeOfDay(hour: 9, minute: 0), at: places)
    let sunday = date(2026, 9, 13)
    let screen = DayScreen(
        startingFrom: [], asOf: sunday, keepingRecordAt: places.record,
        keepingRosterAt: places.roster, keepingOneOffsAt: places.oneOffs,
        keepingHappeningsAt: happeningPlace(at: places))
    let week = places.week(asOf: sunday)
    week.showPreviousWeek()

    let marks = try line("Kopfweh", in: week).marks
    let two = marks.indices.filter { marks[$0].times == 2 }
    #expect(two.count == 1)
    let position = try #require(two.first)
    screen.showDay(try #require(week.week.days[position].date))
    screen.returnedTo()

    #expect(screen.dayPickerReach.opensOn == date(2026, 9, 3))
    #expect(screen.dayView.happeningRows.map(\.name) == ["Kopfweh"])
    #expect(screen.dayView.happeningRows.map(\.timesInWords) == ["07:15, 18:40"])
}

@MainActor
@Test(
    "a week screen pages back to the week of its earliest occurrence, where no commitment is kept from so early a day"
)
func aWeekScreenPagesBackToTheWeekOfItsEarliestOccurrenceWhereNoCommitmentIsKeptFromSoEarlyADay()
    throws
{
    let places = WeekPlaces()
    try RosterStore(at: places.roster).add(commitment("Gym", keptFrom: date(2026, 9, 1)))
    let made = try makeHappenings(["Augenmigräne", "Kopfweh"], at: places)
    try note(made[0], on: date(2026, 9, 12), at: places)
    try note(made[1], on: date(2026, 8, 20), at: places)
    try HappeningStore(at: happeningPlace(at: places)).stop(made[1])
    let screen = places.week(asOf: date(2026, 9, 13))

    screen.showPreviousWeek()
    #expect(screen.week.inWords == "31 Aug – 6 Sep 2026")
    #expect(screen.week.groups.flatMap(\.rows).map(\.name) == ["Gym"])
    #expect(screen.week.happenings == nil)
    screen.showPreviousWeek()
    #expect(screen.week.inWords == "24–30 Aug 2026")
    #expect(screen.week.groups.isEmpty)
    #expect(screen.week.happenings == nil)
    screen.showPreviousWeek()
    #expect(screen.week.inWords == "17–23 Aug 2026")
    #expect(screen.week.groups.isEmpty)
    #expect(lineNames(screen) == ["Kopfweh"])
    #expect(screen.nextWeek != nil)
    #expect(screen.previousWeek == nil)

    let alone = WeekPlaces()
    let kopfweh = try makeHappenings(["Kopfweh"], at: alone)[0]
    try note(kopfweh, on: date(2026, 9, 7), at: alone)
    try note(kopfweh, on: date(2026, 9, 14), at: alone)
    let inside = alone.week(asOf: date(2026, 9, 13))
    #expect(inside.previousWeek == nil)
    #expect(inside.nextWeek == nil)
}

@MainActor
@Test("the week on either side is answered with its happening lines, before it is paged there")
func theWeekOnEitherSideIsAnsweredWithItsHappeningLinesBeforeItIsPagedThere() throws {
    let places = WeekPlaces()
    let kopfweh = try makeHappenings(["Kopfweh"], at: places)[0]
    for day in [date(2026, 8, 25), date(2026, 8, 25), date(2026, 9, 8)] {
        try note(kopfweh, on: day, at: places)
    }
    let screen = places.week(asOf: date(2026, 9, 13))
    screen.showPreviousWeek()

    let before = try #require(screen.previousWeek)
    let beforeLines = try #require(before.happenings?.lines)
    #expect(beforeLines.map(\.name) == ["Kopfweh"])
    #expect(before.days[1].date == date(2026, 8, 25))
    #expect(beforeLines.first?.marks.map(\.times) == [0, 2, 0, 0, 0, 0, 0])
    #expect(beforeLines.first?.timesInWords == "2x")
    let after = try #require(screen.nextWeek)
    let afterLines = try #require(after.happenings?.lines)
    #expect(after.days[1].date == date(2026, 9, 8))
    #expect(afterLines.first?.marks.map(\.times) == [0, 1, 0, 0, 0, 0, 0])
    #expect(afterLines.first?.timesInWords == "1x")
    #expect(screen.week.happenings == nil)

    screen.showPreviousWeek()

    #expect(screen.week == before)
}

@MainActor
@Test(
    "a week screen returned to says what has happened since, and keeps its week once nothing is left in it"
)
func aWeekScreenReturnedToSaysWhatHasHappenedSinceAndKeepsItsWeekOnceNothingIsLeftInIt() throws {
    let places = WeekPlaces()
    let kopfweh = try makeHappenings(["Kopfweh"], at: places)[0]
    try note(kopfweh, on: date(2026, 9, 1), at: places)
    let sunday = date(2026, 9, 13)
    let screen = places.week(asOf: sunday)
    screen.showPreviousWeek()
    let day = DayScreen(
        startingFrom: [], asOf: sunday, keepingRecordAt: places.record,
        keepingRosterAt: places.roster, keepingOneOffsAt: places.oneOffs,
        keepingHappeningsAt: happeningPlace(at: places))
    day.showDay(date(2026, 9, 3))
    let now = try #require(Moment(on: sunday, hour: 18, minute: 0))
    #expect(day.note(kopfweh, at: nil, saying: "", asOf: now) == nil)
    let store = try HappeningStore(at: happeningPlace(at: places))
    #expect(try store.rename(kopfweh, to: "Migräne"))

    screen.showNextWeek()
    screen.showPreviousWeek()

    #expect(lineNames(screen) == ["Kopfweh"])
    #expect(try line("Kopfweh", in: screen).timesInWords == "1x")

    screen.returnedTo()

    #expect(screen.week.inWords == "31 Aug – 6 Sep 2026")
    #expect(lineNames(screen) == ["Migräne"])
    let migraene = try line("Migräne", in: screen)
    #expect(migraene.marks.map(\.times) == [0, 1, 0, 1, 0, 0, 0])
    #expect(migraene.timesInWords == "2x")

    let held = try HappeningStore(at: happeningPlace(at: places))
    for occurrence in held.happenings.occurrences {
        #expect(try held.takeBack(occurrence))
    }
    screen.returnedTo()

    #expect(screen.week.inWords == "31 Aug – 6 Sep 2026")
    #expect(screen.week.happenings == nil)
    #expect(screen.previousWeek == nil)
    #expect(screen.nextWeek != nil)
}

@MainActor
@Test("a week screen that cannot read its happenings says so, and shows its rows alone")
func aWeekScreenThatCannotReadItsHappeningsSaysSoAndShowsItsRowsAlone() throws {
    let sunday = date(2026, 9, 13)
    let cases: [(Data, RosterState, Bool)] = [
        (Data("not a happening store".utf8), .notKept, true),
        (Data(#"{"version":999}"#.utf8), .writtenByALaterVersion, false),
    ]

    for (bytes, said, restorable) in cases {
        let places = WeekPlaces()
        try RosterStore(at: places.roster).add(commitment("Gym", keptFrom: date(2026, 9, 1)))
        try bytes.write(to: happeningPlace(at: places))

        let screen = places.week(asOf: sunday)

        #expect(screen.happeningState == said)
        #expect(screen.recordState == .kept)
        #expect(screen.rosterState == .kept)
        #expect(screen.week.groups.flatMap(\.rows).map(\.name) == ["Gym"])
        #expect(screen.week.happenings == nil)
        #expect(screen.previousWeek != nil)
        #expect(screen.saysACopyCanBeRestored == restorable)
        let day = DayScreen(
            startingFrom: [], asOf: sunday, keepingRecordAt: places.record,
            keepingRosterAt: places.roster, keepingOneOffsAt: places.oneOffs,
            keepingHappeningsAt: happeningPlace(at: places))
        #expect(day.happeningState == said)
        #expect(try Data(contentsOf: happeningPlace(at: places)) == bytes)

        try FileManager.default.removeItem(at: happeningPlace(at: places))
        let kopfweh = try makeHappenings(["Kopfweh"], at: places)[0]
        try note(kopfweh, on: date(2026, 9, 9), at: places)
        screen.returnedTo()

        #expect(screen.happeningState == .kept)
        #expect(lineNames(screen) == ["Kopfweh"])
    }
}

@MainActor
@Test(
    "a week screen that cannot read its record or its roster still shows its happening lines and pages back to them"
)
func aWeekScreenThatCannotReadItsRecordOrItsRosterStillShowsItsHappeningLinesAndPagesBackToThem()
    throws
{
    let garbage = Data("not a record".utf8)
    let breakings: [(WeekPlaces) throws -> Void] = [
        { try garbage.write(to: $0.record) },
        { try garbage.write(to: $0.roster) },
        { try garbage.write(to: RestoreInProgress.place(besideRecordAt: $0.record)) },
    ]

    for (index, breaking) in breakings.enumerated() {
        let places = WeekPlaces()
        try RosterStore(at: places.roster).add(commitment("Gym"))
        let kopfweh = try makeHappenings(["Kopfweh"], at: places)[0]
        try note(kopfweh, on: date(2026, 9, 1), at: places)
        try note(kopfweh, on: date(2026, 9, 8), at: places)
        try breaking(places)

        let screen = places.week(asOf: date(2026, 9, 13))

        if index == 0 {
            #expect(screen.recordState == .unreadable)
        }
        #expect(screen.happeningState == .kept)
        #expect(screen.week.groups.isEmpty)
        #expect(lineNames(screen) == ["Kopfweh"])
        #expect(try line("Kopfweh", in: screen).timesInWords == "1x")
        screen.showPreviousWeek()
        #expect(screen.week.inWords == "31 Aug – 6 Sep 2026")
        #expect(screen.week.groups.isEmpty)
        #expect(lineNames(screen) == ["Kopfweh"])
        #expect(try line("Kopfweh", in: screen).timesInWords == "1x")
        #expect(screen.previousWeek == nil)
    }
}
