import Foundation
import Testing

@testable import DayByDayKit

private func date(_ year: Int, _ month: Int, _ day: Int) -> CalendarDate {
    CalendarDate(year: year, month: month, day: day)!
}

private func times(_ count: Int) -> Schedule {
    .weeklyQuota(WeeklyQuota(timesPerWeek: count)!)
}

private func commitment(_ name: String, _ schedule: Schedule, keptFrom: CalendarDate) -> Commitment {
    Commitment(name: name, schedule: schedule, keptFrom: keptFrom, kind: .tick)!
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
        oneOffs = directory.appendingPathComponent("one-offs.json")
    }

    /// A commitments screen opened at these places as of `today`.
    @MainActor
    func screen(asOf today: CalendarDate) -> CommitmentsScreen {
        CommitmentsScreen(
            asOf: today, keepingRosterAt: roster, keepingRecordAt: record,
            keepingOneOffsAt: oneOffs)
    }
}

/// The look-back at `held`, kept until `keptUntil` where it is stopped, as of `today`, over a
/// record holding a tick for it on each of `ticked`.
@MainActor
private func lookBack(
    at held: Commitment, keptUntil: CalendarDate? = nil, asOf today: CalendarDate,
    ticked: [CalendarDate] = []
) throws -> LookBack {
    let places = Places()
    let roster = try RosterStore(at: places.roster)
    try roster.add(held)
    if let keptUntil {
        try roster.retire(held, keptUntil: keptUntil)
    }
    let record = try RecordStore(at: places.record)
    for day in ticked {
        try record.add(try #require(Tick(held, on: day)))
    }
    return try #require(places.screen(asOf: today).lookBack(at: held))
}

/// The look-back at the newest of a chain of two eras, the older kept until `until`, over a
/// record holding a tick for the older on each of `olderTicked` and for the newer on each of
/// `newerTicked`, and a decline of the newer on each of `declined`.
@MainActor
private func lookBack(
    older: Commitment, until: CalendarDate, newer: Commitment, asOf today: CalendarDate,
    olderTicked: [CalendarDate] = [], newerTicked: [CalendarDate] = [],
    declined: [CalendarDate] = []
) throws -> LookBack {
    let places = Places()
    let roster = try RosterStore(at: places.roster)
    try roster.add(older)
    try roster.put(era: newer, on: older, keptUntil: until, under: nil)
    let record = try RecordStore(at: places.record)
    for day in olderTicked {
        try record.add(try #require(Tick(older, on: day)))
    }
    for day in newerTicked {
        try record.add(try #require(Tick(newer, on: day)))
    }
    for day in declined {
        try record.add(try #require(Decline(for: newer, on: day, reason: nil)))
    }
    return try #require(places.screen(asOf: today).lookBack(at: newer))
}

private func era(
    after older: Commitment, _ schedule: Schedule, keptFrom: CalendarDate
) throws -> Commitment {
    try #require(Commitment(era: older, schedule: schedule, keptFrom: keptFrom, kind: .tick))
}

@MainActor
@Test("a weekly quota's month says its kept days out of its quota in proportion to the month's days")
func aWeeklyQuotasMonthSaysItsKeptDaysOutOfItsQuotaInProportionToTheMonthsDays() throws {
    let yuno = commitment("Yuno", times(5), keptFrom: date(2026, 11, 1))

    let said = try lookBack(
        at: yuno, asOf: date(2026, 12, 31), ticked: (1...19).map { date(2026, 12, $0) })

    #expect(
        said.lines == [
            .month(inWords: "December 2026", fraction: "19/22"),
            .month(inWords: "November 2026", fraction: "0/21"),
        ])
}

@MainActor
@Test("a weekly quota's month in progress owes through today and no further")
func aWeeklyQuotasMonthInProgressOwesThroughTodayAndNoFurther() throws {
    let yuno = commitment("Yuno", times(5), keptFrom: date(2026, 11, 1))

    let tenth = try lookBack(at: yuno, asOf: date(2026, 12, 10))
    let first = try lookBack(at: yuno, asOf: date(2026, 12, 1))

    #expect(tenth.months.first { $0.inWords == "December 2026" }?.fraction == "0/7")
    #expect(first.months.first { $0.inWords == "December 2026" }?.fraction == "0/1")
}

@MainActor
@Test("a weekly quota's months owe nothing before the day it is kept from or after the day it was kept until")
func aWeeklyQuotasMonthsOweNothingBeforeTheDayKeptFromOrAfterTheDayKeptUntil() throws {
    let gym = commitment("Gym", times(3), keptFrom: date(2026, 2, 23))

    let said = try lookBack(
        at: gym, keptUntil: date(2026, 3, 3), asOf: date(2026, 3, 15),
        ticked: [date(2026, 3, 2), date(2026, 3, 4)])

    #expect(
        said.lines == [
            .month(inWords: "March 2026", fraction: "1/1"),
            .month(inWords: "February 2026", fraction: "0/3"),
        ])
}

@MainActor
@Test("a month kept past its quota says the days kept, uncapped")
func aMonthKeptPastItsQuotaSaysTheDaysKeptUncapped() throws {
    let gym = commitment("Gym", times(3), keptFrom: date(2026, 2, 23))

    let said = try lookBack(
        at: gym, asOf: date(2026, 3, 15), ticked: (1...15).map { date(2026, 3, $0) })

    #expect(said.months.first { $0.inWords == "March 2026" }?.fraction == "15/6")
}

@MainActor
@Test("a month a weekly quota owes nothing in is still said, and a day kept in it counts")
func aMonthAWeeklyQuotaOwesNothingInIsStillSaidAndADayKeptInItCounts() throws {
    let gym = commitment("Gym", times(3), keptFrom: date(2026, 2, 28))

    let said = try lookBack(at: gym, asOf: date(2026, 2, 28), ticked: [date(2026, 2, 28)])

    #expect(said.lines == [.month(inWords: "February 2026", fraction: "1/0")])
    #expect(said.whole == "1/0")
}

@MainActor
@Test("a month two weekly quotas share owes both their parts, summed and rounded once")
func aMonthTwoWeeklyQuotasShareOwesBothTheirPartsSummedAndRoundedOnce() throws {
    let older = commitment("Gym", times(3), keptFrom: date(2026, 2, 23))
    let newer = try era(after: older, times(5), keptFrom: date(2026, 3, 4))

    let said = try lookBack(
        older: older, until: date(2026, 3, 3), newer: newer, asOf: date(2026, 3, 5),
        olderTicked: [date(2026, 3, 2)], newerTicked: [date(2026, 3, 5)])

    #expect(
        said.lines == [
            .month(inWords: "March 2026", fraction: "2/3"),
            .month(inWords: "February 2026", fraction: "0/3"),
        ])
}

@MainActor
@Test("a month a weekly quota and a weekday set share says one count of both")
func aMonthAWeeklyQuotaAndAWeekdaySetShareSaysOneCountOfBoth() throws {
    let older = commitment("Gym", times(3), keptFrom: date(2026, 2, 23))
    let newer = try era(
        after: older, .weekdays([.monday, .wednesday, .saturday]), keptFrom: date(2026, 3, 4))

    let said = try lookBack(
        older: older, until: date(2026, 3, 3), newer: newer, asOf: date(2026, 3, 15),
        olderTicked: [date(2026, 2, 23), date(2026, 2, 25), date(2026, 2, 27), date(2026, 3, 2)],
        newerTicked: [date(2026, 3, 4), date(2026, 3, 7), date(2026, 3, 9)])

    #expect(
        said.lines == [
            .month(inWords: "March 2026", fraction: "4/6"),
            .month(inWords: "February 2026", fraction: "3/3"),
        ])
    let march = try #require(said.months.first { $0.inWords == "March 2026" })
    let days = march.rows.joined().compactMap { $0 }
    #expect(days.filter { $0.outcome == .kept }.map(\.number) == [2, 4, 7, 9])
    #expect(days.filter { $0.outcome == .missed }.map(\.number) == [11, 14])
    for number in [1, 3] {
        #expect(days.first { $0.number == number }?.outcome == .notDue)
    }
}

