import Foundation
import Testing

@testable import DayByDayKit

private let dueDay = keepingDate(2026, 9, 8)
private let shiftedTo = keepingDate(2026, 9, 5)

@Test("a commitment is due on the later of two days a shift leads from each to the other, and its count runs on from it")
func aCommitmentIsDueOnTheLaterOfTwoDaysAShiftLeadsFromEachToTheOtherAndItsCountRunsOnFromIt() throws {
    let lenses = keepingLenses()
    var roster = Roster()
    _ = roster.add(lenses)
    _ = roster.shift(lenses, from: dueDay, to: shiftedTo)
    let moved = roster.keepWaitingDay(of: lenses, on: dueDay, recordedIn: History())
    #expect(moved)

    let dates = (0..<29).compactMap { keepingDate(2026, 8, 25).adding(days: $0) }
    #expect(dates.last == keepingDate(2026, 9, 22))
    let due = [keepingDate(2026, 8, 25), dueDay, keepingDate(2026, 9, 22)]
    #expect(dates.filter { roster.commitments[0].isDue(on: $0) } == due)

    let persons = Commitment(
        lenses, shifts: [dueDay: shiftedTo, shiftedTo: dueDay], keepings: [])
    let places = KeepingPlaces()
    try RosterStore(at: places.roster).add(persons)

    let held = try RosterStore(at: places.roster).roster.commitments[0]

    #expect(held.shifts == [dueDay: shiftedTo, shiftedTo: dueDay])
    #expect(held.keepings.isEmpty)
    #expect(dates.filter { held.isDue(on: $0) } == due)
}

/// "Contact lenses", its due day on Tuesday 8 September 2026 shifted to Saturday 5 September.
private func shiftedLenses(at places: KeepingPlaces) throws {
    let lenses = keepingLenses()
    let store = try RosterStore(at: places.roster)
    try store.add(lenses)
    try store.shift(lenses, from: dueDay, to: shiftedTo)
}

@MainActor
@Test("a due day waiting on the day a shift took it from is kept there, and both shifts stand")
func aDueDayWaitingOnTheDayAShiftTookItFromIsKeptThereAndBothShiftsStand() throws {
    let places = KeepingPlaces()
    try shiftedLenses(at: places)
    let day = keepingScreen(asOf: dueDay, at: places)

    #expect(day.dayView.rows.map(\.isWaiting) == [true])
    #expect(day.dayView.rows.map(\.rhythmInWords) == ["since Sat 5 Sep"])
    let tick = day.dayView.rows[0].tick(asOf: dueDay)
    #expect(tick?.commitment == day.dayView.rows[0].commitment)
    #expect(tick?.commitment.name == "Contact lenses")
    #expect(tick?.date == dueDay)

    try day.tick(day.dayView.rows[0])
    let again = keepingScreen(asOf: dueDay, at: places)

    #expect(again.dayView.rows.map(\.isKept) == [true])
    #expect(again.dayView.rows.map(\.rhythmInWords) == ["from Sat 5 Sep"])
    let held = try RosterStore(at: places.roster).roster.commitments[0]
    #expect(held.shifts == [dueDay: shiftedTo, shiftedTo: dueDay])
    #expect(keepingWords(again, on: shiftedTo) == ["to Tue 8 Sep"])
    #expect(again.dayView.rows.map { $0.offersAnything(asOf: dueDay) } == [false])
    #expect(keepingWords(again, on: keepingDate(2026, 9, 19)).isEmpty)
    #expect(keepingWords(again, on: keepingDate(2026, 9, 22)).count == 1)
}

@MainActor
@Test("a keeping on the day a shift had taken its due day from, taken back, leaves that shift as it was")
func aKeepingOnTheDayAShiftHadTakenItsDueDayFromTakenBackLeavesThatShiftAsItWas() throws {
    let places = KeepingPlaces()
    try shiftedLenses(at: places)
    let day = keepingScreen(asOf: dueDay, at: places)

    try day.tick(day.dayView.rows[0])
    #expect(day.dayView.rows.map(\.isKept) == [true])

    try day.tick(day.dayView.rows[0])
    #expect(day.dayView.rows.map(\.isWaiting) == [true])
    #expect(day.dayView.rows.map(\.rhythmInWords) == ["since Sat 5 Sep"])

    #expect(keepingWords(day, on: shiftedTo) == ["from Tue 8 Sep"])
    #expect(keepingWords(day, on: keepingDate(2026, 9, 19)).count == 1)
    #expect(keepingWords(day, on: keepingDate(2026, 9, 22)).isEmpty)
    let held = try RosterStore(at: places.roster).roster.commitments[0]
    #expect(held.shifts == [dueDay: shiftedTo])
    #expect(held.keepings.isEmpty)
}

