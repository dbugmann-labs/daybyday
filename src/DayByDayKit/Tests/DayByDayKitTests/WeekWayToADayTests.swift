import Foundation
import Testing

@testable import DayByDayKit

private func date(_ year: Int, _ month: Int, _ day: Int) -> CalendarDate {
    CalendarDate(year: year, month: month, day: day)!
}

private let everyDay: Schedule = .weekdays([
    .monday, .tuesday, .wednesday, .thursday, .friday, .saturday, .sunday,
])

private func commitment(_ name: String, keptFrom: CalendarDate) -> Commitment {
    Commitment(name: name, schedule: everyDay, keptFrom: keptFrom, kind: .tick)!
}

@MainActor
private func day(asOf today: CalendarDate, at places: WeekPlaces) -> DayScreen {
    DayScreen(
        startingFrom: [], asOf: today, keepingRecordAt: places.record,
        keepingRosterAt: places.roster, keepingOneOffsAt: places.oneOffs)
}

/// Shows `screen` the day `week` holds at `position` among its seven, and returns to it.
@MainActor
private func show(_ position: Int, of week: WeekScreen, on screen: DayScreen) throws {
    screen.showDay(try #require(week.week.days[position].date))
    screen.returnedTo()
}

@MainActor
@Test("the day under a commitment's mark is the day the day screen then stands on, drawn from what its places then hold")
func theDayUnderACommitmentsMarkIsTheDayTheDayScreenThenStandsOnDrawnFromWhatItsPlacesThenHold()
    throws
{
    let places = WeekPlaces()
    let gym = commitment("Gym", keptFrom: date(2026, 8, 1))
    let run = commitment("Run", keptFrom: date(2026, 8, 1))
    let roster = try RosterStore(at: places.roster)
    try roster.add(gym)
    try roster.add(run)
    let sunday = date(2026, 9, 13)
    let screen = day(asOf: sunday, at: places)
    screen.showDay(date(2026, 9, 3))
    try screen.tick(try #require(screen.dayView.rows.first { $0.name == "Gym" }))
    screen.showToday()
    let week = places.week(asOf: sunday)
    week.showPreviousWeek()
    #expect(try RosterStore(at: places.roster).delete(run))

    let gymRow = try #require(week.week.groups.flatMap(\.rows).first { $0.name == "Gym" })
    let kept = gymRow.marks.indices.filter { gymRow.marks[$0].outcome == .kept }
    #expect(kept.count == 1)
    let mark = try #require(kept.first)
    try show(mark, of: week, on: screen)

    #expect(screen.dayPickerReach.opensOn == date(2026, 9, 3))
    #expect(screen.dayView.rows.map(\.name) == ["Gym"])
    #expect(screen.dayView.rows.map(\.isKept) == [true])

    try show(mark + 1, of: week, on: screen)
    try screen.tick(try #require(screen.dayView.rows.first))
    week.returnedTo()

    let record = try RecordStore(at: places.record)
    let held = try #require(try RosterStore(at: places.roster).roster.commitments.first)
    #expect(record.history.isKept(held, on: date(2026, 9, 4)))
    #expect(week.week.inWords == "31 Aug – 6 Sep 2026")
    let after = try #require(week.week.groups.flatMap(\.rows).first { $0.name == "Gym" })
    #expect(after.marks[3].outcome == .kept)
    #expect(after.marks[4].outcome == .kept)
    #expect(after.marks[5].outcome == .missed)
}

@MainActor
@Test("each of the seven days of a week is a way to that day, one before anything was kept and one to come among them")
func eachOfTheSevenDaysOfAWeekIsAWayToThatDayOneBeforeAnythingWasKeptAndOneToComeAmongThem()
    throws
{
    let places = WeekPlaces()
    let gym = commitment("Gym", keptFrom: date(2026, 9, 8))
    try RosterStore(at: places.roster).add(gym)
    let wednesday = date(2026, 9, 9)
    let screen = day(asOf: wednesday, at: places)
    let week = places.week(asOf: wednesday)
    let seven = (7...13).map { date(2026, 9, $0) }

    for (position, expected) in seven.enumerated() {
        try show(position, of: week, on: screen)
        #expect(screen.dayPickerReach.opensOn == expected)
        #expect(screen.weekStrip.filter(\.isShown).map(\.date) == [expected])
        #expect(screen.dayView.rows.map(\.name) == (position == 0 ? [] : ["Gym"]))
    }

    let unreadable = WeekPlaces()
    try FileManager.default.createDirectory(
        at: unreadable.directory, withIntermediateDirectories: true)
    try Data("not a roster".utf8).write(to: unreadable.roster)
    let blind = day(asOf: wednesday, at: unreadable)
    let blindWeek = unreadable.week(asOf: wednesday)
    for (position, expected) in seven.enumerated() {
        try show(position, of: blindWeek, on: blind)
        #expect(blind.dayPickerReach.opensOn == expected)
        #expect(blind.dayView.rows.isEmpty)
    }

    let firstPlaces = WeekPlaces()
    let newYear = date(1583, 1, 1)
    let firstDay = day(asOf: newYear, at: firstPlaces)
    let firstWeek = firstPlaces.week(asOf: newYear)
    #expect(firstWeek.week.days.prefix(5).map(\.date) == [nil, nil, nil, nil, nil])
    // Stood elsewhere first, so that the first day of all is one the screen has to move to.
    firstDay.showDay(date(1583, 1, 2))
    for (position, expected) in [(5, newYear), (6, date(1583, 1, 2))] {
        try show(position, of: firstWeek, on: firstDay)
        #expect(firstDay.dayPickerReach.opensOn == expected)
    }
}
