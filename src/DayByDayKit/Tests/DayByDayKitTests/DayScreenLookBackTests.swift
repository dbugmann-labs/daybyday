import Foundation
import Observation
import Testing

@testable import DayByDayKit

/// A day screen offering and opening a look-back from a commitment's row, and what the screens
/// over the same places then keep and say of one another. Every place is a fresh temporary one.
private let monday = keepingDate(2026, 8, 31)
private let sunday = keepingDate(2026, 8, 30)
private let tuesday = keepingDate(2026, 9, 1)
private let start = keepingDate(2026, 1, 1)
private let everyWeekday = Schedule.weekdays([
    .monday, .tuesday, .wednesday, .thursday, .friday, .saturday, .sunday,
])

private func daily(_ name: String, kind: Commitment.Kind = .tick) -> Commitment {
    Commitment(name: name, schedule: everyWeekday, keptFrom: start, kind: kind)!
}

/// The row of the day `screen` shows that is named `name`.
@MainActor
private func row(_ name: String, of screen: DayScreen) throws -> DayView.Row {
    try #require(screen.dayView.rows.first { $0.name == name })
}

/// Every file under the directory holding `places`, by path.
private func content(of places: KeepingPlaces) throws -> [String: Data] {
    let base = places.record.deletingLastPathComponent().deletingLastPathComponent()
    var content: [String: Data] = [:]
    for path in try FileManager.default.subpathsOfDirectory(atPath: base.path) {
        var isDirectory: ObjCBool = false
        let file = base.appendingPathComponent(path)
        if FileManager.default.fileExists(atPath: file.path, isDirectory: &isDirectory),
            !isDirectory.boolValue
        {
            content[path] = try Data(contentsOf: file)
        }
    }
    return content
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
@Test("a day screen offers a look-back from every row, whatever the row says and whichever day it is on")
func aDayScreenOffersALookBackFromEveryRowWhateverItSaysAndWhicheverDayItIsOn() throws {
    let places = KeepingPlaces()
    let screen = keepingScreen(
        of: [
            daily("Gym"),
            daily("Weight", kind: .number(range: nil)),
            daily("Journal", kind: .note),
            daily("Protein", kind: .total(target: Commitment.Target(120)!)),
            Commitment(name: "Run", schedule: .weekdays([.monday]), keptFrom: start)!,
            Commitment(
                name: "Yuno", schedule: .weeklyQuota(WeeklyQuota(timesPerWeek: 2)!), keptFrom: start)!,
            keepingEveryNDays("Nails", 4, from: keepingDate(2026, 8, 25)),
        ], asOf: monday, at: places)
    try screen.tick(try row("Gym", of: screen))
    try screen.decline(try row("Weight", of: screen), reason: "Away")
    try screen.enter("30", on: try row("Protein", of: screen))
    try screen.shift(try row("Run", of: screen), to: tuesday)
    #expect(try row("Gym", of: screen).isKept)
    #expect(try row("Weight", of: screen).declineReason == "Away")
    let before = try content(of: places)

    #expect(screen.dayView.rows.count == 7)
    #expect(screen.dayView.rows.allSatisfy { screen.offersLookBack(for: $0) })
    #expect(try row("Run", of: screen).rhythmInWords == "to Tue 1 Sep")
    #expect(try row("Nails", of: screen).rhythmInWords == "since Sat 29 Aug")

    screen.showDay(sunday)
    #expect(!screen.dayView.rows.isEmpty)
    #expect(screen.dayView.rows.allSatisfy { screen.offersLookBack(for: $0) })
    screen.showDay(tuesday)
    #expect(try row("Run", of: screen).rhythmInWords == "from Mon 31 Aug")
    #expect(screen.dayView.rows.allSatisfy { screen.offersLookBack(for: $0) })
    #expect(try content(of: places) == before)
}

@MainActor
@Test("a day screen offers and opens no look-back where it is not keeping its record, nor from a row of a day either side")
func aDayScreenOffersAndOpensNoLookBackWithoutARecordNorFromARowEitherSide() throws {
    let places = KeepingPlaces()
    try FileManager.default.createDirectory(
        at: places.record.deletingLastPathComponent(), withIntermediateDirectories: true)
    try Data("not what a record is written as".utf8).write(to: places.record)
    let screen = keepingScreen(of: [daily("Gym")], asOf: monday, at: places)
    let gym = try row("Gym", of: screen)

    #expect(screen.dayView.rows.count == 1)
    #expect(!screen.offersLookBack(for: gym))
    #expect(screen.lookBackPage(for: gym) == nil)

    let run = Commitment(name: "Run", schedule: .weekdays([.tuesday]), keptFrom: start)!
    let other = keepingScreen(of: [run], asOf: monday, at: KeepingPlaces())
    let tomorrows = try #require(other.nextDayView?.rows.first { $0.name == "Run" })

    #expect(!other.offersLookBack(for: tomorrows))
    #expect(other.lookBackPage(for: tomorrows) == nil)
}

@MainActor
private func commitmentsScreen(at places: KeepingPlaces) -> CommitmentsScreen {
    CommitmentsScreen(
        asOf: monday, keepingRosterAt: places.roster, keepingRecordAt: places.record,
        keepingOneOffsAt: places.oneOffs)
}

@MainActor
@Test("a look-back opened from a past day's row, and from a row of a day to come, is the look-back of today")
func aLookBackOpenedFromAPastOrAComingDaysRowIsTheLookBackOfToday() throws {
    let places = KeepingPlaces()
    let screen = keepingScreen(of: [daily("Gym")], asOf: monday, at: places)
    try screen.tick(try row("Gym", of: screen))
    let augustThird = keepingDate(2026, 8, 3)
    screen.showDay(augustThird)

    let page = try #require(screen.lookBackPage(for: try row("Gym", of: screen)))

    let asked = commitmentsScreen(at: places)
    let kept = try #require(asked.kept.first)
    let todays = try #require(asked.lookBack(at: kept))
    #expect(page.screen.lookBack(at: page.commitment) == todays)
    #expect(todays.whole == "1/243")
    #expect(screen.weekStrip.first { $0.isShown }?.date == augustThird)

    screen.showDay(keepingDate(2026, 9, 2))
    let coming = try #require(screen.lookBackPage(for: try row("Gym", of: screen)))
    #expect(coming.screen.lookBack(at: coming.commitment) == todays)
}

@MainActor
@Test("a look-back opened from a past day's row says a commitment renamed and stopped since as it now is")
func aLookBackOpenedFromAPastDaysRowSaysACommitmentRenamedAndStoppedSinceAsItNowIs() throws {
    let places = KeepingPlaces()
    let gym = Commitment(name: "Gym", schedule: .weekdays([.monday]), keptFrom: start)!
    let screen = keepingScreen(of: [gym], asOf: monday, at: places)
    let other = commitmentsScreen(at: places)
    #expect(
        other.change(
            gym, toName: "Strength", on: Rhythm(gym.schedule), keptFrom: start, under: nil) == nil)
    other.askToStopKeeping(gym)
    #expect(other.confirmStopKeeping() == nil)
    screen.returnedTo()
    screen.showDay(keepingDate(2026, 8, 24))

    let page = try #require(screen.lookBackPage(for: try row("Strength", of: screen)))
    let said = try #require(page.screen.lookBack(at: page.commitment))

    #expect(said.name == "Strength")
    #expect(said.keptFromInWords == "1 January 2026")
    #expect(said.keptUntilInWords == "30 August 2026")
}

