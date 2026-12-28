import Foundation
import Testing

@testable import DayByDayKit

/// A day screen left open while a commitments screen changes its places, and the app shown again
/// to it. Every place is a fresh temporary one.
private let monday = keepingDate(2026, 8, 31)
private let sunday = keepingDate(2026, 8, 30)
private let saturday = keepingDate(2026, 8, 29)
private let tuesday = keepingDate(2026, 9, 1)
private let wednesday = keepingDate(2026, 9, 2)
private let everyDay: Schedule = .weekdays([
    .monday, .tuesday, .wednesday, .thursday, .friday, .saturday, .sunday,
])

private func daily(_ name: String, kind: Commitment.Kind = .tick) -> Commitment {
    Commitment(name: name, schedule: everyDay, keptFrom: keepingDate(2026, 1, 1), kind: kind)!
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
@Test("a tick and a shift made on a day screen bring back no deleted commitment's record and lose no commitment defined since")
func aTickAndAShiftMadeOnADayScreenBringBackNoDeletedCommitmentsRecordAndLoseNoCommitmentDefinedSince()
    throws
{
    let places = KeepingPlaces()
    let gym = daily("Gym")
    let journaling = daily("Journaling")
    let run = Commitment(
        name: "Run", schedule: .weekdays([.monday]), keptFrom: keepingDate(2026, 1, 1))!
    let day = keepingScreen(of: [gym, journaling, run], asOf: monday, at: places)
    try day.tick(try row("Gym", of: day))
    let commitments = commitmentsScreen(at: places)
    commitments.askToDelete(gym)
    commitments.nameTypedBack = "Gym"
    #expect(commitments.confirmDeleting() == nil)
    #expect(
        commitments.define(
            name: "Swim", on: .weekdays([.monday]), keptFrom: monday, under: nil) == nil)

    try day.tick(try row("Journaling", of: day))
    try day.shift(try row("Run", of: day), to: tuesday)

    let roster = try RosterStore(at: places.roster).roster
    #expect(roster.commitments.map(\.name) == ["Journaling", "Run", "Swim"])
    #expect(roster.commitments[1].shifts == [monday: tuesday])
    let history = try RecordStore(at: places.record).history
    #expect(history.holdsRecord(of: journaling, on: monday))
    #expect(!history.holdsRecord(of: gym, on: monday))
}

@MainActor
@Test("an occurrence noted on a day screen loses no happening made since the screen was opened")
func anOccurrenceNotedOnADayScreenLosesNoHappeningMadeSinceTheScreenWasOpened() throws {
    let places = KeepingPlaces()
    #expect(try HappeningStore(at: happeningPlace(at: places)).add(Happening(name: "Kopfweh")!))
    let day = keepingScreen(asOf: monday, at: places)
    let headache = try #require(day.happenings.first)
    #expect(commitmentsScreen(at: places).makeHappening(named: "Augenmigräne") == nil)

    #expect(
        day.note(headache, at: nil, saying: "", asOf: Moment(on: monday, hour: 12, minute: 0)!)
            == nil)

    let kept = try HappeningStore(at: happeningPlace(at: places)).happenings
    #expect(kept.all.map(\.name) == ["Kopfweh", "Augenmigräne"])
    #expect(kept.occurrences == [Occurrence(of: headache, on: monday, at: nil, saying: nil)])
}

@MainActor
@Test("the app shown again on a later day with nothing open is to stand on the day, on that day")
func theAppShownAgainOnALaterDayWithNothingOpenIsToStandOnTheDayOnThatDay() {
    let day = keepingScreen(of: [daily("Journaling")], asOf: monday, at: KeepingPlaces())
    day.showPreviousDay()
    day.showPreviousDay()

    let standsOnTheDay = day.shown(asOf: wednesday)

    #expect(standsOnTheDay)
    #expect(day.dayPickerReach.opensOn == wednesday)
    #expect(!day.offersGoingBackToToday)
}

@MainActor
@Test("the app shown again on the same day or an earlier one is to stand where it was")
func theAppShownAgainOnTheSameDayOrAnEarlierOneIsToStandWhereItWas() {
    let day = keepingScreen(of: [daily("Journaling")], asOf: monday, at: KeepingPlaces())
    day.showPreviousDay()
    day.showPreviousDay()

    #expect(!day.shown(asOf: monday))
    #expect(day.dayPickerReach.opensOn == saturday)
    #expect(!day.shown(asOf: sunday))
    #expect(day.dayPickerReach.opensOn == saturday)
}

@MainActor
@Test("the app shown again on a later day with something open over the day stays on that day, and what is entered is kept on it")
func theAppShownAgainOnALaterDayWithSomethingOpenOverTheDayStaysOnThatDayAndWhatIsEnteredIsKeptOnIt()
    throws
{
    let places = KeepingPlaces()
    let weight = daily("Weight", kind: .number(range: nil))
    let day = keepingScreen(of: [weight], asOf: monday, at: places)
    let held = try row("Weight", of: day)

    #expect(!day.shown(asOf: tuesday, with: .overTheDay))
    try day.enter("70.5", on: held)

    #expect(day.dayPickerReach.opensOn == monday)
    #expect(day.offersGoingBackToToday)
    let history = try RecordStore(at: places.record).history
    #expect(history.number(for: weight, on: monday) == 70.5)
    #expect(history.number(for: weight, on: tuesday) == nil)
    #expect(!day.shown(asOf: tuesday))
    #expect(day.dayPickerReach.opensOn == monday)
}

@MainActor
@Test("the app shown again on a later day with something open over another page shows that day behind it")
func theAppShownAgainOnALaterDayWithSomethingOpenOverAnotherPageShowsThatDayBehindIt() {
    let day = keepingScreen(of: [daily("Journaling")], asOf: monday, at: KeepingPlaces())
    day.showPreviousDay()

    #expect(!day.shown(asOf: wednesday, with: .overAnotherPage))

    #expect(day.dayPickerReach.opensOn == wednesday)
    #expect(!day.offersGoingBackToToday)
}

/// No scenario of its own: a record put back after a refusal must be the one the place holds, or
/// it brings back what has been deleted since the day screen read it. Taking back the tick of a
/// waiting row writes the record and then the roster, and puts the record back when the second
/// write is refused.
@MainActor
@Test("a take-back refused at the roster place brings back no record of a commitment deleted since")
func aTakeBackRefusedAtTheRosterPlaceBringsBackNoRecordOfACommitmentDeletedSince() throws {
    let places = KeepingPlaces()
    let thursday = keepingDate(2026, 9, 10)
    let lenses = keepingLenses()
    let gym = daily("Gym")
    let day = keepingScreen(of: [lenses, gym], asOf: thursday, at: places)
    try day.tick(try row("Gym", of: day))
    try day.tick(try row("Contact lenses", of: day))
    let commitments = CommitmentsScreen(
        asOf: thursday, keepingRosterAt: places.roster, keepingRecordAt: places.record,
        keepingOneOffsAt: places.oneOffs)
    commitments.askToDelete(gym)
    commitments.nameTypedBack = "Gym"
    #expect(commitments.confirmDeleting() == nil)
    let restore = try makeKeepingPlaceUnwritable(places.roster)
    defer { restore() }
    let ticked = try row("Contact lenses", of: day)
    #expect(ticked.isKept)

    #expect(throws: (any Error).self) { try day.tick(ticked) }

    let history = try RecordStore(at: places.record).history
    #expect(!history.holdsRecord(of: gym, on: thursday))
    #expect(history.holdsRecord(of: lenses, on: thursday))
}
