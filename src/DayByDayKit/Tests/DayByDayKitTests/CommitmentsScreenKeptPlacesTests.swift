import Foundation
import Testing

@testable import DayByDayKit

/// A commitments screen and a day screen open at the same places, each place a fresh temporary
/// one. What a change on one must leave standing when the other then makes a change.
private let monday = keepingDate(2026, 8, 31)
private let sunday = keepingDate(2026, 8, 30)
private let tuesday = keepingDate(2026, 9, 1)

private func daily(_ name: String) -> Commitment {
    Commitment(
        name: name,
        schedule: .weekdays([
            .monday, .tuesday, .wednesday, .thursday, .friday, .saturday, .sunday,
        ]), keptFrom: keepingDate(2026, 1, 1))!
}

private func onMondays(_ name: String) -> Commitment {
    Commitment(name: name, schedule: .weekdays([.monday]), keptFrom: keepingDate(2026, 1, 1))!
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

private func history(at places: KeepingPlaces) throws -> History {
    try RecordStore(at: places.record).history
}

private func roster(at places: KeepingPlaces) throws -> Roster {
    try RosterStore(at: places.roster).roster
}

@MainActor
@Test("a commitment changed on a commitments screen keeps a shift made on a day screen since that screen was opened")
func aCommitmentChangedOnACommitmentsScreenKeepsAShiftMadeOnADayScreenSinceThatScreenWasOpened()
    throws
{
    let places = KeepingPlaces()
    let gym = onMondays("Gym")
    let day = keepingScreen(of: [gym], asOf: monday, at: places)
    let screen = commitmentsScreen(at: places)

    try day.shift(try row("Gym", of: day), to: tuesday)
    let refusal = screen.change(
        gym, toName: "Gym 🏋️", on: .weekdays([.monday]), keptFrom: gym.keptFrom, under: "Body")

    #expect(refusal == nil)
    let kept = try roster(at: places).commitments
    #expect(kept.map(\.name) == ["Gym 🏋️"])
    #expect(kept.first?.shifts == [monday: tuesday])
}

@MainActor
@Test("a commitment ticked on a day screen and then stopped on a commitments screen opened before the tick is still due that day")
func aCommitmentTickedOnADayScreenAndThenStoppedOnACommitmentsScreenOpenedBeforeTheTickIsStillDueThatDay()
    throws
{
    let places = KeepingPlaces()
    let gym = daily("Gym")
    let day = keepingScreen(of: [gym], asOf: monday, at: places)
    let screen = commitmentsScreen(at: places)

    try day.tick(try row("Gym", of: day))
    screen.askToStopKeeping(gym)
    #expect(screen.confirmStopKeeping() == nil)

    let kept = try roster(at: places)
    #expect(kept.commitments(on: monday).map(\.name) == ["Gym"])
    #expect(kept.commitments(on: tuesday).isEmpty)
}

@MainActor
@Test("a commitment deleted on a commitments screen takes no other commitment's tick made since that screen was opened")
func aCommitmentDeletedOnACommitmentsScreenTakesNoOtherCommitmentsTickMadeSinceThatScreenWasOpened()
    throws
{
    let places = KeepingPlaces()
    let gym = daily("Gym")
    let run = daily("Run")
    let day = keepingScreen(of: [gym, run], asOf: monday, at: places)
    try day.tick(try row("Gym", of: day))
    let screen = commitmentsScreen(at: places)

    try day.tick(try row("Run", of: day))
    screen.askToDelete(gym)
    screen.nameTypedBack = "Gym"
    #expect(screen.confirmDeleting() == nil)

    let kept = try history(at: places)
    #expect(kept.holdsRecord(of: run, on: monday))
    #expect(!kept.holdsRecord(of: gym, on: monday))
}

@MainActor
@Test("a deletion a commitments screen takes back leaves a tick made on a day screen since that screen was opened")
func aDeletionACommitmentsScreenTakesBackLeavesATickMadeOnADayScreenSinceThatScreenWasOpened()
    throws
{
    let places = KeepingPlaces()
    let gym = daily("Gym")
    let run = daily("Run")
    let day = keepingScreen(of: [gym, run], asOf: monday, at: places)
    try day.tick(try row("Gym", of: day))
    let screen = commitmentsScreen(at: places)
    try day.tick(try row("Run", of: day))
    let restore = try makeKeepingPlaceUnwritable(places.roster)
    defer { restore() }

    screen.askToDelete(gym)
    screen.nameTypedBack = "Gym"
    #expect(screen.confirmDeleting() == .notKept)

    let kept = try history(at: places)
    #expect(kept.holdsRecord(of: gym, on: monday))
    #expect(kept.holdsRecord(of: run, on: monday))
}

@MainActor
@Test("days away are refused over a day recorded on a day screen since the commitments screen was opened")
func daysAwayAreRefusedOverADayRecordedOnADayScreenSinceTheCommitmentsScreenWasOpened() throws {
    let places = KeepingPlaces()
    let gym = daily("Gym")
    let day = keepingScreen(of: [gym], asOf: monday, at: places)
    let screen = commitmentsScreen(at: places)

    day.showPreviousDay()
    try day.tick(try row("Gym", of: day))
    let refusal = screen.sayDaysAway(named: "", from: sunday, through: monday, over: [gym])

    #expect(refusal == .recordOnDaysAway(gym, sunday))
    #expect(try roster(at: places).daysAway.isEmpty)
}

@MainActor
@Test("a happening made on a commitments screen loses no occurrence noted on a day screen since that screen was opened")
func aHappeningMadeOnACommitmentsScreenLosesNoOccurrenceNotedOnADayScreenSinceThatScreenWasOpened()
    throws
{
    let places = KeepingPlaces()
    let screen = commitmentsScreen(at: places)
    #expect(screen.makeHappening(named: "Kopfweh") == nil)
    let day = keepingScreen(asOf: monday, at: places)
    let headache = try #require(day.happenings.first)
    let time = try #require(TimeOfDay(hour: 9, minute: 10))
    #expect(day.note(headache, at: time, saying: "", asOf: Moment(on: monday, hour: 12, minute: 0)!) == nil)

    #expect(screen.makeHappening(named: "Augenmigräne") == nil)

    let kept = try HappeningStore(at: DayScreen.happeningPlace(besideRecordAt: places.record))
        .happenings
    #expect(kept.all.map(\.name) == ["Kopfweh", "Augenmigräne"])
    #expect(kept.occurrences == [Occurrence(of: headache, on: monday, at: time, saying: nil)])
}
