import Foundation
import Testing

@testable import DayByDayKit

private func date(_ year: Int, _ month: Int, _ day: Int) -> CalendarDate {
    CalendarDate(year: year, month: month, day: day)!
}

private let wednesday = date(2026, 12, 30)

private func moment(_ hour: Int, _ minute: Int, on day: CalendarDate = wednesday) -> Moment {
    Moment(on: day, hour: hour, minute: minute)!
}

/// Seven places under one fresh temporary directory. Nothing is created until something writes to
/// one of them. The meal place stands in a directory of its own, so that a screen which ignores
/// the meal place it is given reads another file.
private struct Places {
    let base: URL
    let roster: URL
    let record: URL
    let oneOffs: URL
    let birthday: URL
    let happenings: URL
    let presentIdeas: URL
    let meals: URL

    init() {
        let base = FileManager.default.temporaryDirectory
            .appendingPathComponent(UUID().uuidString, isDirectory: true)
        self.base = base
        roster = base.appendingPathComponent("roster.json")
        record = base.appendingPathComponent("record.json")
        oneOffs = base.appendingPathComponent("one-offs.json")
        birthday = base.appendingPathComponent("birthday-ticks.json")
        happenings = base.appendingPathComponent("happenings.json")
        presentIdeas = base.appendingPathComponent("present-ideas.json")
        meals = base.appendingPathComponent("kitchen/meals.json")
    }

    var all: [URL] { [record, roster, oneOffs, birthday, happenings, presentIdeas, meals] }

    @MainActor
    func commitmentsScreen(
        asOf day: CalendarDate = wednesday, copyingTo copyPlace: CopyPlace? = nil
    ) -> CommitmentsScreen {
        CommitmentsScreen(
            asOf: day, keepingRosterAt: roster, keepingRecordAt: record, keepingOneOffsAt: oneOffs,
            keepingBirthdayTicksAt: birthday, keepingHappeningsAt: happenings,
            keepingPresentIdeasAt: presentIdeas, keepingMealsAt: meals, copyingTo: copyPlace)
    }

    @MainActor
    func mealsScreen(copyingTo copyPlace: CopyPlace? = nil) -> MealsScreen {
        MealsScreen(keepingMealsAt: meals, copyingTo: copyPlace)
    }
}

/// A fresh directory of its own for a copy or a take-out to be written into.
private func freshDirectory() -> URL {
    FileManager.default.temporaryDirectory
        .appendingPathComponent(UUID().uuidString, isDirectory: true)
}

/// The copy `url` holds, read as a copy is read.
private func copyHeld(at url: URL) throws -> Copy {
    guard case .success(let copy) = CopyDocument.read(try Data(contentsOf: url)) else {
        Issue.record("expected \(url.lastPathComponent) to read as a copy")
        throw CocoaError(.fileReadCorruptFile)
    }
    return copy
}

/// A copy asked of `screen`, as of `moment`, written into a directory of its own.
@MainActor
private func copyMade(by screen: CommitmentsScreen, asOf moment: Moment) throws -> URL {
    try screen.makeACopy(asOf: moment, writingInto: freshDirectory()).get()
}

/// The meal `screen` lists under `name`, in either group.
@MainActor
private func meal(_ name: String, in screen: MealsScreen) throws -> Meal {
    try #require((screen.selected + screen.others).first { $0.name == name })
}

private func write(_ bytes: Data, to place: URL) throws {
    try FileManager.default.createDirectory(
        at: place.deletingLastPathComponent(), withIntermediateDirectories: true)
    try bytes.write(to: place)
}

private func exists(_ place: URL) -> Bool {
    FileManager.default.fileExists(atPath: place.path)
}

@MainActor
@Test(
    "a copy holds every meal the meal place holds and the selected ones in their order, and none where nothing has been kept there"
)
func aCopyHoldsEveryMealTheMealPlaceHoldsAndTheSelectedOnesInTheirOrder() throws {
    let places = Places()
    let meals = places.mealsScreen()
    meals.add(name: "Lasagne", link: "")
    meals.add(name: "Risotto", link: "example.com/risotto")
    meals.add(name: "Ofengemüse", link: "")
    meals.add(name: "Pizza", link: "")
    meals.select(try meal("Pizza", in: meals))
    meals.select(try meal("Lasagne", in: meals))

    let screen = places.commitmentsScreen()
    let bytesBefore = try Data(contentsOf: places.meals)

    let copy = try copyHeld(at: copyMade(by: screen, asOf: moment(14, 32)))

    let held = try #require(copy.meals)
    #expect(held.all.map(\.name) == ["Lasagne", "Risotto", "Ofengemüse", "Pizza"])
    #expect(held.all.map(\.link) == [nil, "example.com/risotto", nil, nil])
    for kept in held.all {
        #expect(kept.identity == (try meal(kept.name, in: meals)).identity)
    }
    #expect(
        held.selected == [
            try meal("Pizza", in: meals).identity, try meal("Lasagne", in: meals).identity,
        ])
    #expect(try Data(contentsOf: places.meals) == bytesBefore)

    let empty = Places()
    let emptyCopy = try copyHeld(
        at: copyMade(by: empty.commitmentsScreen(), asOf: moment(14, 32)))
    #expect(emptyCopy.meals?.all == [])
    #expect(emptyCopy.meals?.selected == [])
    #expect(!exists(empty.meals))
}

private let notMeals = Data("not what meals are written as".utf8)

private let notAPresentIdeaStore = Data("not what present ideas are written as".utf8)

