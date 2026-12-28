import Foundation
import Testing

@testable import DayByDayKit

private let dueDay = keepingDate(2026, 9, 8)
private let today = keepingDate(2026, 9, 10)

@MainActor
@Test("a tick on a waiting row keeps the today and moves its due day there, its count running on from it")
func aTickOnAWaitingRowKeepsTheTodayAndMovesItsDueDayThereItsCountRunningOnFromIt() throws {
    let places = KeepingPlaces()
    let day = keepingScreen(of: [keepingLenses()], asOf: today, at: places)

    try day.tick(day.dayView.rows[0])

    #expect(day.dayView.rows.map(\.isKept) == [true])
    #expect(day.dayView.rows.map(\.isWaiting) == [false])
    #expect(day.dayView.rows.map(\.rhythmInWords) == ["from Tue 8 Sep"])

    let after = keepingScreen(asOf: today, at: places)
    #expect(keepingWords(after, on: dueDay) == ["to Thu 10 Sep"])
    #expect(keepingWords(after, on: keepingDate(2026, 9, 22)).isEmpty)
    #expect(keepingWords(after, on: keepingDate(2026, 9, 24)).count == 1)
}

@MainActor
@Test("a number, a note and a total's first addition kept on a waiting row each move its due day as a tick does")
func aNumberANoteAndATotalsFirstAdditionKeptOnAWaitingRowEachMoveItsDueDayAsATickDoes() throws {
    let places = KeepingPlaces()
    let start = keepingDate(2026, 8, 25)
    func every14(_ name: String, _ kind: Commitment.Kind) -> Commitment {
        keepingEveryNDays(name, 14, from: start, kind: kind)
    }
    let protein = every14("Protein", .total(target: Commitment.Target(120)!))
    let store = try RosterStore(at: places.roster)
    for commitment in [
        every14("Weight", .number(range: Commitment.Range(lowest: 40, highest: 150)!)),
        every14("Mood", .number(range: Commitment.Range(lowest: 1, highest: 5)!)),
        every14("Diary", .note),
        every14("Water", .total(target: Commitment.Target(140)!)),
        protein,
    ] {
        try store.add(commitment)
    }
    var roster = store.roster
    roster.declare([Commitment.UsualAmount(35, named: nil)!], for: protein)
    try store.replace(with: roster)
    let day = keepingScreen(asOf: today, at: places)
    #expect(day.dayView.rows.map(\.isWaiting) == [true, true, true, true, true])

    func row(_ name: String) throws -> DayView.Row {
        try #require(day.dayView.rows.first { $0.name == name })
    }

    try day.enter("72.5", on: row("Weight"))
    try day.choose(3, on: row("Mood"))
    try day.enter("Fine", on: row("Diary"))
    try day.enter("37", on: row("Water"))
    let usualAmount = try #require(row("Protein").totalEntry(asOf: today)?.usualAmounts.first)
    try day.add(usualAmount, on: row("Protein"))

    #expect(day.dayView.rows.map(\.rhythmInWords) == Array(repeating: "from Tue 8 Sep", count: 5))
    #expect(day.dayView.rows.map(\.isWaiting) == Array(repeating: false, count: 5))
    #expect(try row("Water").isKept == false)
    #expect(try row("Protein").isKept == false)

    try day.enter("40", on: row("Water"))
    #expect(try row("Water").rhythmInWords == "from Tue 8 Sep")
    #expect(try row("Water").totalEntry(asOf: today)?.soFarOfTarget == "77 of 140")
}

@MainActor
@Test("a value refused or blank on a waiting row shifts nothing and leaves it waiting")
func aValueRefusedOrBlankOnAWaitingRowShiftsNothingAndLeavesItWaiting() throws {
    let places = KeepingPlaces()
    let start = keepingDate(2026, 8, 25)
    let day = keepingScreen(
        of: [
            keepingEveryNDays(
                "Weight", 14, from: start,
                kind: .number(range: Commitment.Range(lowest: 40, highest: 150)!)),
            keepingEveryNDays("Diary", 14, from: start, kind: .note),
            keepingEveryNDays(
                "Water", 14, from: start, kind: .total(target: Commitment.Target(140)!)),
        ], asOf: today, at: places)
    let atOpening = try Data(contentsOf: places.roster)

    try day.enter("30", on: day.dayView.rows[0])
    try day.enter(" ", on: day.dayView.rows[1])
    try day.enter("0", on: day.dayView.rows[2])

    #expect(day.dayView.rows.map(\.isWaiting) == [true, true, true])
    #expect(day.dayView.rows.map(\.rhythmInWords) == Array(repeating: "since Tue 8 Sep", count: 3))
    #expect(try Data(contentsOf: places.roster) == atOpening)
}