@MainActor
@Test("a commitment changed on a look-back opened from a row is kept at the day screen's places and in its copy")
func aCommitmentChangedOnALookBackOpenedFromARowIsKeptAtTheDayScreensPlacesAndInItsCopy() throws {
    let places = KeepingPlaces()
    let gym = daily("Gym")
    let copyPlace = CopyPlace(
        at: places.copyPlace, keepingRecordAt: places.record, keepingRosterAt: places.roster,
        keepingOneOffsAt: places.oneOffs,
        asking: { Moment(on: monday, hour: 12, minute: 0) })
    let screen = keepingScreen(of: [gym], asOf: monday, at: places, copyingTo: copyPlace)
    try FileManager.default.createDirectory(at: places.copyFolder, withIntermediateDirectories: true)
    copyPlace.set(to: places.copyFolder)

    let page = try #require(screen.lookBackPage(for: try row("Gym", of: screen)))
    let refusal = page.screen.change(
        page.commitment, toName: "Strength", on: Rhythm(gym.schedule), keptFrom: start, under: nil)

    #expect(refusal == nil)
    #expect(try RosterStore(at: places.roster).roster.commitments.map(\.name) == ["Strength"])
    let file = places.copyFolder.appendingPathComponent("DayByDay.daybyday")
    let copy = try #require(
        JSONDecoder().decode(CopyDocument.self, from: Data(contentsOf: file)).formCopy())
    #expect(copy.roster.commitments.map(\.name) == ["Strength"])
}