/// The bytes of a meal store written in the form one later than this app writes.
private func laterMealBytes() -> Data {
    Data(#"{"version":\#(MealDocument.currentVersion + 1),"meals":[],"selected":[]}"#.utf8)
}

/// A meal store holding "Lasagne" and, among the selected ones, a meal it does not hold.
private let mealsSelectingAStranger = Data(
    #"""
    {"version":1,"meals":[{"identity":"0A2F4E1C-1111-4222-8333-944445555666","name":"Lasagne"}],
    "selected":["0A2F4E1C-7777-4222-8333-944445555666"]}
    """#.utf8)

@MainActor
@Test("a copy is refused whole where the meals cannot be read, naming them only where the other six stores read")
func aCopyIsRefusedWholeWhereTheMealsCannotBeRead() throws {
    let places = Places()
    try write(notMeals, to: places.meals)
    let screen = places.commitmentsScreen()
    let directory = freshDirectory()

    func refusal() -> CommitmentsScreen.Refusal? {
        guard case .failure(let refusal) = screen.makeACopy(
            asOf: moment(14, 32), writingInto: directory)
        else {
            Issue.record("expected a copy to be refused")
            return nil
        }
        return refusal
    }

    #expect(refusal() == .storeCouldNotBeRead)
    #expect(screen.refusedChange == .makingACopy(.meals, .storeCouldNotBeRead))
    #expect(!exists(directory))
    #expect(try Data(contentsOf: places.meals) == notMeals)

    try write(mealsSelectingAStranger, to: places.meals)
    #expect(refusal() == .storeCouldNotBeRead)
    #expect(screen.refusedChange == .makingACopy(.meals, .storeCouldNotBeRead))

    try write(laterMealBytes(), to: places.meals)
    #expect(refusal() == .storeWrittenByALaterVersion)
    #expect(screen.refusedChange == .makingACopy(.meals, .storeWrittenByALaterVersion))

    try write(notAPresentIdeaStore, to: places.presentIdeas)
    #expect(refusal() == .storeCouldNotBeRead)
    #expect(screen.refusedChange == .makingACopy(.presentIdeas, .storeCouldNotBeRead))
    #expect(!exists(directory))
}

private let allWeekdays: Schedule = .weekdays([
    .monday, .tuesday, .wednesday, .thursday, .friday, .saturday, .sunday,
])

private let gym = Commitment(
    name: "Gym", schedule: allWeekdays, keptFrom: date(2026, 1, 1))!

/// A clock that answers a later minute each time it is asked, starting from `first`.
private func laterMinuteEachTime(from first: Moment) -> @Sendable () -> Moment? {
    final class Counter: @unchecked Sendable {
        var minutesAsked = 0
    }
    let counter = Counter()
    return {
        let asked = Moment(
            on: first.day, hour: first.hour, minute: first.minute + counter.minutesAsked)!
        counter.minutesAsked += 1
        return asked
    }
}

/// A fresh place of its own for a copy place to keep its own state at.
private func freshCopyPlaceState() -> URL {
    freshDirectory().appendingPathComponent("copy-place.json")
}

extension Places {
    /// The meal place a screen given none reads: the file beside the record place.
    var mealsBesideRecord: URL { base.appendingPathComponent("meals.json") }

    /// A copy place given no meal place, and so reading the one beside its record place.
    @MainActor
    fileprivate func copyPlaceGivenNoMealPlace(
        at state: URL = freshCopyPlaceState(), asking clock: @escaping @Sendable () -> Moment?
    ) -> CopyPlace {
        CopyPlace(
            at: state, keepingRecordAt: record, keepingRosterAt: roster,
            keepingOneOffsAt: oneOffs, keepingBirthdayTicksAt: birthday,
            keepingHappeningsAt: happenings, keepingPresentIdeasAt: presentIdeas, asking: clock)
    }

    @MainActor
    fileprivate func commitmentsScreenGivenNoMealPlace(
        copyingTo copyPlace: CopyPlace? = nil
    ) -> CommitmentsScreen {
        CommitmentsScreen(
            asOf: wednesday, keepingRosterAt: roster, keepingRecordAt: record,
            keepingOneOffsAt: oneOffs, keepingBirthdayTicksAt: birthday,
            keepingHappeningsAt: happenings, keepingPresentIdeasAt: presentIdeas,
            copyingTo: copyPlace)
    }

    @MainActor
    fileprivate func dayScreen(
        of commitments: [Commitment] = [], copyingTo copyPlace: CopyPlace? = nil
    ) -> DayScreen {
        DayScreen(
            startingFrom: commitments, asOf: wednesday, keepingRecordAt: record,
            keepingRosterAt: roster, keepingOneOffsAt: oneOffs,
            keepingBirthdayTicksAt: birthday, keepingHappeningsAt: happenings,
            copyingTo: copyPlace)
    }
}

@MainActor
@Test("a change kept where the meals cannot be read is kept, and the stop names the meals")
func aChangeKeptWhereTheMealsCannotBeReadIsKeptAndTheStopNamesTheMeals() throws {
    func stopAfterTickingWith(_ bytes: Data) throws -> (CopyPlace.Stopped?, CopyPlace.Stopped?) {
        let places = Places()
        try RosterStore(at: places.roster).add(gym)
        let state = freshCopyPlaceState()
        let copyPlace = places.copyPlaceGivenNoMealPlace(
            at: state, asking: laterMinuteEachTime(from: moment(14, 32)))
        let dayScreen = places.dayScreen(copyingTo: copyPlace)
        places.commitmentsScreenGivenNoMealPlace(copyingTo: copyPlace)
            .givenAsCopyPlace(freshDirectory())

        try write(bytes, to: places.mealsBesideRecord)
        try dayScreen.tick(dayScreen.dayView.rows.first { $0.name == "Gym" }!)

        #expect(dayScreen.notice == nil)
        #expect(try RecordStore(at: places.record).history.isKept(gym, on: wednesday))
        let reopened = places.copyPlaceGivenNoMealPlace(at: state, asking: { nil })
        return (copyPlace.stopped, reopened.stopped)
    }

    let unreadable = try stopAfterTickingWith(notMeals)
    let stopped = CopyPlace.Stopped(stop: .storeCouldNotBeRead(.meals), since: moment(14, 33))
    #expect(unreadable.0 == stopped)
    #expect(unreadable.1 == stopped)

    let later = try stopAfterTickingWith(laterMealBytes())
    let laterStopped = CopyPlace.Stopped(
        stop: .storeWrittenByALaterVersion(.meals), since: moment(14, 33))
    #expect(later.0 == laterStopped)
    #expect(later.1 == laterStopped)
}

@MainActor
@Test("a copy place given no meal place copies the meals kept beside its record place")
func aCopyPlaceGivenNoMealPlaceCopiesTheMealsKeptBesideItsRecordPlace() throws {
    let places = Places()
    MealsScreen(keepingMealsAt: places.mealsBesideRecord).add(name: "Lasagne", link: "")

    let copyPlace = places.copyPlaceGivenNoMealPlace(asking: { moment(14, 32) })
    let screen = places.commitmentsScreenGivenNoMealPlace(copyingTo: copyPlace)
    let directory = freshDirectory()

    screen.givenAsCopyPlace(directory)

    let written = try copyHeld(at: directory.appendingPathComponent(CopyPlace.fileName))
    #expect(written.meals?.all.map(\.name) == ["Lasagne"])
    let copy = try copyHeld(at: copyMade(by: screen, asOf: moment(14, 33)))
    #expect(copy.meals?.all.map(\.name) == ["Lasagne"])
    #expect(DayScreen.mealPlace(besideRecordAt: DayScreen.recordPlace) == MealsScreen.mealPlace)
}

/// `copy`, written as a copy was written in an earlier form: the form set back to `version` and
/// every list that form did not have taken out.
private func earlierFormCopyBytes(_ copy: Copy, version: Int = 4) throws -> Data {
    let encoder = JSONEncoder()
    encoder.outputFormatting = [.sortedKeys]
    var object =
        try JSONSerialization.jsonObject(with: encoder.encode(CopyDocument(copy)))
        as! [String: Any]
    object["version"] = version
    if version < 5 { object.removeValue(forKey: "meals") }
    if version < 4 { object.removeValue(forKey: "presentIdeas") }
    if version < 3 { object.removeValue(forKey: "happenings") }
    if version < 2 { object.removeValue(forKey: "birthdayTicks") }
    return try JSONSerialization.data(withJSONObject: object, options: [.sortedKeys])
}

/// A place for a picked `.daybyday` file under a directory of its own, holding `bytes`.
private func pickedFile(holding bytes: Data) throws -> URL {
    let file = freshDirectory().appendingPathComponent("DayByDay 2026-12-30 09.07.daybyday")
    try write(bytes, to: file)
    return file
}

/// A copy of a roster of one commitment, "Gym", made at 09:07.
private func gymCopy() -> Copy {
    var roster = Roster()
    _ = roster.add(gym)
    return Copy(moment: moment(9, 7), history: History(), roster: roster, oneOffs: OneOffs())
}

/// The form the file at `url` says it is written in.
private func formWritten(at url: URL) throws -> Int {
    struct Envelope: Decodable { var version: Int }
    return try JSONDecoder().decode(Envelope.self, from: Data(contentsOf: url)).version
}

@MainActor
@Test(
    "a copy made before copies held meals is read as saying nothing of them, and restoring it leaves the meals on the phone as they are"
)
func aCopyMadeBeforeCopiesHeldMealsIsReadAsSayingNothingOfThem() throws {
    for version in [4, 3, 2, 1] {
        let places = Places()
        let meals = places.mealsScreen()
        meals.add(name: "Lasagne", link: "")
        meals.add(name: "Risotto", link: "")
        meals.select(try meal("Risotto", in: meals))
        let screen = places.commitmentsScreen()
        let bytesBefore = try Data(contentsOf: places.meals)
        let file = try pickedFile(holding: earlierFormCopyBytes(gymCopy(), version: version))

        #expect(screen.askToRestore(from: file) == nil)
        let awaiting = try #require(screen.awaitingRestore)
        #expect(awaiting.copy.meals == nil)

        #expect(screen.confirmRestoring() == nil)
        #expect(try Data(contentsOf: places.meals) == bytesBefore)
        #expect(screen.kept.map(\.name) == ["Gym"])

        let url = try copyMade(by: screen, asOf: moment(14, 32))
        #expect(try formWritten(at: url) > 4)
        let held = try #require(try copyHeld(at: url).meals)
        #expect(held.all.map(\.name) == ["Lasagne", "Risotto"])
        #expect(held.selected == Array(held.all.map(\.identity).suffix(1)))
    }
}

/// A copy made through a screen over seven empty places, its meals then changed by `change`.
/// `change` is handed the whole written copy.
@MainActor
private func alteredCopy(_ change: (inout [String: Any]) -> Void) throws -> URL {
    let url = try copyMade(by: Places().commitmentsScreen(), asOf: moment(14, 32))
    var object =
        try JSONSerialization.jsonObject(with: Data(contentsOf: url)) as! [String: Any]
    change(&object)
    return try pickedFile(
        holding: JSONSerialization.data(withJSONObject: object, options: [.sortedKeys]))
}

private let lasagneIdentity = "0A2F4E1C-1111-4222-8333-944445555666"
private let otherIdentity = "0A2F4E1C-7777-4222-8333-944445555666"

/// The wire shape of a copy's meals: each of `meals` an identity, a name and a link if any.
private func written(
    _ meals: [(String, String, String?)], selected: [String] = [], version: Int = 1
) -> [String: Any] {
    [
        "version": version,
        "meals": meals.map { identity, name, link -> [String: Any] in
            var record: [String: Any] = ["identity": identity, "name": name]
            record["link"] = link
            return record
        },
        "selected": selected,
    ]
}

@MainActor
@Test(
    "a copy whose meals contradict each other is refused as a damaged copy, and one whose meals are of a later form as a copy from a later version"
)
func aCopyWhoseMealsContradictEachOtherIsRefusedAsADamagedCopy() throws {
    let screen = Places().commitmentsScreen()

    func refusal(_ change: (inout [String: Any]) -> Void) throws -> CommitmentsScreen.Refusal? {
        let refusal = screen.askToRestore(from: try alteredCopy(change))
        #expect(screen.awaitingRestore == nil)
        return refusal
    }

    #expect(
        try refusal {
            $0["meals"] = written(
                [(lasagneIdentity, "Lasagne", nil)], selected: [otherIdentity])
        } == .damagedCopy)

    let contradictions: [[String: Any]] = [
        written([(lasagneIdentity, "Lasagne", nil), (lasagneIdentity, "Risotto", nil)]),
        written([(lasagneIdentity, "Lasagne", nil), (otherIdentity, "LASAGNE", nil)]),
        written([(lasagneIdentity, "Lasagne", "focaccia rezept")]),
        written(
            [(lasagneIdentity, "Lasagne", nil)], selected: [lasagneIdentity, lasagneIdentity]),
    ]
    for meals in contradictions {
        #expect(try refusal { $0["meals"] = meals } == .damagedCopy)
    }
    #expect(try refusal { $0["meals"] = nil } == .damagedCopy)

    let later = written([], version: MealDocument.currentVersion + 1)
    #expect(try refusal { $0["meals"] = later } == .copyFromALaterVersion)
    #expect(
        try refusal {
            $0["meals"] = later
            var roster = $0["roster"] as! [String: Any]
            roster.removeValue(forKey: "commitments")
            $0["roster"] = roster
        } == .copyFromALaterVersion)
}

@MainActor
@Test(
    "a commitments screen asked to restore says how many meals the copy and the phone hold, selected and not selected together"
)
func aCommitmentsScreenAskedToRestoreSaysHowManyMealsTheCopyAndThePhoneHold() throws {
    let places = Places()
    let meals = places.mealsScreen()
    for name in ["Lasagne", "Risotto", "Pizza"] {
        meals.add(name: name, link: "")
    }
    meals.select(try meal("Risotto", in: meals))
    let screen = places.commitmentsScreen()
    let file = try copyMade(by: screen, asOf: moment(14, 32))
    meals.add(name: "Chili", link: "")
    meals.add(name: "Focaccia", link: "")
    meals.askToDelete(try meal("Pizza", in: meals))
    meals.confirmDeleting()
    let bytesBefore = try Data(contentsOf: places.meals)

    #expect(screen.askToRestore(from: file) == nil)

    let awaiting = try #require(screen.awaitingRestore)
    #expect(awaiting.copy.meals == 3)
    #expect(awaiting.phone.meals == 4)
    #expect(awaiting.unreadable.isEmpty)
    #expect(!awaiting.mealsStay)
    #expect(try Data(contentsOf: places.meals) == bytesBefore)
}

@MainActor
@Test(
    "a commitments screen asked to restore from a copy that holds no meals counts none for it, and does not say the phone's stay"
)
func aCommitmentsScreenAskedToRestoreFromACopyThatHoldsNoMealsCountsNoneForIt() throws {
    let places = Places()
    let screen = places.commitmentsScreen()
    let file = try copyMade(by: screen, asOf: moment(14, 32))
    places.mealsScreen().add(name: "Lasagne", link: "")

    #expect(screen.askToRestore(from: file) == nil)

    let awaiting = try #require(screen.awaitingRestore)
    #expect(awaiting.copy.meals == 0)
    #expect(awaiting.phone.meals == 1)
    #expect(!awaiting.mealsStay)
}

@MainActor
@Test(
    "a commitments screen asked to restore from a copy that says nothing of meals gives it no count, and says the phone's stay unless there are none"
)
func aCommitmentsScreenAskedToRestoreFromACopyThatSaysNothingOfMealsGivesItNoCount() throws {
    let file = try pickedFile(holding: earlierFormCopyBytes(gymCopy()))
    let places = Places()
    places.mealsScreen().add(name: "Lasagne", link: "")
    let screen = places.commitmentsScreen()

    func awaiting() throws -> CommitmentsScreen.AwaitingRestore {
        #expect(screen.askToRestore(from: file) == nil)
        return try #require(screen.awaitingRestore)
    }

    let held = try awaiting()
    #expect(held.copy.meals == nil)
    #expect(held.phone.meals == 1)
    #expect(held.mealsStay)

    try write(notMeals, to: places.meals)
    let unreadable = try awaiting()
    #expect(unreadable.unreadable == [.meals])
    #expect(unreadable.mealsStay)

    try FileManager.default.removeItem(at: places.meals)
    let nothingKept = try awaiting()
    #expect(nothingKept.copy.meals == nil)
    #expect(nothingKept.phone.meals == 0)
    #expect(!nothingKept.mealsStay)

    let meals = places.mealsScreen()
    meals.add(name: "Lasagne", link: "")
    meals.askToDelete(try meal("Lasagne", in: meals))
    meals.confirmDeleting()
    let deleted = try awaiting()
    #expect(deleted.copy.meals == nil)
    #expect(deleted.phone.meals == 0)
    #expect(!deleted.mealsStay)
}

@MainActor
@Test(
    "a commitments screen asked to restore where the meal place cannot be read says the meals cannot be read in place of their count"
)
func aCommitmentsScreenAskedToRestoreWhereTheMealPlaceCannotBeReadSaysSo() throws {
    let places = Places()
    let screen = places.commitmentsScreen()
    let file = try copyMade(by: screen, asOf: moment(14, 32))

    for bytes in [notMeals, laterMealBytes()] {
        try write(bytes, to: places.meals)
        #expect(screen.askToRestore(from: file) == nil)
        let awaiting = try #require(screen.awaitingRestore)
        #expect(awaiting.unreadable == [.meals])
        #expect(awaiting.phone.meals == nil)
        #expect(awaiting.phone.kept == 0)
        #expect(awaiting.phone.stopped == 0)
        #expect(awaiting.phone.oneOffs == 0)
        #expect(awaiting.phone.happenings == 0)
        #expect(awaiting.phone.stoppedHappenings == 0)
        #expect(awaiting.phone.presentIdeas == 0)
        #expect(awaiting.copy.meals == 0)
    }
}

@MainActor
@Test("a restore confirmed makes the meal place hold the copy's meals, and the meals there are gone")
func aRestoreConfirmedMakesTheMealPlaceHoldTheCopysMeals() throws {
    let places = Places()
    let meals = places.mealsScreen()
    meals.add(name: "Lasagne", link: "")
    meals.add(name: "Risotto", link: "example.com/risotto")
    meals.add(name: "Pizza", link: "")
    meals.select(try meal("Pizza", in: meals))
    meals.select(try meal("Lasagne", in: meals))
    let screen = places.commitmentsScreen()
    let file = try copyMade(by: screen, asOf: moment(14, 32))
    let bytesAtTheCopy = try Data(contentsOf: places.meals)
    meals.askToDelete(try meal("Lasagne", in: meals))
    meals.confirmDeleting()
    meals.select(try meal("Risotto", in: meals))
    meals.add(name: "Focaccia", link: "")

    #expect(screen.askToRestore(from: file) == nil)
    #expect(screen.confirmRestoring() == nil)

    #expect(try Data(contentsOf: places.meals) == bytesAtTheCopy)
    meals.shown()
    #expect(meals.selected.map(\.name) == ["Pizza", "Lasagne"])
    #expect(meals.others.map(\.name) == ["Risotto"])
    #expect(meals.others.map(\.link) == ["example.com/risotto"])

    try write(notMeals, to: places.meals)
    let again = places.commitmentsScreen()
    #expect(again.askToRestore(from: file) == nil)
    #expect(again.confirmRestoring() == nil)
    #expect(try Data(contentsOf: places.meals) == bytesAtTheCopy)
}

@MainActor
@Test("a restore confirmed of a copy that holds no meals leaves the phone with none")
func aRestoreConfirmedOfACopyThatHoldsNoMealsLeavesThePhoneWithNone() throws {
    let places = Places()
    let screen = places.commitmentsScreen()
    let file = try copyMade(by: screen, asOf: moment(14, 32))
    let meals = places.mealsScreen()
    meals.add(name: "Lasagne", link: "")
    meals.select(try meal("Lasagne", in: meals))

    #expect(screen.askToRestore(from: file) == nil)
    #expect(screen.confirmRestoring() == nil)

    meals.shown()
    #expect(meals.selected.isEmpty)
    #expect(meals.others.isEmpty)
    #expect(meals.mealState == .kept)
}

/// A path that cannot be written: `name` beneath an ordinary file, so any write through it fails.
private func blockedPlace(named name: String) throws -> URL {
    let directory = freshDirectory()
    try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
    let blocker = directory.appendingPathComponent("blocker")
    try Data().write(to: blocker)
    return blocker.appendingPathComponent(name)
}

extension Places {
    /// A commitments screen over these places but for the meal place and the present-idea place.
    @MainActor
    fileprivate func commitmentsScreen(
        keepingMealsAt mealPlace: URL, keepingPresentIdeasAt presentIdeaPlace: URL? = nil
    ) -> CommitmentsScreen {
        CommitmentsScreen(
            asOf: wednesday, keepingRosterAt: roster, keepingRecordAt: record,
            keepingOneOffsAt: oneOffs, keepingBirthdayTicksAt: birthday,
            keepingHappeningsAt: happenings,
            keepingPresentIdeasAt: presentIdeaPlace ?? presentIdeas, keepingMealsAt: mealPlace)
    }
}

@MainActor
@Test(
    "a restore confirmed of a copy that says nothing of meals leaves a meal place that cannot be read, or cannot be written, as it was"
)
func aRestoreConfirmedOfACopyThatSaysNothingOfMealsLeavesTheMealPlaceAsItWas() throws {
    let file = try pickedFile(holding: earlierFormCopyBytes(gymCopy()))
    func restored(_ screen: CommitmentsScreen) {
        #expect(screen.askToRestore(from: file) == nil)
        #expect(screen.confirmRestoring() == nil)
        #expect(screen.kept.map(\.name) == ["Gym"])
    }

    let unreadable = Places()
    try write(notMeals, to: unreadable.meals)
    restored(unreadable.commitmentsScreen())
    #expect(try Data(contentsOf: unreadable.meals) == notMeals)

    let nothingKept = Places()
    restored(nothingKept.commitmentsScreen())
    #expect(!exists(nothingKept.meals))

    let unwritable = Places()
    let blocked = try blockedPlace(named: "meals.json")
    restored(unwritable.commitmentsScreen(keepingMealsAt: blocked))
}

/// A copy holding "Lasagne", "Risotto", "Ofengemüse" and "Pizza" in that order, with "Pizza" and
/// then "Risotto" selected.
@MainActor
private func fourMealCopy() throws -> URL {
    let source = Places()
    let meals = source.mealsScreen()
    for name in ["Lasagne", "Risotto", "Ofengemüse", "Pizza"] {
        meals.add(name: name, link: "")
    }
    meals.select(try meal("Pizza", in: meals))
    meals.select(try meal("Risotto", in: meals))
    return try copyMade(by: source.commitmentsScreen(), asOf: moment(9, 7))
}

@MainActor
@Test("meals a restore put back take further changes, and keep the rest of what the copy held")
func mealsARestorePutBackTakeFurtherChanges() throws {
    let file = try fourMealCopy()
    let places = Places()
    places.mealsScreen().add(name: "Chili", link: "")
    let screen = places.commitmentsScreen()
    #expect(screen.askToRestore(from: file) == nil)
    #expect(screen.confirmRestoring() == nil)

    let meals = places.mealsScreen()
    #expect(
        meals.move(try meal("Risotto", in: meals), before: try meal("Pizza", in: meals)) == nil)
    #expect(
        meals.change(
            try meal("Ofengemüse", in: meals), name: "Ofengemüse", link: "example.com/ofen")
            == nil)
    #expect(meals.add(name: "Chili", link: "") == nil)

    let again = places.mealsScreen()
    #expect(again.selected.map(\.name) == ["Risotto", "Pizza"])
    #expect(again.others.map(\.name) == ["Lasagne", "Ofengemüse", "Chili"])
    #expect(again.others.map(\.link) == [nil, "example.com/ofen", nil])

    let held = try #require(try copyHeld(at: copyMade(by: screen, asOf: moment(14, 32))).meals)
    #expect(held.all.map(\.name) == ["Lasagne", "Risotto", "Ofengemüse", "Pizza", "Chili"])
    #expect(held.all.map(\.link) == [nil, nil, "example.com/ofen", nil, nil])
    #expect(
        Set(held.all.map(\.identity))
            == Set((again.selected + again.others).map(\.identity)))
    #expect(held.selected == again.selected.map(\.identity))
}

private let journaling = Commitment(
    name: "Journaling", schedule: allWeekdays, keptFrom: date(2026, 1, 1))!

private func idea(_ text: String) -> PresentIdea {
    try! PresentIdea(text: text, link: "")
}

@MainActor
@Test("a restore refused where the meal place cannot be written leaves the seven places as they were")
func aRestoreRefusedWhereTheMealPlaceCannotBeWrittenLeavesTheSevenPlacesAsTheyWere() throws {
    let source = Places()
    try RosterStore(at: source.roster).add(journaling)
    source.mealsScreen().add(name: "Lasagne", link: "")
    let file = try copyMade(by: source.commitmentsScreen(), asOf: moment(9, 7))

    let places = Places()
    try RosterStore(at: places.roster).add(gym)
    try PresentIdeaStore(at: places.presentIdeas).add(idea("Book voucher"), to: "kate")
    let blocked = try blockedPlace(named: "meals.json")
    let screen = places.commitmentsScreen(keepingMealsAt: blocked)
    let rosterBefore = try Data(contentsOf: places.roster)
    let presentIdeasBefore = try Data(contentsOf: places.presentIdeas)

    #expect(screen.askToRestore(from: file) == nil)
    #expect(screen.confirmRestoring() == .notKept)

    #expect(try Data(contentsOf: places.roster) == rosterBefore)
    #expect(try Data(contentsOf: places.presentIdeas) == presentIdeasBefore)
    for place in [places.record, places.oneOffs, places.birthday, places.happenings, blocked] {
        #expect(!exists(place))
    }
    #expect(screen.kept.map(\.name) == ["Gym"])
    #expect(screen.copyRestored == nil)
    #expect(screen.awaitingRestore == nil)

    // A copy that says nothing of meals, refused at the present-idea place, leaves the meals.
    let older = Places()
    older.mealsScreen().add(name: "Risotto", link: "")
    let mealsBefore = try Data(contentsOf: older.meals)
    let refused = older.commitmentsScreen(
        keepingMealsAt: older.meals,
        keepingPresentIdeasAt: try blockedPlace(named: "present-ideas.json"))
    #expect(refused.askToRestore(from: try pickedFile(holding: earlierFormCopyBytes(gymCopy()))) == nil)
    #expect(refused.confirmRestoring() == .notKept)
    #expect(try Data(contentsOf: older.meals) == mealsBefore)
}

/// A roster of one commitment, "Journaling", and `meals`, and nothing else.
private func journalingCopy(meals: Meals? = Meals()) -> Copy {
    var roster = Roster()
    _ = roster.add(journaling)
    return Copy(
        moment: moment(9, 0), history: History(), roster: roster, oneOffs: OneOffs(), meals: meals)
}

extension Places {
    /// The seven places with the meals beside the record place, and what each holds.
    var besideRecord: [URL] {
        [record, roster, oneOffs, birthday, happenings, presentIdeas, mealsBesideRecord]
    }

    func contents() -> [Data?] { besideRecord.map { try? Data(contentsOf: $0) } }

    var restoreInProgress: URL { RestoreInProgress.place(besideRecordAt: record) }

    /// A restore of `copy` over these places, stopped after `writes` writes.
    func leaveARestore(of copy: Copy, after writes: Int) throws {
        try RestoreInProgress.restore(
            copy, recordAt: record, rosterAt: roster, oneOffsAt: oneOffs,
            birthdayTicksAt: birthday, happeningsAt: happenings, presentIdeasAt: presentIdeas,
            mealsAt: mealsBesideRecord, stoppingAfter: writes)
    }
}

@MainActor
@Test("a restore stopped before it was whole is undone at the meal place when the places are next opened")
func aRestoreStoppedBeforeItWasWholeIsUndoneAtTheMealPlace() throws {
    func placesWithATornRestore() throws -> (places: Places, before: [Data?]) {
        let places = Places()
        try RosterStore(at: places.roster).add(gym)
        MealsScreen(keepingMealsAt: places.mealsBesideRecord).add(name: "Lasagne", link: "")
        let before = places.contents()
        let risotto = Meal(name: "Risotto", link: nil)
        try places.leaveARestore(
            of: journalingCopy(meals: Meals(all: [risotto], selected: [risotto.identity])),
            after: 7)
        #expect(exists(places.restoreInProgress))
        #expect(places.contents().last != before.last)
        return (places, before)
    }

    let torn = try placesWithATornRestore()
    #expect(torn.places.commitmentsScreenGivenNoMealPlace().kept.map(\.name) == ["Gym"])
    #expect(torn.places.contents() == torn.before)
    #expect(!exists(torn.places.restoreInProgress))

    let instead = try placesWithATornRestore()
    _ = instead.places.dayScreen(of: [gym])
    #expect(instead.places.contents() == instead.before)
    #expect(!exists(instead.places.restoreInProgress))
}

@MainActor
@Test("a stopped restore that says nothing of the meal place is undone leaving the meals as they stand")
func aStoppedRestoreThatSaysNothingOfTheMealPlaceLeavesTheMeals() throws {
    let places = Places()
    try RosterStore(at: places.roster).add(gym)
    try places.leaveARestore(of: journalingCopy(), after: 6)
    // The restore in progress as the version before kept it, with no entry for the meal place.
    var object = try #require(
        JSONSerialization.jsonObject(with: Data(contentsOf: places.restoreInProgress))
            as? [String: Any])
    object.removeValue(forKey: "meals")
    try write(
        JSONSerialization.data(withJSONObject: object, options: [.sortedKeys]),
        to: places.restoreInProgress)

    func addLasagneAndOpen() throws {
        MealsScreen(keepingMealsAt: places.mealsBesideRecord).add(name: "Lasagne", link: "")
        let left = try Data(contentsOf: places.mealsBesideRecord)
        #expect(places.commitmentsScreenGivenNoMealPlace().kept.map(\.name) == ["Gym"])
        #expect(!exists(places.restoreInProgress))
        #expect(try Data(contentsOf: places.mealsBesideRecord) == left)
    }
    try addLasagneAndOpen()

    // A restore of a copy that says nothing of meals, left having written the same six places.
    try places.leaveARestore(of: journalingCopy(meals: nil), after: 6)
    let left = try Data(contentsOf: places.mealsBesideRecord)
    #expect(exists(places.restoreInProgress))
    #expect(places.commitmentsScreenGivenNoMealPlace().kept.map(\.name) == ["Gym"])
    #expect(!exists(places.restoreInProgress))
    #expect(try Data(contentsOf: places.mealsBesideRecord) == left)
}

extension Places {
    /// A copy place reading these seven places.
    @MainActor
    fileprivate func copyPlace(
        asking clock: @escaping @Sendable () -> Moment?
    ) -> CopyPlace {
        CopyPlace(
            at: freshCopyPlaceState(), keepingRecordAt: record, keepingRosterAt: roster,
            keepingOneOffsAt: oneOffs, keepingBirthdayTicksAt: birthday,
            keepingHappeningsAt: happenings, keepingPresentIdeasAt: presentIdeas,
            keepingMealsAt: meals, asking: clock)
    }
}

/// The copy standing at the copy place's folder `directory`.
@MainActor
private func copyStanding(at directory: URL) throws -> Copy {
    try copyHeld(at: directory.appendingPathComponent(CopyPlace.fileName))
}

/// What the meal place holds, read as the store reads it.
private func mealsHeld(at place: URL) throws -> Meals {
    try MealStore(at: place).all
}

@MainActor
@Test("a meal added, changed, selected, moved, taken back and deleted through a Meals screen each write a copy at the copy place")
func aMealChangeKeptThroughAMealsScreenWritesACopy() throws {
    let places = Places()
    let copyPlace = places.copyPlace(asking: laterMinuteEachTime(from: moment(14, 32)))
    let meals = places.mealsScreen(copyingTo: copyPlace)
    let directory = freshDirectory()
    places.commitmentsScreen(copyingTo: copyPlace).givenAsCopyPlace(directory)

    var minute = 32
    func theCopyHoldsWhatThePlaceHolds() throws {
        minute += 1
        let copy = try copyStanding(at: directory)
        #expect(copy.moment == moment(14, minute))
        #expect(copy.meals == (try mealsHeld(at: places.meals)))
    }

    #expect(meals.add(name: "Lasagne", link: "") == nil)
    try theCopyHoldsWhatThePlaceHolds()
    #expect(meals.add(name: "Risotto", link: "") == nil)
    try theCopyHoldsWhatThePlaceHolds()
    #expect(meals.select(try meal("Lasagne", in: meals)) == nil)
    try theCopyHoldsWhatThePlaceHolds()
    #expect(meals.select(try meal("Risotto", in: meals)) == nil)
    try theCopyHoldsWhatThePlaceHolds()
    #expect(
        meals.move(try meal("Risotto", in: meals), before: try meal("Lasagne", in: meals)) == nil)
    try theCopyHoldsWhatThePlaceHolds()
    #expect(meals.takeBack(try meal("Risotto", in: meals)) == nil)
    try theCopyHoldsWhatThePlaceHolds()
    #expect(
        meals.change(try meal("Risotto", in: meals), name: "Risotto verde", link: "") == nil)
    try theCopyHoldsWhatThePlaceHolds()
    meals.askToDelete(try meal("Risotto verde", in: meals))
    #expect(meals.confirmDeleting() == nil)
    try theCopyHoldsWhatThePlaceHolds()

    let last = try copyStanding(at: directory)
    #expect(last.moment == moment(14, 40))
    let held = try #require(last.meals)
    #expect(held.all.map(\.name) == ["Lasagne"])
    #expect(held.selected == held.all.map(\.identity))
}

@MainActor
@Test("an ask of a Meals screen that is refused, or that asks for no change, writes no copy at the copy place")
func anAskOfAMealsScreenRefusedOrForNoChangeWritesNoCopy() throws {
    let places = Places()
    let before = places.mealsScreen()
    before.add(name: "Lasagne", link: "")
    before.add(name: "Risotto", link: "")
    before.select(try meal("Risotto", in: before))
    let copyPlace = places.copyPlace(asking: laterMinuteEachTime(from: moment(14, 32)))
    let meals = places.mealsScreen(copyingTo: copyPlace)
    places.commitmentsScreen(copyingTo: copyPlace).givenAsCopyPlace(freshDirectory())
    let bytesBefore = try Data(contentsOf: places.meals)
    let lasagne = try meal("Lasagne", in: meals)
    let risotto = try meal("Risotto", in: meals)

    #expect(meals.add(name: "", link: "") == .namesNothing)
    #expect(meals.change(lasagne, name: "risotto", link: "") == .nameAlreadyInUse("Risotto"))
    #expect(meals.change(lasagne, name: "Lasagne", link: "") == nil)
    #expect(meals.select(risotto) == nil)
    #expect(meals.takeBack(lasagne) == nil)
    #expect(meals.move(lasagne, before: nil) == nil)
    meals.askToDelete(lasagne)
    meals.cancelDeleting()
    meals.shown()

    #expect(copyPlace.lastCopy == moment(14, 32))
    #expect(copyPlace.stopped == nil)
    #expect(try Data(contentsOf: places.meals) == bytesBefore)

    let restore = try makeKeepingPlaceUnwritable(places.meals)
    defer { restore() }
    #expect(meals.add(name: "Pizza", link: "") == .notKept)
    #expect(copyPlace.lastCopy == moment(14, 32))
}

@MainActor
@Test("a meal added where the copy place cannot be written is kept and is not refused")
func aMealAddedWhereTheCopyPlaceCannotBeWrittenIsKept() throws {
    let places = Places()
    let copyPlace = places.copyPlace(asking: laterMinuteEachTime(from: moment(14, 32)))
    let meals = places.mealsScreen(copyingTo: copyPlace)
    let directory = freshDirectory()
    try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
    try FileManager.default.setAttributes(
        [.posixPermissions: 0o500], ofItemAtPath: directory.path)
    defer {
        try? FileManager.default.setAttributes(
            [.posixPermissions: 0o700], ofItemAtPath: directory.path)
    }
    places.commitmentsScreen(copyingTo: copyPlace).givenAsCopyPlace(directory)

    #expect(meals.add(name: "Lasagne", link: "") == nil)
    #expect(places.mealsScreen().others.map(\.name) == ["Lasagne"])
    #expect(
        copyPlace.stopped == CopyPlace.Stopped(stop: .folderCannotBeWritten, since: moment(14, 32)))
}

@MainActor
@Test("a take-out hands out the file at the meal place byte-for-byte under the name it lies under")
func aTakeOutHandsOutTheFileAtTheMealPlace() throws {
    let places = Places()
    let meals = places.mealsScreen()
    meals.add(name: "Lasagne", link: "")
    meals.select(try meal("Lasagne", in: meals))
    try write(Data("not a record".utf8), to: places.record)

    let urls = try places.commitmentsScreen().takeOut(writingInto: freshDirectory()).get()

    #expect(urls.map(\.lastPathComponent).sorted() == ["meals.json", "record.json"])
    let handed = try #require(urls.first { $0.lastPathComponent == "meals.json" })
    #expect(try Data(contentsOf: handed) == Data(contentsOf: places.meals))
}

private func notRead(
    _ store: Copy.Store, _ cause: CommitmentsScreen.StoreNotRead.Cause = .couldNotBeRead
) -> CommitmentsScreen.StoreNotRead {
    CommitmentsScreen.StoreNotRead(store: store, cause: cause)
}

@MainActor
@Test(
    "a commitments screen offers a take-out over meals that cannot be read, naming them after the present ideas"
)
func aCommitmentsScreenOffersATakeOutOverMealsThatCannotBeRead() throws {
    let places = Places()
    try write(notMeals, to: places.meals)
    let screen = places.commitmentsScreen()
    #expect(screen.offersATakeOut)
    #expect(screen.storesNotRead == [notRead(.meals)])

    try write(notAPresentIdeaStore, to: places.presentIdeas)
    #expect(
        places.commitmentsScreen().storesNotRead == [notRead(.presentIdeas), notRead(.meals)])

    let later = Places()
    try write(laterMealBytes(), to: later.meals)
    #expect(
        later.commitmentsScreen().storesNotRead == [notRead(.meals, .writtenByALaterVersion)])

    let torn = Places()
    try write(Data("not a restore in progress".utf8), to: torn.restoreInProgress)
    torn.mealsScreen().add(name: "Lasagne", link: "")
    let three = [notRead(.record), notRead(.roster), notRead(.oneOffs)]
    #expect(torn.commitmentsScreen().storesNotRead == three)
    try write(notMeals, to: torn.meals)
    #expect(torn.commitmentsScreen().storesNotRead == three + [notRead(.meals)])
}

@MainActor
@Test(
    "a commitments screen that restored a copy saying nothing of meals still offers a take-out over meals that cannot be read"
)
func aCommitmentsScreenThatRestoredACopySayingNothingOfMealsStillOffersATakeOut() throws {
    let places = Places()
    try write(notMeals, to: places.meals)
    let screen = places.commitmentsScreen()

    #expect(screen.askToRestore(from: try pickedFile(holding: earlierFormCopyBytes(gymCopy()))) == nil)
    #expect(screen.confirmRestoring() == nil)

    #expect(screen.offersATakeOut)
    #expect(screen.storesNotRead == [notRead(.meals)])
    let urls = try screen.takeOut(writingInto: freshDirectory()).get()
    let handed = try #require(urls.first { $0.lastPathComponent == "meals.json" })
    #expect(try Data(contentsOf: handed) == notMeals)
}

@MainActor
@Test(
    "a commitments screen that restored a copy holding no meals over meals that cannot be read offers no take-out"
)
func aCommitmentsScreenThatRestoredACopyHoldingNoMealsOffersNoTakeOut() throws {
    let places = Places()
    let screen = places.commitmentsScreen()
    let file = try copyMade(by: screen, asOf: moment(14, 32))
    try write(notMeals, to: places.meals)
    screen.shown(asOf: wednesday)
    #expect(screen.askToRestore(from: file) == nil)
    #expect(screen.offersATakeOut)
    #expect(screen.storesNotRead == [notRead(.meals)])

    #expect(screen.confirmRestoring() == nil)

    #expect(!screen.offersATakeOut)
    #expect(screen.storesNotRead.isEmpty)
}

@MainActor
@Test(
    "a commitments screen asked for a take-out answers the meals' file after the present ideas' and before a save in progress"
)
func aCommitmentsScreenAskedForATakeOutAnswersTheMealsFileAfterThePresentIdeas() throws {
    let places = Places()
    try RosterStore(at: places.roster).add(gym)
    try PresentIdeaStore(at: places.presentIdeas).add(idea("Book voucher"), to: "kate")
    places.mealsScreen().add(name: "Lasagne", link: "")
    try write(
        Data("not a save in progress".utf8),
        to: SaveInProgress.place(besideRecordAt: places.record))
    let screen = places.commitmentsScreen()
    let directory = freshDirectory()

    let urls = try screen.takeOut(writingInto: directory).get()

    let expected = [
        places.roster, places.presentIdeas, places.meals,
        SaveInProgress.place(besideRecordAt: places.record),
    ].map(\.lastPathComponent)
    #expect(urls.map(\.lastPathComponent) == expected)
    let taken = try #require(urls.first?.deletingLastPathComponent())
    #expect(
        try FileManager.default.contentsOfDirectory(atPath: taken.path).sorted()
            == expected.sorted())
}

@MainActor
@Test("a take-out refused over the meal place names the meals and hands out none of the others")
func aTakeOutRefusedOverTheMealPlaceNamesTheMeals() throws {
    let places = Places()
    let notARoster = Data("not a roster".utf8)
    try write(notARoster, to: places.roster)
    try FileManager.default.createDirectory(at: places.meals, withIntermediateDirectories: true)
    let screen = places.commitmentsScreen()
    let directory = freshDirectory()

    let result = screen.takeOut(writingInto: directory)

    guard case .failure(let refusal) = result else {
        Issue.record("expected a take-out to be refused")
        return
    }
    #expect(refusal == .storeCouldNotBeRead)
    #expect(screen.refusedChange == .takingOut(.meals, .storeCouldNotBeRead))
    #expect(
        ((try? FileManager.default.contentsOfDirectory(atPath: directory.path)) ?? []).isEmpty)
    #expect(try Data(contentsOf: places.roster) == notARoster)
    #expect(try FileManager.default.contentsOfDirectory(atPath: places.meals.path).isEmpty)
}

@MainActor
@Test(
    "a Meals screen that cannot read its meals says a copy can be restored, and says nothing of it where they were written by a later version"
)
func aMealsScreenThatCannotReadItsMealsSaysACopyCanBeRestored() throws {
    let places = Places()
    try write(notMeals, to: places.mealsBesideRecord)
    let screen = MealsScreen(keepingMealsAt: places.mealsBesideRecord)
    #expect(screen.mealState != .kept)
    #expect(screen.saysACopyCanBeRestored)

    let later = Places()
    try write(laterMealBytes(), to: later.meals)
    #expect(!later.mealsScreen().saysACopyCanBeRestored)
    #expect(!Places().mealsScreen().saysACopyCanBeRestored)

    let dayScreen = places.dayScreen()
    #expect(!dayScreen.saysACopyCanBeRestored)

    try FileManager.default.removeItem(at: places.mealsBesideRecord)
    MealsScreen(keepingMealsAt: places.mealsBesideRecord).add(name: "Lasagne", link: "")
    screen.shown()
    #expect(!screen.saysACopyCanBeRestored)
}

@MainActor
@Test(
    "a commitments screen that cannot erase a removed commitment's records names the meals it cannot read too"
)
func aCommitmentsScreenThatCannotEraseARemovedCommitmentsRecordsNamesTheMealsItCannotReadToo()
    throws
{
    // `readPlaces` rebuilds `storesNotRead` by hand once the erase the migration owes at open
    // fails; the meals must not be dropped by that rebuild, and are named last.
    let places = Places()
    let gymIdentity = "11111111-1111-1111-1111-111111111111"
    let days = #"["monday","tuesday","wednesday","thursday","friday","saturday","sunday"]"#
    try write(
        Data(
            """
            {"version":5,"commitments":[{"commitment":{"name":"Gym",\
            "keptFrom":{"year":2026,"month":1,"day":1},"schedule":{"weekdays":\(days)},\
            "identity":"\(gymIdentity)"},"keptUntil":{"year":2026,"month":8,"day":30},\
            "removed":true,"category":null}]}
            """.utf8), to: places.roster)
    let removed = Commitment(
        identity: Commitment.Identity(gymIdentity)!, name: "Gym", schedule: allWeekdays,
        keptFrom: date(2026, 1, 1), kind: .tick)!
    let recordDirectory = freshDirectory()
    let record = recordDirectory.appendingPathComponent("record.json")
    try RecordStore(at: record).add(Tick(removed, on: date(2026, 8, 3))!)
    try FileManager.default.setAttributes(
        [.posixPermissions: 0o500], ofItemAtPath: recordDirectory.path)
    defer {
        try? FileManager.default.setAttributes(
            [.posixPermissions: 0o700], ofItemAtPath: recordDirectory.path)
    }
    try write(notAPresentIdeaStore, to: places.presentIdeas)
    try write(notMeals, to: places.meals)

    let screen = CommitmentsScreen(
        asOf: wednesday, keepingRosterAt: places.roster, keepingRecordAt: record,
        keepingOneOffsAt: places.oneOffs, keepingBirthdayTicksAt: places.birthday,
        keepingHappeningsAt: places.happenings, keepingPresentIdeasAt: places.presentIdeas,
        keepingMealsAt: places.meals)

    #expect(
        screen.storesNotRead == [
            notRead(.roster), notRead(.presentIdeas), notRead(.meals),
        ])
}