@MainActor
@Test("a keeping on the day a shift had taken its due day from, unticked while a later day is kept, leaves that day due")
func aKeepingOnTheDayAShiftHadTakenItsDueDayFromUntickedWhileALaterDayIsKeptLeavesThatDayDue() throws {
    let places = KeepingPlaces()
    try shiftedLenses(at: places)
    let day = keepingScreen(asOf: dueDay, at: places)
    try day.tick(day.dayView.rows[0])
    day.shown(asOf: keepingDate(2026, 9, 22))
    try day.tick(day.dayView.rows[0])
    day.showDay(dueDay)

    try day.tick(day.dayView.rows[0])

    #expect(day.dayView.rows.map(\.isKept) == [false])
    #expect(day.dayView.rows.map(\.rhythmInWords) == ["from Sat 5 Sep"])
    #expect(day.dayView.rows.map { $0.tick(asOf: keepingDate(2026, 9, 22))?.date } == [dueDay])
    #expect(keepingWords(day, on: shiftedTo) == ["to Tue 8 Sep"])
    #expect(day.dayView.rows.map { $0.offersAnything(asOf: keepingDate(2026, 9, 22)) } == [false])
    day.showDay(keepingDate(2026, 9, 22))
    #expect(day.dayView.rows.map(\.isKept) == [true])
}

@MainActor
@Test("a due day shifted from the today to a day gone by waits on the today until kept on its own page, and the today then says where it went")
func aDueDayShiftedFromTheTodayToADayGoneByWaitsOnTheTodayUntilKeptOnItsOwnPageAndTheTodayThenSaysWhereItWent() throws {
    let places = KeepingPlaces()
    let day = keepingScreen(of: [keepingLenses()], asOf: dueDay, at: places)

    try day.shift(day.dayView.rows[0], to: shiftedTo)

    #expect(day.dayView.rows.map(\.isWaiting) == [true])
    #expect(day.dayView.rows.map(\.rhythmInWords) == ["since Sat 5 Sep"])
    let tick = day.dayView.rows[0].tick(asOf: dueDay)
    #expect(tick?.commitment.name == "Contact lenses")
    #expect(tick?.date == dueDay)

    day.showDay(shiftedTo)
    try day.tick(day.dayView.rows[0])
    day.showDay(dueDay)

    #expect(day.dayView.rows.map(\.isWaiting) == [false])
    #expect(day.dayView.rows.map(\.rhythmInWords) == ["to Sat 5 Sep"])
    #expect(day.dayView.rows.map { $0.offersAnything(asOf: dueDay) } == [false])
}

@MainActor
@Test("a waiting row declined on the day a shift took its due day from leaves that day saying where the due day went")
func aWaitingRowDeclinedOnTheDayAShiftTookItsDueDayFromLeavesThatDaySayingWhereTheDueDayWent() throws {
    let places = KeepingPlaces()
    try shiftedLenses(at: places)
    let day = keepingScreen(asOf: dueDay, at: places)

    try day.decline(day.dayView.rows[0], reason: "Ran out")

    #expect(day.dayView.rows.map(\.isWaiting) == [false])
    #expect(day.dayView.rows.map(\.rhythmInWords) == ["to Sat 5 Sep"])
    #expect(day.dayView.rows.map { $0.offersAnything(asOf: dueDay) } == [false])

    day.showDay(shiftedTo)
    #expect(day.dayView.rows.map(\.rhythmInWords) == ["from Tue 8 Sep"])
    #expect(day.dayView.rows.map(\.isDeclined) == [true])
    #expect(day.dayView.rows.map(\.declineReason) == ["Ran out"])

    try day.takeBackDecline(on: day.dayView.rows[0])
    day.showDay(dueDay)
    #expect(day.dayView.rows.map(\.isWaiting) == [true])
    #expect(day.dayView.rows.map(\.rhythmInWords) == ["since Sat 5 Sep"])
}