@MainActor
@Test("a commitment renamed on a look-back opened from its row is said by its new name there, on the day and on a commitments screen")
func aCommitmentRenamedOnALookBackFromItsRowIsSaidByItsNewNameEverywhere() throws {
    let places = KeepingPlaces()
    let gym = daily("Gym")
    let screen = keepingScreen(of: [gym], asOf: monday, at: places)
    let lists = commitmentsScreen(at: places)
    try screen.tick(try row("Gym", of: screen))
    let page = try #require(screen.lookBackPage(for: try row("Gym", of: screen)))

    #expect(
        page.screen.change(
            page.commitment, toName: "Strength", on: Rhythm(gym.schedule), keptFrom: start,
            under: nil) == nil)
    screen.returnedTo()
    lists.returnedTo()

    let said = try #require(page.screen.lookBack(at: page.commitment))
    #expect(said.name == "Strength")
    #expect(said.whole == "1/243")
    #expect(screen.dayView.rows.map(\.name) == ["Strength"])
    #expect(screen.dayView.rows.map(\.isKept) == [true])
    #expect(lists.kept.map(\.name) == ["Strength"])
}

@MainActor
@Test("what has read a day screen's day view is told to read it again when the screen is returned to after a rename")
func whatHasReadTheDayViewIsToldToReadItAgainWhenTheScreenIsReturnedToAfterARename() throws {
    let places = KeepingPlaces()
    let gym = daily("Gym")
    let screen = keepingScreen(of: [gym], asOf: monday, at: places)
    let page = try #require(screen.lookBackPage(for: try row("Gym", of: screen)))
    #expect(
        page.screen.change(
            page.commitment, toName: "Strength", on: Rhythm(gym.schedule), keptFrom: start,
            under: nil) == nil)

    var read: DayView?
    let dayViewRead = telling { read = screen.dayView }
    screen.returnedTo()

    #expect(dayViewRead.toReadAgain)
    #expect(screen.dayView == read)
}

@MainActor
@Test("changes made in turn on a look-back opened from a row, on its day screen and on a commitments screen all stand, none of the three returned to")
func changesMadeInTurnOnTheThreeScreensAllStandNoneReturnedTo() throws {
    let places = KeepingPlaces()
    let gym = Commitment(name: "Gym", schedule: .weekdays([.monday]), keptFrom: start)!
    let run = Commitment(name: "Run", schedule: .weekdays([.monday]), keptFrom: start)!
    let screen = keepingScreen(of: [gym, run], asOf: monday, at: places)
    let lists = commitmentsScreen(at: places)
    let page = try #require(screen.lookBackPage(for: try row("Gym", of: screen)))

    #expect(
        page.screen.change(
            page.commitment, toName: "Strength", on: Rhythm(gym.schedule), keptFrom: start,
            under: nil) == nil)
    try screen.tick(try row("Gym", of: screen))
    try screen.shift(try row("Run", of: screen), to: tuesday)
    // Asked here as well as at the end: the last change below says the name again, which would
    // hide a day screen that had just written the old one back.
    #expect(try RosterStore(at: places.roster).roster.commitments.map(\.name) == ["Strength", "Run"])
    #expect(
        lists.define(
            name: "Swim", on: Rhythm(everyWeekday), keptFrom: start, under: nil) == nil)
    #expect(
        page.screen.change(
            page.commitment, toName: "Strength", on: Rhythm(gym.schedule), keptFrom: start,
            under: "Sport") == nil)

    let roster = try RosterStore(at: places.roster).roster
    #expect(roster.groups.flatMap(\.commitments).map(\.name) == ["Strength", "Run", "Swim"])
    #expect(roster.groups.first { $0.category == "Sport" }?.commitments.map(\.name) == ["Strength"])
    let heldRun = try #require(roster.commitments.first { $0.name == "Run" })
    #expect(!heldRun.isDue(on: monday))
    #expect(heldRun.isDue(on: tuesday))
    let strength = try #require(roster.commitments.first { $0.name == "Strength" })
    #expect(try RecordStore(at: places.record).history.isKept(strength, on: monday))
}

