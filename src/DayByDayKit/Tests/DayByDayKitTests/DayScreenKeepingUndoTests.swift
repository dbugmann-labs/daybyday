import Foundation
import Testing

@testable import DayByDayKit

private let today = keepingDate(2026, 9, 10)

/// A roster holding "Contact lenses" with its due day on Tuesday 8 September 2026 moved to
/// Thursday 10 September by a keeping, and no record of it anywhere.
private func stoppedPartWay(at places: KeepingPlaces) throws {
    let store = try RosterStore(at: places.roster)
    let lenses = keepingLenses()
    try store.add(lenses)
    #expect(try store.keepWaitingDay(of: lenses, on: today, recordedIn: History()))
}

private func shifts(at places: KeepingPlaces) throws -> [[CalendarDate: CalendarDate]] {
    try RosterStore(at: places.roster).roster.commitments(on: today).map(\.shifts)
}

@MainActor
@Test("a keeping whose record was never kept is undone when a day screen is opened, shown again or returned to")
func aKeepingWhoseRecordWasNeverKeptIsUndoneWhenADayScreenIsOpenedShownAgainOrReturnedTo() throws {
    let places = KeepingPlaces()
    try stoppedPartWay(at: places)
    let day = keepingScreen(asOf: today, at: places)

    #expect(day.dayView.rows.map(\.isWaiting) == [true])
    #expect(day.dayView.rows.map(\.rhythmInWords) == ["since Tue 8 Sep"])
    #expect(try shifts(at: places) == [[:]])

    for readAgain in [{ _ = day.shown(asOf: today) }, { day.returnedTo() }] {
        let store = try RosterStore(at: places.roster)
        let lenses = try #require(store.roster.commitments(on: today).first)
        #expect(try store.keepWaitingDay(of: lenses, on: today, recordedIn: History()))

        readAgain()

        #expect(day.dayView.rows.map(\.isWaiting) == [true])
        #expect(day.dayView.rows.map(\.rhythmInWords) == ["since Tue 8 Sep"])
        #expect(try shifts(at: places) == [[:]])
    }
}

@MainActor
@Test("a keeping that could not be undone is undone once the roster place can be written")
func aKeepingThatCouldNotBeUndoneIsUndoneOnceTheRosterPlaceCanBeWritten() throws {
    let places = KeepingPlaces()
    try stoppedPartWay(at: places)
    let rosterBefore = try Data(contentsOf: places.roster)
    let restore = try makeKeepingPlaceUnwritable(places.roster)
    defer { restore() }

    let day = keepingScreen(asOf: today, at: places)

    #expect(day.dayView.rows.map(\.rhythmInWords) == ["from Tue 8 Sep"])
    #expect(day.dayView.rows.map(\.isKept) == [false])
    #expect(try Data(contentsOf: places.roster) == rosterBefore)
    #expect(!FileManager.default.fileExists(atPath: places.record.path))

    restore()
    day.shown(asOf: today)

    #expect(day.dayView.rows.map(\.isWaiting) == [true])
    #expect(day.dayView.rows.map(\.rhythmInWords) == ["since Tue 8 Sep"])
}

@MainActor
@Test("a day screen that cannot read its record undoes no keeping")
func aDayScreenThatCannotReadItsRecordUndoesNoKeeping() throws {
    let places = KeepingPlaces()
    try stoppedPartWay(at: places)
    try FileManager.default.createDirectory(
        at: places.record.deletingLastPathComponent(), withIntermediateDirectories: true)
    try Data([0x00, 0xFF, 0x13]).write(to: places.record)
    let rosterBefore = try Data(contentsOf: places.roster)

    let day = keepingScreen(asOf: today, at: places)

    #expect(day.dayView.rows.map(\.rhythmInWords) == ["from Tue 8 Sep"])
    #expect(try Data(contentsOf: places.roster) == rosterBefore)
}

@Test("two keepings with no record, one standing on the other, are both taken back")
func twoKeepingsWithNoRecordOneStandingOnTheOtherAreBothTakenBack() throws {
    let lenses = keepingLenses()
    var roster = Roster()
    let added = roster.add(lenses)
    let first = roster.keepWaitingDay(of: lenses, on: today, recordedIn: History())
    let second = roster.keepWaitingDay(
        of: lenses, on: keepingDate(2026, 9, 12), recordedIn: History())
    #expect([added, first, second] == [true, true, true])

    let tookBack = roster.takeBackUnkeptKeepings(recordedIn: History())

    #expect(tookBack)
    #expect(roster.commitments(on: today).map(\.shifts) == [[:]])
}
