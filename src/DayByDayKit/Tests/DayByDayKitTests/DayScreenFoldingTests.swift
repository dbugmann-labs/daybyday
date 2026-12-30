import Foundation
import Testing

@testable import DayByDayKit

/// Which groups of its today a day screen folds, and when. Every place is a fresh temporary one.
private let everyDay: Schedule = .weekdays([
    .monday, .tuesday, .wednesday, .thursday, .friday, .saturday, .sunday,
])

private let thursday = keepingDate(2026, 10, 8)

private func commitment(
    _ name: String, on schedule: Schedule = everyDay,
    from keptFrom: CalendarDate = keepingDate(2026, 1, 1), kind: Commitment.Kind = .tick
) -> Commitment {
    Commitment(name: name, schedule: schedule, keptFrom: keptFrom, kind: kind)!
}

private func timesAWeek(_ times: Int) -> Schedule {
    .weeklyQuota(WeeklyQuota(timesPerWeek: times)!)
}

/// Keeps `commitment` under `category` at the roster place of `places`.
private func put(_ commitment: Commitment, under category: String?, at places: KeepingPlaces) throws {
    try RosterStore(at: places.roster).add(commitment, under: category)
}

/// The group of `view` under `category`.
private func group(_ category: String?, of view: DayView) throws -> DayView.Group {
    try #require(view.groups.first { $0.category == category })
}

/// What `screen` answers for each group of the day it shows, by category.
@MainActor
private func foldings(of screen: DayScreen) -> [String?: DayScreen.Folding] {
    Dictionary(
        uniqueKeysWithValues: screen.dayView.groups.map { ($0.category, screen.folding(of: $0)) })
}

/// The words of the row of `screen`'s day view named `name`.
@MainActor
private func words(_ name: String, of screen: DayScreen) throws -> String {
    try #require(screen.dayView.rows.first { $0.name == name }).rhythmInWords
}

@MainActor
@Test("a group is finished where every row is kept, declined, moved to another day or of a weekly quota already reached")
func aGroupIsFinishedWhereEveryRowIsKeptDeclinedMovedToAnotherDayOrOfAWeeklyQuotaAlreadyReached()
    throws
{
    let places = KeepingPlaces()
    let gym = commitment("Gym")
    let run = commitment("Run", on: .weekdays([.monday, .thursday]))
    let stretch = commitment("Stretch")
    let weight = commitment(
        "Weight", kind: .number(range: Commitment.Range(lowest: 40, highest: 150)!))
    let pulse = commitment("Pulse", kind: .number(range: nil))
    let protein = commitment("Protein", kind: .total(target: Commitment.Target(120)!))
    let water = commitment("Water", kind: .total(target: Commitment.Target(8)!))
    let journal = commitment("Journal", kind: .note)
    let yuno = commitment("Yuno", on: timesAWeek(3))
    let swim = commitment("Swim", on: timesAWeek(5))
    try put(gym, under: "Sport", at: places)
    try put(run, under: "Sport", at: places)
    try put(stretch, under: "Rest", at: places)
    for body in [weight, pulse, protein, water] {
        try put(body, under: "Body", at: places)
    }
    try put(journal, under: "Evening", at: places)
    try put(yuno, under: "Habits", at: places)
    try put(swim, under: "Pool", at: places)
    try RosterStore(at: places.roster).shift(run, from: thursday, to: keepingDate(2026, 10, 9))
    let record = try RecordStore(at: places.record)
    try record.add(Tick(gym, on: thursday)!)
    try record.add(Decline(for: stretch, on: thursday, reason: "Sore")!)
    try record.add(Number(70.5, for: weight, on: thursday)!)
    try record.add(Number(60, for: pulse, on: thursday)!)
    try record.add(Addition(120, for: protein, on: thursday)!)
    try record.add(Addition(9, for: water, on: thursday)!)
    try record.add(Note("Calm", for: journal, on: thursday)!)
    for day in [5, 6, 7] {
        try record.add(Tick(yuno, on: keepingDate(2026, 10, day))!)
    }
    try record.add(Tick(swim, on: thursday)!)

    let day = keepingScreen(asOf: thursday, at: places)

    #expect(
        foldings(of: day) == [
            "Sport": .folded, "Rest": .folded, "Body": .folded, "Evening": .folded,
            "Habits": .folded, "Pool": .folded,
        ])
    #expect(try words("Yuno", of: day) == "3/3x a week")
    #expect(try words("Swim", of: day) == "1/5x a week")

    let saturdayPlaces = KeepingPlaces()
    let saturday = keepingDate(2026, 10, 10)
    try put(commitment("Dance", on: timesAWeek(1), from: saturday), under: "Fun", at: saturdayPlaces)
    let onSaturday = keepingScreen(asOf: saturday, at: saturdayPlaces)

    #expect(foldings(of: onSaturday) == ["Fun": .folded])
    #expect(try words("Dance", of: onSaturday) == "0/0x a week")
}