@MainActor
@Test("a waiting row declined after days away declines the day its commitment's count was begun again on")
func aWaitingRowDeclinedAfterDaysAwayDeclinesTheDayItsCommitmentsCountWasBegunAgainOn() throws {
    let places = KeepingPlaces()
    let nails = keepingEveryNDays("Nails", 4, from: keepingDate(2026, 8, 6))
    let store = try RosterStore(at: places.roster)
    try store.add(nails)
    var away = store.roster
    away.sayDaysAway(
        named: nil, from: keepingDate(2026, 9, 1), through: keepingDate(2026, 9, 5), over: [nails])
    try store.replace(with: away)
    let day = keepingScreen(asOf: keepingDate(2026, 9, 7), at: places)

    try day.decline(day.dayView.rows[0], reason: "")

    #expect(day.dayView.rows.isEmpty)
    day.showDay(keepingDate(2026, 9, 6))
    #expect(day.dayView.rows.map(\.isDeclined) == [true])
    #expect(day.dayView.rows.map(\.rhythmInWords) == ["Every 4 days"])
}

@MainActor
@Test("a due day waits for fewer days than its interval, though days away put the next due day further off")
func aDueDayWaitsForFewerDaysThanItsIntervalThoughDaysAwayPutTheNextDueDayFurtherOff() throws {
    let places = KeepingPlaces()
    let lenses = keepingLenses()
    let store = try RosterStore(at: places.roster)
    try store.add(lenses)
    try store.shift(lenses, from: dueDay, to: keepingDate(2026, 9, 1))
    var away = store.roster
    away.sayDaysAway(
        named: nil, from: keepingDate(2026, 9, 3), through: keepingDate(2026, 9, 7),
        over: [lenses])
    try store.replace(with: away)

    let first = keepingScreen(asOf: keepingDate(2026, 9, 14), at: places)
    let second = keepingScreen(asOf: keepingDate(2026, 9, 15), at: places)

    #expect(first.dayView.rows.map(\.isWaiting) == [true])
    #expect(first.dayView.rows.map(\.rhythmInWords) == ["since Tue 1 Sep"])
    #expect(second.dayView.rows.isEmpty)
    #expect(keepingWords(second, on: keepingDate(2026, 9, 22)) == ["Every 14 days"])
}

/// The lines of the look-back at the commitment named `name`, as of Wednesday 30 September 2026 or
/// `today`, through a commitments screen opened at `places`.
@MainActor
private func lookBackLines(
    at name: String, asOf today: CalendarDate, _ places: KeepingPlaces
) throws -> [LookBack.Line] {
    let screen = CommitmentsScreen(
        asOf: today, keepingRosterAt: places.roster, keepingRecordAt: places.record,
        keepingOneOffsAt: places.oneOffs)
    let commitment = try #require(screen.kept.first { $0.name == name })
    return try #require(screen.lookBack(at: commitment)).lines
}

@MainActor
@Test("a due day shifted more than once is counted once, where it last landed")
func aDueDayShiftedMoreThanOnceIsCountedOnceWhereItLastLanded() throws {
    let places = KeepingPlaces()
    let lenses = keepingLenses()
    let store = try RosterStore(at: places.roster)
    try store.add(lenses)
    try store.shift(lenses, from: dueDay, to: shiftedTo)
    let day = keepingScreen(asOf: dueDay, at: places)
    #expect(day.dayView.rows.map(\.isWaiting) == [true])
    try day.tick(day.dayView.rows[0])

    let ofLenses = try lookBackLines(at: "Contact lenses", asOf: keepingDate(2026, 9, 30), places)
    #expect(ofLenses.contains(.month(inWords: "September 2026", fraction: "1/2")))
    #expect(ofLenses.contains(.month(inWords: "August 2026", fraction: "0/1")))

    let others = KeepingPlaces()
    let nails = keepingEveryNDays("Nails", 4, from: keepingDate(2026, 8, 6))
    let otherStore = try RosterStore(at: others.roster)
    try otherStore.add(nails)
    try otherStore.shift(nails, from: keepingDate(2026, 8, 30), to: keepingDate(2026, 8, 31))
    let thursday = keepingScreen(asOf: keepingDate(2026, 9, 3), at: others)
    #expect(thursday.dayView.rows.map(\.isWaiting) == [true])
    try thursday.tick(thursday.dayView.rows[0])

    let ofNails = try lookBackLines(at: "Nails", asOf: keepingDate(2026, 9, 10), others)
    #expect(ofNails.contains(.month(inWords: "August 2026", fraction: "0/6")))
    #expect(ofNails.contains(.month(inWords: "September 2026", fraction: "1/2")))
}
