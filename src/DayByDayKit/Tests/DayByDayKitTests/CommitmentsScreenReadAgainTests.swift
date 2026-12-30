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

private func daily(_ name: String) -> Commitment {
    Commitment(
        name: name,
        schedule: .weekdays([
            .monday, .tuesday, .wednesday, .thursday, .friday, .saturday, .sunday,
        ]), keptFrom: start)!
}

/// Whether what was read under `withObservationTracking` has been told to read again. The telling
/// comes on the thread that makes the change, here the test's own.
private final class Told: @unchecked Sendable {
    var toReadAgain = false
}

@MainActor
private func telling(_ read: () -> Void) -> Told {
    let told = Told()
    withObservationTracking(read) { told.toReadAgain = true }
    return told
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

@MainActor
@Test("what has read a commitments screen's lists or a look-back is told to read again once a commitment is renamed")
func whatHasReadAListOrALookBackIsToldToReadAgainOnceACommitmentIsRenamed() throws {
    let places = KeepingPlaces()
    let gym = daily("Gym")
    #expect(try RosterStore(at: places.roster).add(gym))
    let screen = commitmentsScreen(at: places)
    #expect(
        screen.sayDaysAway(
            named: "Holiday", from: keepingDate(2026, 9, 1), through: keepingDate(2026, 9, 2),
            over: [gym]) == nil)

    let keptRead = telling { _ = screen.kept }
    let daysAwayRead = telling { _ = screen.daysAway }
    let lookBackRead = telling { _ = screen.lookBack(at: gym) }
    #expect(
        screen.change(
            gym, toName: "Strength", on: Rhythm(gym.schedule), keptFrom: start, under: nil) == nil)

    #expect(keptRead.toReadAgain)
    #expect(daysAwayRead.toReadAgain)
    #expect(lookBackRead.toReadAgain)
    #expect(screen.kept.map(\.name) == ["Strength"])
    #expect(screen.daysAway.flatMap(\.commitments).map(\.name) == ["Strength"])
    #expect(screen.lookBack(at: gym)?.name == "Strength")
}

@MainActor
@Test("what has read a commitments screen's lists is told to read again when the screen is returned to after another renamed a commitment")
func whatHasReadAListIsToldToReadAgainWhenTheScreenIsReturnedToAfterAnotherRenamed() throws {
    let places = KeepingPlaces()
    let gym = daily("Gym")
    let run = daily("Run")
    let store = try RosterStore(at: places.roster)
    #expect(try store.add(gym))
    #expect(try store.add(run))
    #expect(try store.retire(run, keptUntil: keepingDate(2026, 8, 30)))
    let screen = commitmentsScreen(at: places)

    let keptRead = telling { _ = screen.kept }
    let stoppedRead = telling { _ = screen.stopped }
    let other = commitmentsScreen(at: places)
    #expect(
        other.change(
            gym, toName: "Strength", on: Rhythm(gym.schedule), keptFrom: start, under: nil) == nil)
    #expect(
        other.change(run, toName: "Laps", on: Rhythm(run.schedule), keptFrom: start, under: nil)
            == nil)
    screen.returnedTo()

    #expect(keptRead.toReadAgain)
    #expect(stoppedRead.toReadAgain)
    #expect(screen.kept.map(\.name) == ["Strength"])
    #expect(screen.stopped.map(\.name) == ["Laps"])
}
