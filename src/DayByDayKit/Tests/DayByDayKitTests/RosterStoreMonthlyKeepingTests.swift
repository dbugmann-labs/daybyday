import Foundation
import Testing

@testable import DayByDayKit

@MainActor
@Test("a keeping moves a day-of-month due day past the days a person may shift it to")
func aKeepingMovesADayOfMonthDueDayPastTheDaysAPersonMayShiftItTo() throws {
    let places = KeepingPlaces()
    let finances = Commitment(
        name: "Finances", schedule: .dayOfMonth(DayOfMonth(day: 25)!),
        keptFrom: keepingDate(2026, 1, 1))!
    try RosterStore(at: places.roster).add(finances)
    let commitments = CommitmentsScreen(
        asOf: keepingDate(2027, 1, 10), keepingRosterAt: places.roster,
        keepingRecordAt: places.record, keepingOneOffsAt: places.oneOffs)
    #expect(
        commitments.sayDaysAway(
            named: "", from: keepingDate(2027, 1, 20), through: keepingDate(2027, 1, 31),
            over: [finances]) == nil)
    let store = try RosterStore(at: places.roster)
    let christmas = keepingDate(2026, 12, 25)
    let february = keepingDate(2027, 2, 1)

    #expect(try !store.shift(finances, from: christmas, to: february))
    #expect(try store.keepWaitingDay(of: finances, on: february, recordedIn: History()))

    let held = try RosterStore(at: places.roster).roster.commitments[0]
    #expect(held.isDue(on: february))
    #expect(held.isDue(on: keepingDate(2027, 2, 25)))
    #expect(!held.isDue(on: christmas))
}