@MainActor
@Test("a weekly quota's month owes nothing for the days days away cover")
func aWeeklyQuotasMonthOwesNothingForTheDaysDaysAwayCover() throws {
    let places = Places()
    let yuno = commitment("Yuno", times(5), keptFrom: date(2026, 1, 1))
    try RosterStore(at: places.roster).add(yuno)
    let record = try RecordStore(at: places.record)
    try record.add(try #require(Tick(yuno, on: date(2026, 10, 12))))
    try record.add(try #require(Tick(yuno, on: date(2026, 10, 13))))
    let refusal = places.screen(asOf: date(2026, 10, 12)).sayDaysAway(
        named: "", from: date(2026, 10, 16), through: date(2026, 10, 18), over: [yuno])

    let said = try #require(places.screen(asOf: date(2026, 10, 31)).lookBack(at: yuno))

    #expect(refusal == nil)
    #expect(said.months.first { $0.inWords == "October 2026" }?.fraction == "2/20")
}

@MainActor
@Test("a weekly quota's whole is owed for all its days at once, and can differ from the sum of its months")
func aWeeklyQuotasWholeIsOwedForAllItsDaysAtOnceAndCanDifferFromTheSumOfItsMonths() throws {
    let gym = commitment("Gym", times(3), keptFrom: date(2026, 1, 1))

    let said = try lookBack(
        at: gym, asOf: date(2026, 3, 31), ticked: [date(2026, 1, 5), date(2026, 2, 3)])

    #expect(
        said.lines == [
            .month(inWords: "March 2026", fraction: "0/13"),
            .month(inWords: "February 2026", fraction: "1/12"),
            .month(inWords: "January 2026", fraction: "1/13"),
        ])
    #expect(said.whole == "2/39")
}

@MainActor
@Test("a whole takes in a weekly quota's days and a weekday set's alike")
func aWholeTakesInAWeeklyQuotasDaysAndAWeekdaySetsAlike() throws {
    let older = commitment("Gym", times(5), keptFrom: date(2026, 1, 7))
    let newer = try era(
        after: older, .weekdays([.monday, .wednesday, .saturday]), keptFrom: date(2026, 2, 13))

    let said = try lookBack(
        older: older, until: date(2026, 2, 12), newer: newer, asOf: date(2026, 3, 31),
        olderTicked: [date(2026, 1, 8), date(2026, 2, 12)],
        newerTicked: [date(2026, 2, 14), date(2026, 3, 2)])

    #expect(
        said.lines == [
            .month(inWords: "March 2026", fraction: "1/13"),
            .month(inWords: "February 2026", fraction: "2/16"),
            .month(inWords: "January 2026", fraction: "1/18"),
        ])
    #expect(said.whole == "4/46")
}

