import Foundation
import Observation
import Testing

@testable import DayByDayKit

/// A commitments screen come back to, its places changed by a day screen or by something else
/// since it was opened. Every place is a fresh temporary one.
private let monday = keepingDate(2026, 8, 31)
private let tuesday = keepingDate(2026, 9, 1)
private let notARosterOrHappenings = Data("not what anything here is written as".utf8)

private func daily(_ name: String) -> Commitment {
    Commitment(
        name: name,
        schedule: .weekdays([
            .monday, .tuesday, .wednesday, .thursday, .friday, .saturday, .sunday,
        ]), keptFrom: keepingDate(2026, 1, 1))!
}

private func happeningPlace(at places: KeepingPlaces) -> URL {
    DayScreen.happeningPlace(besideRecordAt: places.record)
}

@MainActor
private func commitmentsScreen(at places: KeepingPlaces) -> CommitmentsScreen {
    CommitmentsScreen(
        asOf: monday, keepingRosterAt: places.roster, keepingRecordAt: places.record,
        keepingOneOffsAt: places.oneOffs)
}

/// The row of the day `screen` shows that is named `name`.
@MainActor
private func row(_ name: String, of screen: DayScreen) throws -> DayView.Row {
    try #require(screen.dayView.rows.first { $0.name == name })
}

@MainActor
@Test("a commitments screen returned to lists and looks back on what has been kept since it was opened")
func aCommitmentsScreenReturnedToListsAndLooksBackOnWhatHasBeenKeptSinceItWasOpened() throws {
    let places = KeepingPlaces()
    let gym = daily("Gym")
    #expect(try RosterStore(at: places.roster).add(gym))
    #expect(try HappeningStore(at: happeningPlace(at: places)).add(Happening(name: "Kopfweh")!))
    let screen = commitmentsScreen(at: places)
    let day = keepingScreen(asOf: monday, at: places)
    let headache = try #require(screen.happenings.first)
    #expect(try #require(screen.lookBack(at: gym)).whole?.hasPrefix("0/") == true)

    try day.tick(try row("Gym", of: day))
    #expect(
        day.note(headache, at: nil, saying: "", asOf: Moment(on: monday, hour: 12, minute: 0)!)
            == nil)
    #expect(try RosterStore(at: places.roster).add(daily("Run")))
    screen.returnedTo()

    #expect(screen.kept.map(\.name) == ["Gym", "Run"])
    #expect(try #require(screen.lookBack(at: gym)).whole?.hasPrefix("1/") == true)
    #expect(try #require(screen.lookBack(at: headache)).occurrences.count == 1)
    #expect(screen.dayToKeepFrom == monday)
}

@MainActor
@Test("a commitments screen returned to goes on telling what it refused and asking what it asked")
func aCommitmentsScreenReturnedToGoesOnTellingWhatItRefusedAndAskingWhatItAsked() throws {
    let places = KeepingPlaces()
    let gym = daily("Gym")
    let run = daily("Run")
    let store = try RosterStore(at: places.roster)
    #expect(try store.add(gym))
    #expect(try store.add(run))
    let screen = commitmentsScreen(at: places)

    #expect(screen.makeHappening(named: " ") == .namesNothing)
    #expect(
        screen.sayDaysAway(named: "", from: tuesday, through: monday, over: [gym])
            == .lastDayBeforeFirstDay)
    let restore = try makeKeepingPlaceUnwritable(places.roster)
    defer { restore() }
    screen.askToStopKeeping(gym)
    #expect(screen.confirmStopKeeping() == .notKept)
    restore()
    screen.askToDelete(run)
    screen.nameTypedBack = "Ru"
    let day = keepingScreen(asOf: monday, at: places)
    try day.tick(try row("Gym", of: day))
    screen.returnedTo()

    #expect(screen.happeningRefusal == .namesNothing)
    #expect(screen.daysAwayRefusal == .lastDayBeforeFirstDay)
    #expect(screen.refusedChange == .stopping(gym, .notKept))
    #expect(screen.awaitingDeletion == run)
    #expect(screen.nameTypedBack == "Ru")

    screen.askToStopKeeping(gym)
    screen.returnedTo()
    #expect(screen.awaitingConfirmation == gym)
}