@MainActor
@Test("a group with one row left to do is not finished, whatever is left")
func aGroupWithOneRowLeftToDoIsNotFinishedWhateverIsLeft() throws {
    let places = KeepingPlaces()
    let tuesdayTheTwentySecond = keepingDate(2026, 9, 22)
    let gym = commitment("Gym")
    let weight = commitment("Weight", kind: .number(range: nil))
    let journal = commitment("Journal", kind: .note)
    let protein = commitment("Protein", kind: .total(target: Commitment.Target(120)!))
    let yuno = commitment("Yuno", on: timesAWeek(3))
    let lenses = keepingEveryNDays("Contact lenses", 14, from: tuesdayTheTwentySecond)
    let run = commitment("Run", on: .weekdays([.monday, .wednesday]))
    let categories = ["Sport", "Body", "Evening", "Food", "Habits", "Eyes", "Outside"]
    let left = [gym, weight, journal, protein, yuno, lenses, run]
    var companions: [Commitment] = []
    for (category, leftToDo) in zip(categories, left) {
        let companion = commitment("Done under \(category)")
        companions.append(companion)
        try put(companion, under: category, at: places)
        try put(leftToDo, under: category, at: places)
    }
    try RosterStore(at: places.roster).shift(run, from: keepingDate(2026, 10, 7), to: thursday)
    let record = try RecordStore(at: places.record)
    for companion in companions {
        try record.add(Tick(companion, on: thursday)!)
    }
    try record.add(Addition(30, for: protein, on: thursday)!)
    for day in [5, 6] {
        try record.add(Tick(yuno, on: keepingDate(2026, 10, day))!)
    }

    let day = keepingScreen(asOf: thursday, at: places)

    #expect(day.dayView.groups.map(\.rows.count) == Array(repeating: 2, count: 7))
    #expect(try words("Contact lenses", of: day) == "since Tue 6 Oct")
    #expect(
        foldings(of: day)
            == Dictionary(uniqueKeysWithValues: categories.map { ($0, .notOffered) }))

    let unread = KeepingPlaces()
    try FileManager.default.createDirectory(
        at: unread.record.deletingLastPathComponent(), withIntermediateDirectories: true)
    try Data("not a record".utf8).write(to: unread.record)
    let other = DayScreen(
        startingFrom: [], asOf: thursday, keepingRecordAt: unread.record,
        keepingRosterAt: places.roster, keepingOneOffsAt: unread.oneOffs)

    #expect(other.recordState == .unreadable)
    #expect(other.dayView.groups.count == 7)
    #expect(Set(foldings(of: other).values) == [.notOffered])
}

