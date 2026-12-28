import Foundation
import Testing

@testable import DayByDayKit

private func date(_ year: Int, _ month: Int, _ day: Int) -> CalendarDate {
    CalendarDate(year: year, month: month, day: day)!
}

private let gymDays: Schedule = .weekdays([.monday, .wednesday, .saturday])
private let everyDay: Schedule = .weekdays([
    .monday, .tuesday, .wednesday, .thursday, .friday, .saturday, .sunday,
])

private func times(_ count: Int) -> Schedule {
    .weeklyQuota(WeeklyQuota(timesPerWeek: count)!)
}

private func commitment(
    _ name: String = "Gym", _ schedule: Schedule = gymDays,
    keptFrom: CalendarDate = date(2026, 1, 1), kind: Commitment.Kind = .tick
) -> Commitment {
    Commitment(name: name, schedule: schedule, keptFrom: keptFrom, kind: kind)!
}

/// A roster file and a record file under one fresh temporary directory.
private struct Places {
    let roster: URL
    let record: URL
    let oneOffs: URL

    init() {
        let directory = FileManager.default.temporaryDirectory
            .appendingPathComponent(UUID().uuidString, isDirectory: true)
        roster = directory.appendingPathComponent("roster.json")
        record = directory.appendingPathComponent("record.json")
        oneOffs = directory.appendingPathComponent("oneoffs.json")
    }

    /// A commitments screen opened at these places as of `today`.
    @MainActor
    func screen(asOf today: CalendarDate) -> CommitmentsScreen {
        CommitmentsScreen(
            asOf: today, keepingRosterAt: roster, keepingRecordAt: record,
            keepingOneOffsAt: oneOffs)
    }
}

/// The look-back at `held`, kept until `keptUntil` where it is stopped, as of `today`, over what
/// `record` keeps.
@MainActor
private func lookBack(
    at held: Commitment, keptUntil: CalendarDate? = nil, asOf today: CalendarDate,
    record: (RecordStore) throws -> Void = { _ in }
) throws -> LookBack {
    let places = Places()
    let roster = try RosterStore(at: places.roster)
    try roster.add(held)
    if let keptUntil {
        try roster.retire(held, keptUntil: keptUntil)
    }
    try record(try RecordStore(at: places.record))
    return try #require(places.screen(asOf: today).lookBack(at: held))
}

/// The look-back at the newest of a chain of two eras, the older kept until `until`.
@MainActor
private func lookBack(
    older: Commitment, until: CalendarDate, newer: Commitment, asOf today: CalendarDate,
    record: (RecordStore) throws -> Void = { _ in }
) throws -> LookBack {
    let places = Places()
    let roster = try RosterStore(at: places.roster)
    try roster.add(older)
    try roster.put(era: newer, on: older, keptUntil: until, under: nil)
    try record(try RecordStore(at: places.record))
    return try #require(places.screen(asOf: today).lookBack(at: newer))
}

private func names(_ lookBack: LookBack) -> [String] {
    lookBack.months.map(\.inWords)
}

@MainActor
@Test(
    "a look-back at a commitment of any kind says a month calendar for each month since the day it is kept from, newest first"
)
func aLookBackAtACommitmentOfAnyKindSaysAMonthCalendarForEachMonth() throws {
    let today = date(2026, 3, 15)
    let since = ["March 2026", "February 2026", "January 2026"]

    #expect(names(try lookBack(at: commitment(), asOf: today)) == since)
    #expect(names(try lookBack(at: commitment("Gym", times(3)), asOf: today)) == since)

    let total = Commitment.Kind.total(target: Commitment.Target(120)!)
    for kind in [Commitment.Kind.number(range: nil), total, .note] {
        let said = try lookBack(at: commitment("Gym", everyDay, kind: kind), asOf: today)
        #expect(names(said) == since)
        #expect(said.graph == nil)
        #expect(said.notes.isEmpty)
        #expect(said.lines.isEmpty)
    }
}

@MainActor
@Test("a stopped commitment's month calendars end with the month of the day it was kept until")
func aStoppedCommitmentsMonthCalendarsEndWithTheMonthOfTheDayItWasKeptUntil() throws {
    let stopped = try lookBack(
        at: commitment(), keptUntil: date(2026, 2, 28), asOf: date(2026, 3, 15))

    #expect(names(stopped) == ["February 2026", "January 2026"])
}

@MainActor
@Test("a look-back at a commitment kept from a day after today says no month calendar")
func aLookBackAtACommitmentKeptFromADayAfterTodaySaysNoMonthCalendar() throws {
    let today = date(2026, 3, 15)
    let april = date(2026, 4, 1)

    #expect(try lookBack(at: commitment(keptFrom: april), asOf: today).months.isEmpty)

    let weight = commitment("Weight", everyDay, keptFrom: april, kind: .number(range: nil))
    #expect(try lookBack(at: weight, asOf: today).months.isEmpty)
}