@MainActor
@Test("a commitments screen returned to where a place can no longer be read lists what it listed and writes nothing there")
func aCommitmentsScreenReturnedToWhereAPlaceCanNoLongerBeReadListsWhatItListedAndWritesNothingThere()
    throws
{
    let places = KeepingPlaces()
    let gym = daily("Gym")
    #expect(try RosterStore(at: places.roster).add(gym))
    #expect(try HappeningStore(at: happeningPlace(at: places)).add(Happening(name: "Kopfweh")!))
    let screen = commitmentsScreen(at: places)
    try notARosterOrHappenings.write(to: places.roster)
    try notARosterOrHappenings.write(to: happeningPlace(at: places))

    screen.returnedTo()
    #expect(screen.makeHappening(named: "Augenmigräne") == .notKept)
    screen.askToStopKeeping(gym)
    #expect(screen.confirmStopKeeping() == .notKept)

    #expect(screen.kept.map(\.name) == ["Gym"])
    #expect(screen.happenings.map(\.name) == ["Kopfweh"])
    #expect(screen.rosterState == .kept)
    #expect(try Data(contentsOf: places.roster) == notARosterOrHappenings)
    #expect(try Data(contentsOf: happeningPlace(at: places)) == notARosterOrHappenings)
    screen.shown(asOf: monday)
    #expect(screen.rosterState == .notKept)
    #expect(screen.happeningState == .notKept)
}

@MainActor
@Test("a commitments screen returned to does not start keeping a roster it was not keeping")
func aCommitmentsScreenReturnedToDoesNotStartKeepingARosterItWasNotKeeping() throws {
    let places = KeepingPlaces()
    try FileManager.default.createDirectory(
        at: places.roster.deletingLastPathComponent(), withIntermediateDirectories: true)
    try notARosterOrHappenings.write(to: places.roster)
    let screen = commitmentsScreen(at: places)
    try FileManager.default.removeItem(at: places.roster)
    #expect(try RosterStore(at: places.roster).add(daily("Gym")))

    screen.returnedTo()

    #expect(screen.rosterState == .notKept)
    #expect(screen.kept.isEmpty)
    screen.shown(asOf: monday)
    #expect(screen.rosterState == .kept)
    #expect(screen.kept.map(\.name) == ["Gym"])
}

@MainActor
@Test("a torn save is undone when a commitments screen is returned to")
func aTornSaveIsUndoneWhenACommitmentsScreenIsReturnedTo() throws {
    let places = KeepingPlaces()
    let gym = daily("Gym")
    let renamed = daily("Gym 🏋️")
    #expect(try RosterStore(at: places.roster).add(gym))
    let screen = commitmentsScreen(at: places)
    try RecordStore(at: places.record).add(Tick(renamed, on: monday)!)
    try SaveInProgress(carriedFrom: gym, to: renamed)
        .keep(at: SaveInProgress.place(besideRecordAt: places.record))

    screen.returnedTo()

    #expect(screen.kept.map(\.name) == ["Gym"])
    #expect(try #require(screen.lookBack(at: gym)).whole?.hasPrefix("1/") == true)
    #expect(
        !FileManager.default.fileExists(
            atPath: SaveInProgress.place(besideRecordAt: places.record).path))
    #expect(!screen.recordsBelongToNoCommitment)
}

@MainActor
@Test("a look-back asked for with a commitment read before a shift counts the shift")
func aLookBackAskedForWithACommitmentReadBeforeAShiftCountsTheShift() throws {
    let places = KeepingPlaces()
    let gym = Commitment(
        name: "Gym", schedule: .weekdays([.monday]), keptFrom: keepingDate(2026, 1, 1))!
    #expect(try RosterStore(at: places.roster).add(gym))
    let screen = commitmentsScreen(at: places)
    let day = keepingScreen(asOf: monday, at: places)
    let before = try #require(screen.kept.first)
    let dueBefore = try #require(screen.lookBack(at: before)?.whole).split(separator: "/")[1]

    try day.shift(try row("Gym", of: day), to: tuesday)
    screen.returnedTo()
    let asked = try #require(screen.lookBack(at: before))

    #expect(asked == screen.lookBack(at: try #require(screen.kept.first)))
    let dueAfter = try #require(asked.whole).split(separator: "/")[1]
    #expect(Int(dueAfter)! == Int(dueBefore)! - 1)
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
@Test("what reads a look-back on a commitments screen is told to read again when the screen is returned to")
func whatReadsALookBackIsToldToReadAgainWhenTheScreenIsReturnedTo() throws {
    let places = KeepingPlaces()
    let gym = daily("Gym")
    #expect(try RosterStore(at: places.roster).add(gym))
    #expect(try HappeningStore(at: happeningPlace(at: places)).add(Happening(name: "Kopfweh")!))
    let screen = commitmentsScreen(at: places)
    let day = keepingScreen(asOf: monday, at: places)
    let headache = try #require(screen.happenings.first)
    try day.tick(try row("Gym", of: day))
    #expect(
        day.note(headache, at: nil, saying: "", asOf: Moment(on: monday, hour: 12, minute: 0)!)
            == nil)

    let commitmentRead = telling { _ = screen.lookBack(at: gym) }
    let happeningRead = telling { _ = screen.lookBack(at: headache) }
    screen.returnedTo()

    #expect(commitmentRead.toReadAgain)
    #expect(happeningRead.toReadAgain)
}
