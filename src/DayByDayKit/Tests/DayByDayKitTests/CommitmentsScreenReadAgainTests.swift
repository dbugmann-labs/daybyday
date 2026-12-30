import Foundation
import Observation
import Testing

@testable import DayByDayKit

/// A commitments screen changing a commitment as its roster holds it, and telling what has read
/// it to read it again. Every place is a fresh temporary one.
private let monday = keepingDate(2026, 8, 31)
private let start = keepingDate(2026, 1, 1)

@MainActor
private func commitmentsScreen(at places: KeepingPlaces) -> CommitmentsScreen {
    CommitmentsScreen(
        asOf: monday, keepingRosterAt: places.roster, keepingRecordAt: places.record,
        keepingOneOffsAt: places.oneOffs)
}

@MainActor
@Test("a rhythm changed on a commitment handed as it was before a rename keeps the name it was renamed to")
func aRhythmChangedOnACommitmentHandedAsItWasBeforeARenameKeepsTheNameItWasRenamedTo() throws {
    let places = KeepingPlaces()
    let gym = Commitment(name: "Gym", schedule: .weekdays([.monday]), keptFrom: start)!
    #expect(try RosterStore(at: places.roster).add(gym))
    let screen = commitmentsScreen(at: places)

    let renaming = screen.change(
        gym, toName: "Strength", on: .weekdays([.monday]), keptFrom: start, under: nil)
    let rescheduling = screen.change(
        gym, toName: "Strength", on: .weekdays([.monday, .friday]), keptFrom: start, under: nil)

    #expect(renaming == nil)
    #expect(rescheduling == nil)
    #expect(screen.kept.map(\.name) == ["Strength"])
    #expect(screen.kept.map(\.rhythmInWords) == ["Mon, Fri"])
    #expect(try RosterStore(at: places.roster).roster.eras(of: gym).map(\.name) == ["Strength", "Strength"])
}
