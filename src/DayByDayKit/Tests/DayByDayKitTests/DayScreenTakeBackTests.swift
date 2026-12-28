import Foundation
import Testing

@testable import DayByDayKit

private let dueDay = keepingDate(2026, 9, 8)
private let today = keepingDate(2026, 9, 10)

@MainActor
@Test("a kept waiting row unticked waits again, its due day and its count where they were")
func aKeptWaitingRowUntickedWaitsAgainItsDueDayAndItsCountWhereTheyWere() throws {
    let places = KeepingPlaces()
    let day = keepingScreen(of: [keepingLenses()], asOf: today, at: places)
    try day.tick(day.dayView.rows[0])
    let again = keepingScreen(asOf: today, at: places)

    try again.tick(again.dayView.rows[0])

    #expect(again.dayView.rows.map(\.isKept) == [false])
    #expect(again.dayView.rows.map(\.isWaiting) == [true])
    #expect(again.dayView.rows.map(\.rhythmInWords) == ["since Tue 8 Sep"])
    #expect(keepingWords(again, on: dueDay) == ["Every 14 days"])
    #expect(keepingWords(again, on: keepingDate(2026, 9, 22)).count == 1)
    #expect(keepingWords(again, on: keepingDate(2026, 9, 24)).isEmpty)
}

@MainActor
@Test("a number, a note and a total's last addition taken back make the day wait again, and an addition left keeps the shift")
func aNumberANoteAndATotalsLastAdditionTakenBackMakeTheDayWaitAgainAndAnAdditionLeftKeepsTheShift() throws {
    let places = KeepingPlaces()
    let start = keepingDate(2026, 8, 25)
    let day = keepingScreen(
        of: [
            keepingEveryNDays(
                "Weight", 14, from: start,
                kind: .number(range: Commitment.Range(lowest: 40, highest: 150)!)),
            keepingEveryNDays(
                "Mood", 14, from: start,
                kind: .number(range: Commitment.Range(lowest: 1, highest: 5)!)),
            keepingEveryNDays("Diary", 14, from: start, kind: .note),
            keepingEveryNDays(
                "Water", 14, from: start, kind: .total(target: Commitment.Target(140)!)),
        ], asOf: today, at: places)
    func row(_ name: String) throws -> DayView.Row {
        try #require(day.dayView.rows.first { $0.name == name })
    }
    try day.enter("72.5", on: row("Weight"))
    try day.choose(3, on: row("Mood"))
    try day.enter("Fine", on: row("Diary"))
    try day.enter("37", on: row("Water"))
    try day.enter("40", on: row("Water"))

    try day.enter("", on: row("Weight"))
    try day.choose(nil, on: row("Mood"))
    try day.enter("", on: row("Diary"))
    try day.takeBackLast(on: row("Water"))

    #expect(day.dayView.rows.map(\.isWaiting) == [true, true, true, false])
    #expect(
        day.dayView.rows.map(\.rhythmInWords)
            == ["since Tue 8 Sep", "since Tue 8 Sep", "since Tue 8 Sep", "from Tue 8 Sep"])

    try day.takeBackLast(on: row("Water"))

    #expect(try row("Water").isWaiting)
    #expect(try row("Water").rhythmInWords == "since Tue 8 Sep")
}

private func nails() -> Commitment {
    keepingEveryNDays("Nails", 4, from: keepingDate(2026, 8, 6))
}

@MainActor
@Test("a kept waiting row unticked on a later day puts its due day back")
func aKeptWaitingRowUntickedOnALaterDayPutsItsDueDayBack() throws {
    let places = KeepingPlaces()
    let tuesday = keepingDate(2026, 9, 1)
    let wednesday = keepingDate(2026, 9, 2)
    let day = keepingScreen(of: [nails()], asOf: tuesday, at: places)
    try day.tick(day.dayView.rows[0])
    day.shown(asOf: wednesday)
    day.showDay(tuesday)

    try day.tick(day.dayView.rows[0])

    #expect(day.dayView.rows.isEmpty)
    day.showDay(wednesday)
    #expect(day.dayView.rows.map(\.isWaiting) == [true])
    #expect(day.dayView.rows.map(\.rhythmInWords) == ["since Sun 30 Aug"])
}

@MainActor
@Test("a shift a person made to the today stays when its day is ticked and unticked")
func aShiftAPersonMadeToTheTodayStaysWhenItsDayIsTickedAndUnticked() throws {
    let places = KeepingPlaces()
    let day = keepingScreen(of: [keepingLenses()], asOf: today, at: places)
    try day.shift(day.dayView.rows[0], to: today)

    try day.tick(day.dayView.rows[0])
    try day.tick(day.dayView.rows[0])

    #expect(day.dayView.rows.map(\.isKept) == [false])
    #expect(day.dayView.rows.map(\.isWaiting) == [false])
    #expect(day.dayView.rows.map(\.rhythmInWords) == ["from Tue 8 Sep"])
}

@MainActor
@Test("a keeping taken back leaves the shift a person made before it")
func aKeepingTakenBackLeavesTheShiftAPersonMadeBeforeIt() throws {
    let places = KeepingPlaces()
    let store = try RosterStore(at: places.roster)
    try store.add(nails())
    try store.shift(
        try #require(store.roster.commitments(on: today).first), from: keepingDate(2026, 8, 30),
        to: keepingDate(2026, 8, 31))
    let day = keepingScreen(asOf: keepingDate(2026, 9, 3), at: places)

    try day.tick(day.dayView.rows[0])
    try day.tick(day.dayView.rows[0])

    #expect(day.dayView.rows.map(\.isWaiting) == [true])
    #expect(day.dayView.rows.map(\.rhythmInWords) == ["since Mon 31 Aug"])
    #expect(keepingWords(day, on: keepingDate(2026, 8, 30)) == ["to Mon 31 Aug"])
    #expect(keepingWords(day, on: keepingDate(2026, 8, 31)) == ["from Sun 30 Aug"])
    #expect(keepingWords(day, on: keepingDate(2026, 9, 4)).count == 1)
}

