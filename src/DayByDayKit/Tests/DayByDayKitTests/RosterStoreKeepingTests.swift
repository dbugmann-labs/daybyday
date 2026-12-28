import Foundation
import Testing

@testable import DayByDayKit

private func date(_ year: Int, _ month: Int, _ day: Int) -> CalendarDate {
    CalendarDate(year: year, month: month, day: day)!
}

private func freshPlace() -> URL {
    FileManager.default.temporaryDirectory
        .appendingPathComponent(UUID().uuidString, isDirectory: true)
        .appendingPathComponent("roster.json")
}

@Test("a roster store opened again tells a keeping's shift from one a person made")
func aRosterStoreOpenedAgainTellsAKeepingsShiftFromOneAPersonMade() throws {
    let place = freshPlace()
    let augustSixth = date(2026, 8, 6)
    let nails = Commitment(
        name: "Nails", schedule: .everyNDays(DayInterval(days: 4)!, from: augustSixth),
        keptFrom: augustSixth)!
    let store = try RosterStore(at: place)
    try store.add(nails)
    try store.shift(nails, from: date(2026, 8, 30), to: date(2026, 8, 31))
    let moved = try store.keepWaitingDay(of: nails, on: date(2026, 9, 3), recordedIn: History())
    #expect(moved)

    let held = try RosterStore(at: place).roster.commitments[0]

    #expect(
        held.shifts == [date(2026, 8, 30): date(2026, 8, 31), date(2026, 8, 31): date(2026, 9, 3)])
    #expect(held.keepings == [date(2026, 8, 31)])
    #expect(held.isDue(on: date(2026, 9, 3)))
    #expect(held.isDue(on: date(2026, 9, 7)))
    #expect(!held.isDue(on: date(2026, 8, 30)))
    #expect(!held.isDue(on: date(2026, 8, 31)))
    #expect(!held.isDue(on: date(2026, 9, 4)))
}

private func day(_ year: Int, _ month: Int, _ day: Int) -> String {
    #"{"day":\#(day),"month":\#(month),"year":\#(year)}"#
}

private let identity = "6E0B7C1A-2F4D-4B8A-9C3E-5A1D2E3F4A5B"

/// One entry of a roster document in the forms 12 and 13, byte for byte as the app writes it, but
/// for what `shift` says of its one shift.
private func entry(
    named name: String, every days: Int, from start: String, shift: String,
    keptUntil: String? = nil
) -> String {
    let kept = keptUntil.map { #""keptUntil":\#($0),"# } ?? ""
    return #"{"category":null,"commitment":{"identity":"\#(identity)","keptFrom":\#(start),"#
        + #""kind":{"tick":{}},"name":"\#(name)","schedule":{"everyNDays":\#(days),"#
        + #""from":\#(start)}},\#(kept)"shifts":[\#(shift)],"usualAmounts":[]}"#
}

private func document(version: Int, _ entries: [String]) -> Data {
    Data(
        (#"{"commitments":[\#(entries.joined(separator: ","))],"daysAway":[],"#
            + #""emptied":false,"version":\#(version)}"#).utf8)
}

private func written(_ bytes: Data) throws -> URL {
    let place = freshPlace()
    try FileManager.default.createDirectory(
        at: place.deletingLastPathComponent(), withIntermediateDirectories: true)
    try bytes.write(to: place)
    return place
}

/// The shift from Tuesday 8 to Thursday 10 September 2026, saying `keeping` of it, or nothing.
private func lensShift(keeping: Bool?) -> String {
    let said = keeping.map { #""keeping":\#($0),"# } ?? ""
    return #"{"from":\#(day(2026, 9, 8)),\#(said)"to":\#(day(2026, 9, 10))}"#
}

private func lensDocument(version: Int, keeping: Bool?) -> Data {
    document(
        version: version,
        [
            entry(
                named: "Contact lenses", every: 14, from: day(2026, 8, 25),
                shift: lensShift(keeping: keeping))
        ])
}

@Test("a roster written before a keeping's shift was told apart is read with every shift a person's, and left as it was")
func aRosterWrittenBeforeAKeepingsShiftWasToldApartIsReadWithEveryShiftAPersonsAndLeftAsItWas() throws {
    let bytes = lensDocument(version: 12, keeping: nil)
    let place = try written(bytes)

    let store = try RosterStore(at: place)

    let held = store.roster.commitments[0]
    #expect(held.shifts == [date(2026, 9, 8): date(2026, 9, 10)])
    #expect(held.keepings.isEmpty)
    #expect(try Data(contentsOf: place) == bytes)

    try store.add(
        Commitment(name: "Gym", schedule: .weekdays([.monday]), keptFrom: date(2026, 1, 1))!)

    let reopened = try RosterStore(at: place).roster.commitments[0]
    #expect(reopened.shifts == [date(2026, 9, 8): date(2026, 9, 10)])
    #expect(reopened.keepings.isEmpty)
}

@Test("a roster store whose shape and declared form disagree about which shifts a keeping made is refused")
func aRosterStoreWhoseShapeAndDeclaredFormDisagreeAboutWhichShiftsAKeepingMadeIsRefused() throws {
    for bytes in [
        lensDocument(version: RosterDocument.currentVersion, keeping: nil),
        lensDocument(version: 12, keeping: true),
    ] {
        let place = try written(bytes)

        #expect(throws: RosterStoreError.notAStore(at: place)) {
            try RosterStore(at: place)
        }
        #expect(try Data(contentsOf: place) == bytes)
    }
}

@Test("a roster store whose eras of one commitment disagree about which shift a keeping made is refused")
func aRosterStoreWhoseErasOfOneCommitmentDisagreeAboutWhichShiftAKeepingMadeIsRefused() throws {
    func shift(keeping: Bool) -> String {
        #"{"from":\#(day(2026, 8, 30)),"keeping":\#(keeping),"to":\#(day(2026, 9, 1))}"#
    }
    let bytes = document(
        version: RosterDocument.currentVersion,
        [
            entry(named: "Nails", every: 5, from: day(2026, 9, 1), shift: shift(keeping: true)),
            entry(
                named: "Nails", every: 4, from: day(2026, 8, 6), shift: shift(keeping: false),
                keptUntil: day(2026, 8, 31)),
        ])
    let place = try written(bytes)

    #expect(throws: RosterStoreError.notAStore(at: place)) {
        try RosterStore(at: place)
    }
    #expect(try Data(contentsOf: place) == bytes)
}
