import Foundation
import Testing

@testable import DayByDayKit

private let dueDay = keepingDate(2026, 9, 8)
private let today = keepingDate(2026, 9, 10)

@MainActor
@Test("a waiting row offers the days its due day's own row offers, the today among them, and shifted past the today it leaves it")
func aWaitingRowOffersTheDaysItsDueDaysOwnRowOffersTheTodayAmongThemAndShiftedPastTheTodayItLeavesIt() throws {
    let places = KeepingPlaces()
    let day = keepingScreen(of: [keepingLenses()], asOf: today, at: places)

    let offered = day.shiftDays(for: day.dayView.rows[0])

    #expect(offered.count == 26)
    #expect(offered.first?.date == keepingDate(2026, 8, 26))
    #expect(offered.first?.words == "Wed 26 Aug")
    #expect(offered.last?.date == keepingDate(2026, 9, 21))
    #expect(offered.last?.words == "Mon 21 Sep")
    #expect(offered.contains { $0.date == today })

    day.showDay(dueDay)
    #expect(day.shiftDays(for: day.dayView.rows[0]) == offered)

    day.showDay(today)
    try day.shift(day.dayView.rows[0], to: keepingDate(2026, 9, 12))
    #expect(day.dayView.rows.isEmpty)
    #expect(keepingWords(day, on: keepingDate(2026, 9, 12)) == ["from Tue 8 Sep"])
}

@MainActor
@Test("a waiting row declined leaves the today, and its due day says it is declined, with the reason")
func aWaitingRowDeclinedLeavesTheTodayAndItsDueDaySaysItIsDeclinedWithTheReason() throws {
    let places = KeepingPlaces()
    let day = keepingScreen(of: [keepingLenses()], asOf: today, at: places)
    #expect(day.offersDecline(for: day.dayView.rows[0]))

    try day.decline(day.dayView.rows[0], reason: "Ran out")

    #expect(day.dayView.rows.isEmpty)
    day.showDay(dueDay)
    #expect(day.dayView.rows.map(\.isDeclined) == [true])
    #expect(day.dayView.rows.map(\.declineReason) == ["Ran out"])
    #expect(day.dayView.rows.map(\.rhythmInWords) == ["Every 14 days"])
    #expect(keepingWords(day, on: keepingDate(2026, 9, 22)).count == 1)
}

@MainActor
@Test("a waiting row's decline taken back on its due day's own page makes it wait again")
func aWaitingRowsDeclineTakenBackOnItsDueDaysOwnPageMakesItWaitAgain() throws {
    let places = KeepingPlaces()
    let day = keepingScreen(of: [keepingLenses()], asOf: today, at: places)
    try day.decline(day.dayView.rows[0], reason: "")
    day.showDay(dueDay)
    try day.takeBackDecline(on: day.dayView.rows[0])

    day.showDay(today)

    #expect(day.dayView.rows.map(\.isWaiting) == [true])
    #expect(day.dayView.rows.map(\.rhythmInWords) == ["since Tue 8 Sep"])
}