@MainActor
@Test("a group under no category is never folded, with every row of it kept")
func aGroupUnderNoCategoryIsNeverFoldedWithEveryRowOfItKept() throws {
    let places = KeepingPlaces()
    let monday = keepingDate(2026, 8, 31)
    let creatine = commitment("Creatine")
    let gym = commitment("Gym")
    try put(creatine, under: "Supplements", at: places)
    try put(gym, under: nil, at: places)
    let record = try RecordStore(at: places.record)
    try record.add(Tick(creatine, on: monday)!)
    try record.add(Tick(gym, on: monday)!)

    let day = keepingScreen(asOf: monday, at: places)

    #expect(foldings(of: day) == ["Supplements": .folded, nil: .notOffered])
}

@MainActor
@Test("only the today's groups are folded, and the today's are said alike from the day beside it")
func onlyTheTodaysGroupsAreFoldedAndTheTodaysAreSaidAlikeFromTheDayBesideIt() throws {
    let places = KeepingPlaces()
    let creatine = commitment("Creatine")
    try put(creatine, under: "Supplements", at: places)
    let record = try RecordStore(at: places.record)
    try record.add(Tick(creatine, on: keepingDate(2026, 8, 30))!)
    try record.add(Tick(creatine, on: keepingDate(2026, 8, 31))!)

    let day = keepingScreen(asOf: keepingDate(2026, 8, 31), at: places)

    #expect(foldings(of: day) == ["Supplements": .folded])
    let before = try group("Supplements", of: try #require(day.previousDayView))
    #expect(day.folding(of: before) == .notOffered)

    day.showPreviousDay()

    #expect(foldings(of: day) == ["Supplements": .notOffered])
    let after = try group("Supplements", of: try #require(day.nextDayView))
    #expect(day.folding(of: after) == .folded)
    day.showNextDay()
    #expect(foldings(of: day) == ["Supplements": .folded])
}

/// Keeps "Creatine" and "Magnesium" under "Supplements" at `places`, neither ticked.
private func putSupplements(at places: KeepingPlaces) throws {
    try put(commitment("Creatine"), under: "Supplements", at: places)
    try put(commitment("Magnesium"), under: "Supplements", at: places)
}

/// Ticks the row of `screen`'s day view named `name`.
@MainActor
private func tick(_ name: String, on screen: DayScreen) throws {
    try screen.tick(try #require(screen.dayView.rows.first { $0.name == name }))
}

@MainActor
@Test("a group whose last row is done stands open until the app is left, and is folded once it is shown again")
func aGroupWhoseLastRowIsDoneStandsOpenUntilTheAppIsLeftAndIsFoldedOnceItIsShownAgain() throws {
    let monday = keepingDate(2026, 8, 31)
    let places = KeepingPlaces()
    try putSupplements(at: places)
    let day = keepingScreen(asOf: monday, at: places)

    try tick("Creatine", on: day)

    #expect(foldings(of: day) == ["Supplements": .notOffered])

    try tick("Magnesium", on: day)

    #expect(foldings(of: day) == ["Supplements": .open])

    day.left()
    day.shown(asOf: monday)

    #expect(foldings(of: day) == ["Supplements": .folded])

    let elsewhere = KeepingPlaces()
    try putSupplements(at: elsewhere)
    let other = keepingScreen(asOf: monday, at: elsewhere)
    try tick("Creatine", on: other)
    try tick("Magnesium", on: other)
    other.showPreviousDay()
    other.left()
    other.shown(asOf: monday)

    let after = try group("Supplements", of: try #require(other.nextDayView))
    #expect(other.folding(of: after) == .folded)
}

@MainActor
@Test("the app shown again without having been left folds no group")
func theAppShownAgainWithoutHavingBeenLeftFoldsNoGroup() throws {
    let monday = keepingDate(2026, 8, 31)
    let places = KeepingPlaces()
    try put(commitment("Creatine"), under: "Supplements", at: places)
    let day = keepingScreen(asOf: monday, at: places)
    try tick("Creatine", on: day)

    day.shown(asOf: monday)

    #expect(foldings(of: day) == ["Supplements": .open])
}

@MainActor
@Test("a day screen opened folds a finished group that the one before it held open")
func aDayScreenOpenedFoldsAFinishedGroupThatTheOneBeforeItHeldOpen() throws {
    let monday = keepingDate(2026, 8, 31)
    let places = KeepingPlaces()
    let creatine = commitment("Creatine")
    try put(creatine, under: "Supplements", at: places)
    try RecordStore(at: places.record).add(Tick(creatine, on: monday)!)
    let first = keepingScreen(asOf: monday, at: places)
    first.toggleFold(of: try group("Supplements", of: first.dayView))

    let second = keepingScreen(asOf: monday, at: places)

    #expect(foldings(of: first) == ["Supplements": .open])
    #expect(foldings(of: second) == ["Supplements": .folded])
}

@MainActor
@Test("an app left with something open folds no group, nor once that is closed")
func anAppLeftWithSomethingOpenFoldsNoGroupNorOnceThatIsClosed() throws {
    let monday = keepingDate(2026, 8, 31)
    let places = KeepingPlaces()
    try put(commitment("Creatine"), under: "Supplements", at: places)
    let day = keepingScreen(asOf: monday, at: places)
    try tick("Creatine", on: day)

    day.left(with: .overTheDay)
    day.shown(asOf: monday, with: .overTheDay)

    #expect(foldings(of: day) == ["Supplements": .open])

    day.shown(asOf: monday)

    #expect(foldings(of: day) == ["Supplements": .open])

    day.left(with: .overAnotherPage)
    day.shown(asOf: monday)

    #expect(foldings(of: day) == ["Supplements": .open])

    day.left()

    #expect(foldings(of: day) == ["Supplements": .folded])
}

/// Keeps "Creatine" under "Supplements" and "Yuno", on a weekly quota of once a week, under
/// "Habits" at `places`.
private func putCreatineAndYuno(at places: KeepingPlaces) throws {
    try put(commitment("Creatine"), under: "Supplements", at: places)
    try put(commitment("Yuno", on: timesAWeek(1)), under: "Habits", at: places)
}

/// Keeps a tick at the record place of `places` for the commitment of `screen`'s row named `name`.
@MainActor
private func keepTick(
    _ name: String, on date: CalendarDate, at places: KeepingPlaces
) throws {
    let commitment = try #require(
        RosterStore(at: places.roster).roster.commitments.first { $0.name == name })
    try RecordStore(at: places.record).add(Tick(commitment, on: date)!)
}

@MainActor
@Test("a day screen shown on a later day folds the groups finished on that day and no other")
func aDayScreenShownOnALaterDayFoldsTheGroupsFinishedOnThatDayAndNoOther() throws {
    let monday = keepingDate(2026, 8, 31)
    let tuesday = keepingDate(2026, 9, 1)
    let places = KeepingPlaces()
    try putCreatineAndYuno(at: places)
    try keepTick("Creatine", on: monday, at: places)
    try keepTick("Yuno", on: monday, at: places)
    let day = keepingScreen(asOf: monday, at: places)
    day.toggleFold(of: try group("Habits", of: day.dayView))

    day.shown(asOf: tuesday)

    #expect(foldings(of: day) == ["Habits": .folded, "Supplements": .notOffered])
    #expect(try words("Yuno", of: day) == "1/1x a week")
    #expect(try #require(day.dayView.rows.first { $0.name == "Yuno" }).isKept == false)

    day.showPreviousDay()

    #expect(foldings(of: day) == ["Habits": .notOffered, "Supplements": .notOffered])

    day.showNextDay()
    try tick("Creatine", on: day)

    #expect(foldings(of: day) == ["Habits": .folded, "Supplements": .open])
}

@MainActor
@Test("a day screen shown on a later day with something open holds that day's groups open")
func aDayScreenShownOnALaterDayWithSomethingOpenHoldsThatDaysGroupsOpen() throws {
    let monday = keepingDate(2026, 8, 31)
    let places = KeepingPlaces()
    try put(commitment("Yuno", on: timesAWeek(1)), under: "Habits", at: places)
    try keepTick("Yuno", on: monday, at: places)
    let day = keepingScreen(asOf: monday, at: places)

    day.shown(asOf: keepingDate(2026, 9, 1), with: .overTheDay)

    #expect(foldings(of: day) == ["Habits": .notOffered])
    let after = try group("Habits", of: try #require(day.nextDayView))
    #expect(day.folding(of: after) == .open)

    day.left()

    let folded = try group("Habits", of: try #require(day.nextDayView))
    #expect(day.folding(of: folded) == .folded)

    let other = keepingScreen(asOf: monday, at: places)

    other.shown(asOf: keepingDate(2026, 9, 1), with: .overAnotherPage)

    #expect(foldings(of: other) == ["Habits": .open])
}

@MainActor
@Test("a day screen shown on an earlier day than it held folds the groups finished on that day")
func aDayScreenShownOnAnEarlierDayThanItHeldFoldsTheGroupsFinishedOnThatDay() throws {
    let monday = keepingDate(2026, 8, 31)
    let places = KeepingPlaces()
    try put(commitment("Creatine"), under: "Supplements", at: places)
    try keepTick("Creatine", on: monday, at: places)
    let day = keepingScreen(asOf: keepingDate(2026, 9, 1), at: places)

    day.shown(asOf: monday)

    #expect(foldings(of: day) == ["Supplements": .folded])
}

/// The content of every file under the directory `places` shares, by its path there.
private func contents(of places: KeepingPlaces) throws -> [String: Data] {
    let base = places.record.deletingLastPathComponent().deletingLastPathComponent()
    var contents: [String: Data] = [:]
    for path in try FileManager.default.subpathsOfDirectory(atPath: base.path) {
        if let data = FileManager.default.contents(atPath: base.appendingPathComponent(path).path) {
            contents[path] = data
        }
    }
    return contents
}

@MainActor
@Test("a folded group is unfolded when asked and folded when asked again, and nothing is kept of it")
func aFoldedGroupIsUnfoldedWhenAskedAndFoldedWhenAskedAgainAndNothingIsKeptOfIt() throws {
    let monday = keepingDate(2026, 8, 31)
    let places = KeepingPlaces()
    let creatine = commitment("Creatine")
    let gym = commitment("Gym")
    try put(creatine, under: "Supplements", at: places)
    try put(gym, under: "Sport", at: places)
    try keepTick("Creatine", on: monday, at: places)
    try keepTick("Gym", on: monday, at: places)
    let copyPlace = CopyPlace(
        at: places.copyPlace, keepingRecordAt: places.record, keepingRosterAt: places.roster,
        keepingOneOffsAt: places.oneOffs,
        asking: { Moment(on: monday, hour: 14, minute: 32)! })
    CommitmentsScreen(
        asOf: monday, keepingRosterAt: places.roster, keepingRecordAt: places.record,
        keepingOneOffsAt: places.oneOffs, copyingTo: copyPlace
    ).givenAsCopyPlace(places.copyFolder)
    // Giving the folder writes a first copy: taken away, so that any written from here on shows.
    let copy = places.copyFolder.appendingPathComponent("DayByDay.daybyday")
    try FileManager.default.removeItem(at: copy)
    let day = keepingScreen(asOf: monday, at: places, copyingTo: copyPlace)
    let view = day.dayView
    let before = try contents(of: places)
    #expect(before.count > 0)

    day.toggleFold(of: try group("Supplements", of: day.dayView))

    #expect(foldings(of: day) == ["Supplements": .open, "Sport": .folded])
    #expect(day.dayView == view)
    #expect(day.dayView.groups.map(\.rows.count) == [1, 1])

    day.toggleFold(of: try group("Supplements", of: day.dayView))

    #expect(foldings(of: day) == ["Supplements": .folded, "Sport": .folded])
    #expect(day.dayView == view)
    #expect(try contents(of: places) == before)
    #expect(!FileManager.default.fileExists(atPath: copy.path))

    // The copy place is a live one: a change kept does write there.
    try tick("Gym", on: day)
    #expect(FileManager.default.fileExists(atPath: copy.path))
}

@MainActor
@Test("a group folded and one unfolded by hand stand as they were after another day and another tab, until the app is left")
func aGroupFoldedAndOneUnfoldedByHandStandAsTheyWereAfterAnotherDayAndAnotherTabUntilTheAppIsLeft()
    throws
{
    let monday = keepingDate(2026, 8, 31)
    let places = KeepingPlaces()
    try put(commitment("Creatine"), under: "Supplements", at: places)
    try put(commitment("Gym"), under: "Sport", at: places)
    try keepTick("Gym", on: monday, at: places)
    let day = keepingScreen(asOf: monday, at: places)
    day.toggleFold(of: try group("Sport", of: day.dayView))
    try tick("Creatine", on: day)
    day.toggleFold(of: try group("Supplements", of: day.dayView))
    let byHand: [String?: DayScreen.Folding] = ["Supplements": .folded, "Sport": .open]

    day.showPreviousDay()
    day.showToday()
    #expect(foldings(of: day) == byHand)

    day.returnedTo()
    #expect(foldings(of: day) == byHand)

    day.shown(asOf: monday)
    #expect(foldings(of: day) == byHand)

    // The day before, looked at from where the screen stands, leaves today's two as they were.
    day.showPreviousDay()
    let beside = try #require(day.nextDayView)
    #expect(day.folding(of: try group("Supplements", of: beside)) == .folded)
    #expect(day.folding(of: try group("Sport", of: beside)) == .open)
    day.showNextDay()
    #expect(foldings(of: day) == byHand)

    day.left()

    #expect(foldings(of: day) == ["Supplements": .folded, "Sport": .folded])
}

@MainActor
@Test("asked to fold a group that is not finished, one under no category or one of another day, a day screen changes nothing")
func askedToFoldAGroupThatIsNotFinishedOneUnderNoCategoryOrOneOfAnotherDayADayScreenChangesNothing()
    throws
{
    let monday = keepingDate(2026, 8, 31)
    let places = KeepingPlaces()
    try put(commitment("Creatine"), under: "Supplements", at: places)
    try put(commitment("Gym"), under: "Sport", at: places)
    try put(commitment("Journaling"), under: nil, at: places)
    try keepTick("Creatine", on: keepingDate(2026, 8, 30), at: places)
    try keepTick("Creatine", on: monday, at: places)
    try keepTick("Journaling", on: monday, at: places)
    let day = keepingScreen(asOf: monday, at: places)

    day.toggleFold(of: try group("Sport", of: day.dayView))
    day.toggleFold(of: try group(nil, of: day.dayView))
    day.toggleFold(of: try group("Supplements", of: try #require(day.previousDayView)))

    #expect(
        foldings(of: day) == ["Supplements": .folded, "Sport": .notOffered, nil: .notOffered])
    let before = try group("Supplements", of: try #require(day.previousDayView))
    #expect(day.folding(of: before) == .notOffered)

    try tick("Gym", on: day)

    #expect(foldings(of: day)["Sport"] == .open)

    day.showPreviousDay()
    day.toggleFold(of: try group("Supplements", of: try #require(day.nextDayView)))

    let after = try group("Supplements", of: try #require(day.nextDayView))
    #expect(day.folding(of: after) == .folded)
}

@MainActor
@Test("a folded group left short by a tick taken back on another day stands open, and still does once the tick is made again")
func aFoldedGroupLeftShortByATickTakenBackOnAnotherDayStandsOpenAndStillDoesOnceTheTickIsMadeAgain()
    throws
{
    let monday = keepingDate(2026, 8, 31)
    let places = KeepingPlaces()
    try put(commitment("Yuno", on: timesAWeek(1)), under: "Habits", at: places)
    try keepTick("Yuno", on: monday, at: places)
    let day = keepingScreen(asOf: keepingDate(2026, 9, 1), at: places)
    #expect(foldings(of: day) == ["Habits": .folded])
    day.showPreviousDay()

    try tick("Yuno", on: day)

    let short = try group("Habits", of: try #require(day.nextDayView))
    #expect(day.folding(of: short) == .notOffered)
    #expect(short.rows.map(\.rhythmInWords) == ["0/1x a week"])

    try tick("Yuno", on: day)

    let made = try group("Habits", of: try #require(day.nextDayView))
    #expect(day.folding(of: made) == .open)
    day.showNextDay()
    #expect(foldings(of: day) == ["Habits": .open])
}

@MainActor
private func commitmentsScreen(at places: KeepingPlaces) -> CommitmentsScreen {
    CommitmentsScreen(
        asOf: keepingDate(2026, 8, 31), keepingRosterAt: places.roster,
        keepingRecordAt: places.record, keepingOneOffsAt: places.oneOffs)
}

/// The commitment `screen` keeps under the name `name`.
@MainActor
private func kept(_ name: String, on screen: CommitmentsScreen) throws -> Commitment {
    try #require(screen.kept.first { $0.name == name })
}

/// Changes `commitment` on `screen` to the name `name` under `category`, leaving the rest.
@MainActor
private func change(
    _ commitment: Commitment, toName name: String, under category: String,
    on screen: CommitmentsScreen
) throws {
    let made = try #require(screen.whatItIsMadeOf(commitment))
    #expect(
        screen.change(
            commitment, toName: name, on: made.rhythm, keptFrom: made.keptFrom, under: category)
            == nil)
}

@MainActor
@Test("a commitment put into a folded group opens it where its day is open, and leaves it folded where its day is kept")
func aCommitmentPutIntoAFoldedGroupOpensItWhereItsDayIsOpenAndLeavesItFoldedWhereItsDayIsKept()
    throws
{
    let monday = keepingDate(2026, 8, 31)
    let places = KeepingPlaces()
    try put(commitment("Creatine"), under: "Supplements", at: places)
    try put(commitment("Gym"), under: "Sport", at: places)
    try put(commitment("Run"), under: nil, at: places)
    for name in ["Creatine", "Gym", "Run"] {
        try keepTick(name, on: monday, at: places)
    }
    let day = keepingScreen(asOf: monday, at: places)
    let commitments = commitmentsScreen(at: places)
    #expect(
        commitments.define(
            name: "Magnesium",
            on: .weekdays([
                .monday, .tuesday, .wednesday, .thursday, .friday, .saturday, .sunday,
            ]), keptFrom: monday, under: "Supplements") == nil)
    try change(try kept("Run", on: commitments), toName: "Run", under: "Sport", on: commitments)

    day.returnedTo(from: commitments)

    #expect(foldings(of: day) == ["Supplements": .notOffered, "Sport": .folded])
    #expect(try group("Sport", of: day.dayView).rows.map(\.name) == ["Gym", "Run"])

    try tick("Magnesium", on: day)

    #expect(foldings(of: day)["Supplements"] == .open)
}

@MainActor
@Test("a group whose only row left to do is deleted, stopped or put under days away is finished and stands open")
func aGroupWhoseOnlyRowLeftToDoIsDeletedStoppedOrPutUnderDaysAwayIsFinishedAndStandsOpen() throws {
    let monday = keepingDate(2026, 8, 31)
    let places = KeepingPlaces()
    for (category, names) in [
        ("Supplements", ["Creatine", "Magnesium"]), ("Sport", ["Gym", "Run"]),
        ("Evening", ["Read", "Write"]),
    ] {
        for name in names {
            try put(commitment(name), under: category, at: places)
        }
    }
    for name in ["Creatine", "Gym", "Read"] {
        try keepTick(name, on: monday, at: places)
    }
    let day = keepingScreen(asOf: monday, at: places)
    let commitments = commitmentsScreen(at: places)

    commitments.askToDelete(try kept("Magnesium", on: commitments))
    commitments.nameTypedBack = "Magnesium"
    #expect(commitments.confirmDeleting() == nil)
    commitments.askToStopKeeping(try kept("Run", on: commitments))
    #expect(commitments.confirmStopKeeping() == nil)
    #expect(
        commitments.sayDaysAway(
            named: "Away", from: monday, through: monday,
            over: [try kept("Write", on: commitments)]) == nil)
    day.returnedTo(from: commitments)

    #expect(day.dayView.groups.map(\.rows.count) == [1, 1, 1])
    #expect(foldings(of: day) == ["Supplements": .open, "Sport": .open, "Evening": .open])
}

@MainActor
@Test("a folded group stays folded when a commitment in it is renamed, and stands open under another word")
func aFoldedGroupStaysFoldedWhenACommitmentInItIsRenamedAndStandsOpenUnderAnotherWord() throws {
    let monday = keepingDate(2026, 8, 31)
    let places = KeepingPlaces()
    try put(commitment("Creatine"), under: "Supplements", at: places)
    try put(commitment("Gym"), under: "Sport", at: places)
    try keepTick("Creatine", on: monday, at: places)
    try keepTick("Gym", on: monday, at: places)
    let day = keepingScreen(asOf: monday, at: places)
    let commitments = commitmentsScreen(at: places)

    try change(
        try kept("Creatine", on: commitments), toName: "Creatine 5 g", under: "Supplements",
        on: commitments)
    try change(
        try kept("Gym", on: commitments), toName: "Gym", under: "Training", on: commitments)
    day.returnedTo(from: commitments)

    #expect(foldings(of: day) == ["Supplements": .folded, "Training": .open])
    #expect(try group("Supplements", of: day.dayView).rows.map(\.name) == ["Creatine 5 g"])
}

@MainActor
@Test("after a restore a folded group stands open where the copy leaves something to do in it, and a group the copy finishes stands open too")
func afterARestoreAFoldedGroupStandsOpenWhereTheCopyLeavesSomethingToDoInItAndAGroupTheCopyFinishesStandsOpenToo()
    throws
{
    let monday = keepingDate(2026, 8, 31)
    let places = KeepingPlaces()
    try put(commitment("Creatine"), under: "Supplements", at: places)
    try put(commitment("Gym"), under: "Sport", at: places)
    try put(commitment("Read"), under: "Evening", at: places)
    try keepTick("Gym", on: monday, at: places)
    try keepTick("Read", on: monday, at: places)
    let day = keepingScreen(asOf: monday, at: places)
    let commitments = commitmentsScreen(at: places)
    let copy = try commitments.makeACopy(
        asOf: Moment(on: monday, hour: 14, minute: 32)!, writingInto: places.copyFolder
    ).get()
    try tick("Creatine", on: day)
    try tick("Gym", on: day)
    day.left()
    day.shown(asOf: monday)
    #expect(
        foldings(of: day)
            == ["Supplements": .folded, "Sport": .notOffered, "Evening": .folded])

    #expect(commitments.askToRestore(from: copy) == nil)
    #expect(commitments.confirmRestoring() == nil)
    day.returnedTo(from: commitments)

    #expect(foldings(of: day)["Supplements"] == .notOffered)
    #expect(foldings(of: day)["Sport"] == .open)
    #expect(foldings(of: day)["Evening"] == .folded)

    try tick("Creatine", on: day)

    #expect(foldings(of: day)["Supplements"] == .open)
}