@MainActor
@Test("a weekly quota's look-back says a month in a gap as nothing out of nothing")
func aWeeklyQuotasLookBackSaysAMonthInAGapAsNothingOutOfNothing() throws {
    let older = commitment("Gym", times(3), keptFrom: date(2026, 1, 1))
    let quota = try era(after: older, times(3), keptFrom: date(2026, 3, 16))
    let weekdays = try era(
        after: older, .weekdays([.monday, .wednesday, .saturday]), keptFrom: date(2026, 3, 16))

    let said = try lookBack(
        older: older, until: date(2026, 1, 31), newer: quota, asOf: date(2026, 3, 22),
        olderTicked: [date(2026, 1, 7)], newerTicked: [date(2026, 3, 17)])
    let unkept = try lookBack(
        older: older, until: date(2026, 1, 31), newer: weekdays, asOf: date(2026, 3, 22))

    #expect(
        said.lines == [
            .month(inWords: "March 2026", fraction: "1/3"),
            .month(inWords: "February 2026", fraction: "0/0"),
            .month(inWords: "January 2026", fraction: "1/13"),
        ])
    #expect(
        unkept.lines == [
            .month(inWords: "March 2026", fraction: "0/3"),
            .month(inWords: "February 2026", fraction: "0/0"),
            .month(inWords: "January 2026", fraction: "0/13"),
        ])
}

@MainActor
@Test("a month a weekly quota and a weekday set share says its declined days beside its one count")
func aMonthAWeeklyQuotaAndAWeekdaySetShareSaysItsDeclinedDaysBesideItsOneCount() throws {
    let older = commitment("Gym", times(3), keptFrom: date(2026, 2, 23))
    let newer = try era(
        after: older, .weekdays([.monday, .wednesday, .saturday]), keptFrom: date(2026, 3, 4))

    let said = try lookBack(
        older: older, until: date(2026, 3, 3), newer: newer, asOf: date(2026, 3, 15),
        olderTicked: [date(2026, 2, 23), date(2026, 2, 25), date(2026, 2, 27), date(2026, 3, 2)],
        newerTicked: [date(2026, 3, 7), date(2026, 3, 9)], declined: [date(2026, 3, 4)])

    #expect(
        said.lines == [
            .month(inWords: "March 2026", fraction: "3/6", declinedInWords: "1 declined"),
            .month(inWords: "February 2026", fraction: "3/3"),
        ])
    #expect(said.declinedInWords == "1")
}

@MainActor
@Test("a whole two weekly quotas share owes for both their days, summed and rounded once")
func aWholeTwoWeeklyQuotasShareOwesForBothTheirDaysSummedAndRoundedOnce() throws {
    let older = commitment("Gym", times(3), keptFrom: date(2026, 1, 1))
    let newer = try era(after: older, times(5), keptFrom: date(2026, 3, 6))

    let said = try lookBack(
        older: older, until: date(2026, 3, 5), newer: newer, asOf: date(2026, 3, 18),
        olderTicked: [date(2026, 3, 5)], newerTicked: [date(2026, 3, 6)])

    #expect(
        said.lines == [
            .month(inWords: "March 2026", fraction: "2/11"),
            .month(inWords: "February 2026", fraction: "0/12"),
            .month(inWords: "January 2026", fraction: "0/13"),
        ])
    #expect(said.whole == "2/37")
}
