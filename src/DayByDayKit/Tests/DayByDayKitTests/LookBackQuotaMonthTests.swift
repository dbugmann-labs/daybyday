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