@MainActor
@Test("a kept waiting day unticked while a later day is kept keeps its shift, as one a person made")
func aKeptWaitingDayUntickedWhileALaterDayIsKeptKeepsItsShiftAsOneAPersonMade() throws {
    let places = KeepingPlaces()
    let tuesday = keepingDate(2026, 9, 1)
    let saturday = keepingDate(2026, 9, 5)
    let day = keepingScreen(of: [nails()], asOf: tuesday, at: places)
    try day.tick(day.dayView.rows[0])
    day.shown(asOf: saturday)
    try day.tick(day.dayView.rows[0])
    day.showDay(tuesday)

    try day.tick(day.dayView.rows[0])

    #expect(day.dayView.rows.map(\.isKept) == [false])
    #expect(day.dayView.rows.map(\.rhythmInWords) == ["from Sun 30 Aug"])
    day.showDay(saturday)
    #expect(day.dayView.rows.map(\.isKept) == [true])

    try day.tick(day.dayView.rows[0])
    day.showDay(tuesday)
    try day.tick(day.dayView.rows[0])
    try day.tick(day.dayView.rows[0])
    #expect(day.dayView.rows.map(\.rhythmInWords) == ["from Sun 30 Aug"])
}

@MainActor
@Test("a take-back either place cannot take leaves the day kept and its due day moved")
func aTakeBackEitherPlaceCannotTakeLeavesTheDayKeptAndItsDueDayMoved() throws {
    for unwritable in [\KeepingPlaces.roster, \KeepingPlaces.record] {
        let places = KeepingPlaces()
        let day = keepingScreen(of: [keepingLenses()], asOf: today, at: places)
        try day.tick(day.dayView.rows[0])
        let restore = try makeKeepingPlaceUnwritable(places[keyPath: unwritable])
        defer { restore() }
        let row = day.dayView.rows[0]

        #expect(throws: (any Error).self) { try day.tick(row) }

        #expect(day.notice == DayScreen.Notice(row: row))
        #expect(day.dayView.rows.map(\.isKept) == [true])
        #expect(day.dayView.rows.map(\.rhythmInWords) == ["from Tue 8 Sep"])
        let again = keepingScreen(asOf: today, at: places)
        #expect(again.dayView.rows.map(\.isKept) == [true])
        #expect(again.dayView.rows.map(\.rhythmInWords) == ["from Tue 8 Sep"])
    }
}

@MainActor
@Test("a keeping's shift is still one once its commitment is renamed and put under another category")
func aKeepingsShiftIsStillOneOnceItsCommitmentIsRenamedAndPutUnderAnotherCategory() throws {
    let places = KeepingPlaces()
    let lenses = keepingLenses()
    let day = keepingScreen(of: [lenses], asOf: today, at: places)
    try day.tick(day.dayView.rows[0])
    let commitments = CommitmentsScreen(
        asOf: today, keepingRosterAt: places.roster, keepingRecordAt: places.record,
        keepingOneOffsAt: places.oneOffs)
    let held = try #require(try RosterStore(at: places.roster).roster.commitments(on: today).first)
    #expect(
        commitments.change(
            held, toName: "Lenses", on: .everyNDays(14), keptFrom: keepingDate(2026, 8, 25),
            under: "Care", lowest: "", highest: "") == nil)
    day.returnedTo(from: commitments)

    try day.tick(day.dayView.rows[0])

    #expect(day.dayView.rows.map(\.name) == ["Lenses"])
    #expect(day.dayView.rows.map(\.isWaiting) == [true])
    #expect(day.dayView.rows.map(\.rhythmInWords) == ["since Tue 8 Sep"])
}

@MainActor
@Test("a kept waiting day unticked once a later era is kept keeps its shift, as one a person made")
func aKeptWaitingDayUntickedOnceALaterEraIsKeptKeepsItsShiftAsOneAPersonMade() throws {
    let places = KeepingPlaces()
    let lenses = keepingLenses()
    let day = keepingScreen(of: [lenses], asOf: today, at: places)
    try day.tick(day.dayView.rows[0])
    let store = try RosterStore(at: places.roster)
    var roster = store.roster
    let held = try #require(roster.commitments.first)
    let later = try #require(
        Commitment(
            era: held, schedule: .everyNDays(DayInterval(days: 7)!, from: keepingDate(2026, 9, 11)),
            keptFrom: keepingDate(2026, 9, 11), kind: held.kind))
    let put = roster.put(era: later, on: held, keptUntil: today, under: nil)
    #expect(put)
    try store.replace(with: roster)
    let again = keepingScreen(asOf: today, at: places)

    try again.tick(again.dayView.rows[0])

    #expect(again.dayView.rows.map(\.isKept) == [false])
    #expect(again.dayView.rows.map(\.rhythmInWords) == ["from Tue 8 Sep"])
    let eras = try RosterStore(at: places.roster).roster.eras(of: lenses)
    #expect(eras.map(\.shifts) == [[dueDay: today], [dueDay: today]])
    #expect(eras.map(\.keepings) == [[], []])
}