@MainActor
@Test("a keeping its record place cannot take is refused, and leaves the due day where it was")
func aKeepingItsRecordPlaceCannotTakeIsRefusedAndLeavesTheDueDayWhereItWas() throws {
    let places = KeepingPlaces()
    let day = keepingScreen(of: [keepingLenses()], asOf: today, at: places)
    let restore = try makeKeepingPlaceUnwritable(places.record)
    defer { restore() }
    let row = day.dayView.rows[0]

    #expect(throws: (any Error).self) { try day.tick(row) }

    #expect(day.notice == DayScreen.Notice(row: row))
    #expect(day.dayView.rows.map(\.isWaiting) == [true])
    let roster = try RosterStore(at: places.roster).roster
    #expect(roster.commitments(on: today).map(\.name) == ["Contact lenses"])
    #expect(roster.commitments(on: today).map(\.shifts) == [[:]])
}

@MainActor
@Test("a keeping its roster place cannot take is refused, and keeps no record")
func aKeepingItsRosterPlaceCannotTakeIsRefusedAndKeepsNoRecord() throws {
    let places = KeepingPlaces()
    let lenses = keepingLenses()
    let day = keepingScreen(of: [lenses], asOf: today, at: places)
    let restore = try makeKeepingPlaceUnwritable(places.roster)
    defer { restore() }
    let row = day.dayView.rows[0]

    #expect(throws: (any Error).self) { try day.tick(row) }

    #expect(day.notice == DayScreen.Notice(row: row))
    #expect(day.dayView.rows.map(\.isWaiting) == [true])
    let history = try RecordStore(at: places.record).history
    #expect(history.datesRecorded(for: lenses).isEmpty)
}

/// A roster holding "Nails", every 4 days from Thursday 6 August 2026, whose due day on Sunday 30
/// August 2026 a person shifted to Monday 31 August.
private func shiftedNails(at places: KeepingPlaces) throws {
    let nails = keepingEveryNDays("Nails", 4, from: keepingDate(2026, 8, 6))
    let store = try RosterStore(at: places.roster)
    try store.add(nails)
    try store.shift(nails, from: keepingDate(2026, 8, 30), to: keepingDate(2026, 8, 31))
}

@MainActor
@Test("a waiting day a shift put there is moved on, and both shifts stand")
func aWaitingDayAShiftPutThereIsMovedOnAndBothShiftsStand() throws {
    let places = KeepingPlaces()
    try shiftedNails(at: places)
    let thursday = keepingDate(2026, 9, 3)
    let day = keepingScreen(asOf: thursday, at: places)
    try day.tick(day.dayView.rows[0])

    let again = keepingScreen(asOf: thursday, at: places)

    #expect(again.dayView.rows.map(\.isKept) == [true])
    #expect(again.dayView.rows.map(\.rhythmInWords) == ["from Mon 31 Aug"])
    #expect(keepingWords(again, on: keepingDate(2026, 8, 30)) == ["to Mon 31 Aug"])
    #expect(keepingWords(again, on: keepingDate(2026, 8, 31)) == ["to Thu 3 Sep"])
    #expect(keepingWords(again, on: keepingDate(2026, 9, 4)).isEmpty)
    #expect(keepingWords(again, on: keepingDate(2026, 9, 7)).count == 1)
}

@MainActor
@Test("a row of a day one shift put a due day on and another took it from says where the due day went")
func aRowOfADayOneShiftPutADueDayOnAndAnotherTookItFromSaysWhereTheDueDayWent() throws {
    let places = KeepingPlaces()
    try shiftedNails(at: places)
    let thursday = keepingDate(2026, 9, 3)
    let store = try RosterStore(at: places.roster)
    let nails = try #require(store.roster.commitments(on: thursday).first)
    #expect(try store.keepWaitingDay(of: nails, on: thursday, recordedIn: History()))
    let kept = try #require(store.roster.commitments(on: thursday).first)
    try RecordStore(at: places.record).add(try #require(Tick(kept, on: thursday)))

    let day = keepingScreen(asOf: thursday, at: places)
    day.showDay(keepingDate(2026, 8, 31))

    #expect(day.dayView.rows.map(\.rhythmInWords) == ["to Thu 3 Sep"])
    #expect(day.dayView.rows.map { $0.offersAnything(asOf: thursday) } == [false])
    #expect(day.previousDayView?.rows.map(\.rhythmInWords) == ["to Mon 31 Aug"])
}

@MainActor
@Test("a waiting day kept on its own page ends the wait and leaves the count where it was")
func aWaitingDayKeptOnItsOwnPageEndsTheWaitAndLeavesTheCountWhereItWas() throws {
    let places = KeepingPlaces()
    let day = keepingScreen(of: [keepingLenses()], asOf: today, at: places)
    day.showDay(dueDay)

    try day.tick(day.dayView.rows[0])

    #expect(day.dayView.rows.map(\.isKept) == [true])
    #expect(day.dayView.rows.map(\.rhythmInWords) == ["Every 14 days"])
    #expect(keepingWords(day, on: today).isEmpty)
    #expect(keepingWords(day, on: keepingDate(2026, 9, 22)).count == 1)
}