@MainActor
@Test("a look-back opened from a row stands for a commitment stopped on a commitments screen, and says the day it was kept until")
func aLookBackOpenedFromARowStandsForACommitmentStoppedOnACommitmentsScreen() throws {
    let places = KeepingPlaces()
    let gym = Commitment(name: "Gym", schedule: .weekdays([.monday]), keptFrom: start)!
    let screen = keepingScreen(of: [gym], asOf: monday, at: places)
    let lists = commitmentsScreen(at: places)
    let page = try #require(screen.lookBackPage(for: try row("Gym", of: screen)))
    #expect(try #require(page.screen.lookBack(at: page.commitment)).keptUntilInWords == nil)

    lists.askToStopKeeping(gym)
    #expect(lists.confirmStopKeeping() == nil)
    page.screen.returnedTo()

    let said = try #require(page.screen.lookBack(at: page.commitment))
    #expect(said.keptUntilInWords == "30 August 2026")
}

@MainActor
@Test("a commitment deleted on a commitments screen has no look-back left, and a change asked of it brings nothing back")
func aCommitmentDeletedOnACommitmentsScreenHasNoLookBackLeft() throws {
    let places = KeepingPlaces()
    let gym = daily("Gym")
    let screen = keepingScreen(of: [gym, daily("Run")], asOf: monday, at: places)
    let lists = commitmentsScreen(at: places)
    try screen.tick(try row("Gym", of: screen))
    let gymPage = try #require(screen.lookBackPage(for: try row("Gym", of: screen)))
    let runPage = try #require(screen.lookBackPage(for: try row("Run", of: screen)))

    lists.askToDelete(gym)
    lists.nameTypedBack = "Gym"
    #expect(lists.confirmDeleting() == nil)
    _ = gymPage.screen.change(
        gymPage.commitment, toName: "Strength", on: Rhythm(gym.schedule), keptFrom: start,
        under: nil)
    screen.returnedTo()
    lists.returnedTo()
    gymPage.screen.returnedTo()
    runPage.screen.returnedTo()

    #expect(try RosterStore(at: places.roster).roster.commitments.map(\.name) == ["Run"])
    #expect(try RecordStore(at: places.record).history.datesRecorded(for: gym).isEmpty)
    #expect(gymPage.screen.lookBack(at: gymPage.commitment) == nil)
    #expect(runPage.screen.lookBack(at: runPage.commitment) != nil)
}

@MainActor
@Test("after a restore, a look-back opened from a row is answered for a commitment the restored copy holds and for no other")
func afterARestoreALookBackFromARowIsAnsweredOnlyForWhatTheCopyHolds() throws {
    let places = KeepingPlaces()
    let screen = keepingScreen(of: [daily("Gym")], asOf: monday, at: places)
    let lists = commitmentsScreen(at: places)
    try FileManager.default.createDirectory(at: places.copyFolder, withIntermediateDirectories: true)
    let file = try lists.makeACopy(
        asOf: Moment(on: monday, hour: 12, minute: 0)!, writingInto: places.copyFolder
    ).get()
    #expect(lists.define(name: "Swim", on: Rhythm(everyWeekday), keptFrom: start, under: nil) == nil)
    screen.returnedTo()
    let gymPage = try #require(screen.lookBackPage(for: try row("Gym", of: screen)))
    let swimPage = try #require(screen.lookBackPage(for: try row("Swim", of: screen)))

    #expect(lists.askToRestore(from: file) == nil)
    #expect(lists.confirmRestoring() == nil)
    screen.returnedTo(from: lists)
    gymPage.screen.returnedTo()
    swimPage.screen.returnedTo()

    #expect(gymPage.screen.lookBack(at: gymPage.commitment) != nil)
    #expect(swimPage.screen.lookBack(at: swimPage.commitment) == nil)
    #expect(screen.dayView.rows.map(\.name) == ["Gym"])
}
