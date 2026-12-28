import Foundation
import Testing

@testable import DayByDayKit

private let dueDay = keepingDate(2026, 9, 8)
private let today = keepingDate(2026, 9, 10)

/// A clock that answers a later minute each time it is asked, from the today at 14:32.
@MainActor
private func laterMinuteEachTime() -> @Sendable () -> Moment? {
    final class Counter: @unchecked Sendable {
        var minutesAsked = 0
    }
    let counter = Counter()
    let day = today
    return {
        let moment = Moment(on: day, hour: 14, minute: 32 + counter.minutesAsked)!
        counter.minutesAsked += 1
        return moment
    }
}

private func at(_ minute: Int) -> Moment {
    Moment(on: today, hour: 14, minute: minute)!
}

private func copied(at places: KeepingPlaces) throws -> Copy {
    let file = places.copyFolder.appendingPathComponent("DayByDay.daybyday")
    return try #require(
        JSONDecoder().decode(CopyDocument.self, from: Data(contentsOf: file)).formCopy())
}

/// "Contact lenses" taken on at a roster place, and a day screen opened on the today keeping a
/// copy place whose directory a commitments screen was given at the same places.
@MainActor
private func copyingScreen(at places: KeepingPlaces) throws -> (screen: DayScreen, copyPlace: CopyPlace) {
    try RosterStore(at: places.roster).add(keepingLenses())
    let copyPlace = CopyPlace(
        at: places.copyPlace, keepingRecordAt: places.record, keepingRosterAt: places.roster,
        keepingOneOffsAt: places.oneOffs, asking: laterMinuteEachTime())
    let screen = keepingScreen(asOf: today, at: places, copyingTo: copyPlace)
    try FileManager.default.createDirectory(at: places.copyFolder, withIntermediateDirectories: true)
    let commitments = CommitmentsScreen(
        asOf: today, keepingRosterAt: places.roster, keepingRecordAt: places.record,
        keepingOneOffsAt: places.oneOffs, copyingTo: copyPlace)
    commitments.givenAsCopyPlace(places.copyFolder)
    return (screen, copyPlace)
}

@MainActor
@Test("a waiting row ticked, and ticked again, writes one copy each time, holding both places as they then stand")
func aWaitingRowTickedAndTickedAgainWritesOneCopyEachTimeHoldingBothPlacesAsTheyThenStand() throws {
    let places = KeepingPlaces()
    let (day, _) = try copyingScreen(at: places)

    try day.tick(day.dayView.rows[0])

    let first = try copied(at: places)
    let lenses = try #require(first.roster.entries.first).commitment
    #expect(first.moment == at(33))
    #expect(first.history.isKept(lenses, on: today))
    #expect(lenses.isDue(on: today))
    #expect(!lenses.isDue(on: dueDay))

    try day.tick(day.dayView.rows[0])

    let second = try copied(at: places)
    let again = try #require(second.roster.entries.first).commitment
    #expect(second.moment == at(34))
    #expect(second.history.datesRecorded(for: again).isEmpty)
    #expect(again.isDue(on: dueDay))
    #expect(!again.isDue(on: today))
}

@MainActor
@Test("a keeping refused at either place writes no copy at the copy place")
func aKeepingRefusedAtEitherPlaceWritesNoCopyAtTheCopyPlace() throws {
    for unwritable in [\KeepingPlaces.record, \KeepingPlaces.roster] {
        let places = KeepingPlaces()
        let (day, copyPlace) = try copyingScreen(at: places)
        let restore = try makeKeepingPlaceUnwritable(places[keyPath: unwritable])
        defer { restore() }

        #expect(throws: (any Error).self) { try day.tick(day.dayView.rows[0]) }

        #expect(copyPlace.lastCopy == at(32))
        #expect(try copied(at: places).moment == at(32))
    }
}

@MainActor
@Test("a kept waiting row, restored from a copy, is unticked back to waiting")
func aKeptWaitingRowRestoredFromACopyIsUntickedBackToWaiting() throws {
    let places = KeepingPlaces()
    try RosterStore(at: places.roster).add(keepingLenses())
    let day = keepingScreen(asOf: today, at: places)
    try day.tick(day.dayView.rows[0])
    let commitments = CommitmentsScreen(
        asOf: today, keepingRosterAt: places.roster, keepingRecordAt: places.record,
        keepingOneOffsAt: places.oneOffs)
    let file = try commitments.makeACopy(asOf: at(32), writingInto: places.copyFolder).get()

    let others = KeepingPlaces()
    let restoring = CommitmentsScreen(
        asOf: today, keepingRosterAt: others.roster, keepingRecordAt: others.record,
        keepingOneOffsAt: others.oneOffs)
    #expect(restoring.askToRestore(from: file) == nil)
    #expect(restoring.confirmRestoring() == nil)
    let restored = keepingScreen(asOf: today, at: others)

    try restored.tick(restored.dayView.rows[0])

    #expect(restored.dayView.rows.map(\.isWaiting) == [true])
    #expect(restored.dayView.rows.map(\.rhythmInWords) == ["since Tue 8 Sep"])
}

@MainActor
@Test("a keeping undone when a day screen is opened writes no copy at the copy place")
func aKeepingUndoneWhenADayScreenIsOpenedWritesNoCopyAtTheCopyPlace() throws {
    let places = KeepingPlaces()
    let store = try RosterStore(at: places.roster)
    let lenses = keepingLenses()
    try store.add(lenses)
    #expect(try store.keepWaitingDay(of: lenses, on: today, recordedIn: History()))
    // A last copy made at 09:07, in a folder then emptied, so that a copy written would show.
    let morning = Moment(on: today, hour: 9, minute: 7)!
    let later = at(32)
    final class Asked: @unchecked Sendable {
        var isFirst = true
    }
    let asked = Asked()
    let copyPlace = CopyPlace(
        at: places.copyPlace, keepingRecordAt: places.record, keepingRosterAt: places.roster,
        keepingOneOffsAt: places.oneOffs,
        asking: {
            defer { asked.isFirst = false }
            return asked.isFirst ? morning : later
        })
    try FileManager.default.createDirectory(at: places.copyFolder, withIntermediateDirectories: true)
    let commitments = CommitmentsScreen(
        asOf: today, keepingRosterAt: places.roster, keepingRecordAt: places.record,
        keepingOneOffsAt: places.oneOffs, copyingTo: copyPlace)
    commitments.givenAsCopyPlace(places.copyFolder)
    let file = places.copyFolder.appendingPathComponent("DayByDay.daybyday")
    try FileManager.default.removeItem(at: file)

    let day = keepingScreen(asOf: today, at: places, copyingTo: copyPlace)

    #expect(day.dayView.rows.map(\.rhythmInWords) == ["since Tue 8 Sep"])
    #expect(copyPlace.lastCopy == morning)
    #expect(copyPlace.stopped == nil)
    #expect(!FileManager.default.fileExists(atPath: file.path))
}
