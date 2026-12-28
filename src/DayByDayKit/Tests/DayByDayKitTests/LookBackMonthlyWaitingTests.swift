import Foundation
import Testing

@testable import DayByDayKit

@MainActor
@Test("a day-of-month due day kept from its waiting row in the next month is counted there, and where it was due once unticked")
func aDayOfMonthDueDayKeptFromItsWaitingRowInTheNextMonthIsCountedThereAndWhereItWasDueOnceUnticked() throws {
    let places = KeepingPlaces()
    let finances = Commitment(
        name: "Finances", schedule: .dayOfMonth(DayOfMonth(day: 25)!),
        keptFrom: keepingDate(2026, 1, 1))!
    let day = keepingScreen(of: [finances], asOf: keepingDate(2027, 1, 5), at: places)
    #expect(day.dayView.rows.map(\.isWaiting) == [true])
    try day.tick(day.dayView.rows[0])

    func lines() throws -> [LookBack.Line] {
        let screen = CommitmentsScreen(
            asOf: keepingDate(2027, 1, 31), keepingRosterAt: places.roster,
            keepingRecordAt: places.record, keepingOneOffsAt: places.oneOffs)
        let kept = try #require(screen.kept.first)
        return try #require(screen.lookBack(at: kept)).lines
    }

    let kept = try lines()
    #expect(kept.contains(.month(inWords: "January 2027", fraction: "1/2")))
    #expect(kept.contains(.month(inWords: "December 2026", fraction: "0/0")))

    try day.tick(day.dayView.rows[0])

    let unticked = try lines()
    #expect(unticked.contains(.month(inWords: "January 2027", fraction: "0/1")))
    #expect(unticked.contains(.month(inWords: "December 2026", fraction: "0/1")))
}
