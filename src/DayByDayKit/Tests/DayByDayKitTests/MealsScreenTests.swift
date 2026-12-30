import Foundation
import Testing

@testable import DayByDayKit

@MainActor
@Test("the meal place is a file of the app's own under Application Support, the same every time")
func theMealPlaceIsAFileOfTheAppsOwnUnderApplicationSupportTheSameEveryTime() {
    let first = MealsScreen.mealPlace
    let second = MealsScreen.mealPlace
    #expect(first == second)

    let applicationSupport = FileManager.default.urls(
        for: .applicationSupportDirectory, in: .userDomainMask)[0]
    #expect(first.path.hasPrefix(applicationSupport.path))
    let containingDirectory = first.deletingLastPathComponent()
    #expect(containingDirectory != applicationSupport)
    #expect(containingDirectory.path.hasPrefix(applicationSupport.path))

    let caches = FileManager.default.urls(for: .cachesDirectory, in: .userDomainMask)[0]
    #expect(!first.path.hasPrefix(caches.path))
    #expect(!first.path.hasPrefix(FileManager.default.temporaryDirectory.path))

    let others: Set<URL> = [
        DayScreen.recordPlace, DayScreen.rosterPlace, DayScreen.oneOffPlace,
        DayScreen.birthdayPlace, DayScreen.happeningPlace, BirthdaysScreen.presentIdeaPlace,
    ]
    #expect(others.count == 6)
    #expect(!others.contains(first))
}

/// A meal place where nothing has been kept, in a directory of its own.
private func freshPlace() -> URL {
    FileManager.default.temporaryDirectory
        .appendingPathComponent(UUID().uuidString, isDirectory: true)
        .appendingPathComponent("meals.json")
}

@MainActor
@Test("a Meals screen opened where no meal has been kept lists none and writes nothing")
func aMealsScreenOpenedWhereNoMealHasBeenKeptListsNoneAndWritesNothing() {
    let place = freshPlace()
    let screen = MealsScreen(keepingMealsAt: place)
    screen.shown()

    #expect(screen.selected.isEmpty)
    #expect(screen.others.isEmpty)
    #expect(screen.mealState == .kept)
    #expect(!FileManager.default.fileExists(atPath: place.path))
    #expect(!FileManager.default.fileExists(atPath: place.deletingLastPathComponent().path))
}

/// The meal `screen` lists under `name`, in either group.
@MainActor
private func meal(_ name: String, in screen: MealsScreen) throws -> Meal {
    try #require((screen.selected + screen.others).first { $0.name == name })
}

@MainActor
@Test("a meal added from a name and a link holds both as typed, with the blank space around them trimmed")
func aMealAddedFromANameAndALinkHoldsBothAsTypedWithTheBlankSpaceAroundThemTrimmed() throws {
    let screen = MealsScreen(keepingMealsAt: freshPlace())
    screen.add(name: " Chili sin Carne ", link: " Example.com/chili ")

    #expect(screen.others.count == 1)
    let chili = try #require(screen.others.first)
    #expect(chili.name == "Chili sin Carne")
    #expect(chili.link == "Example.com/chili")

    screen.add(name: "Ofengemüse", link: "")
    screen.add(name: "Pizza", link: " \t ")
    #expect(try meal("Ofengemüse", in: screen).link == nil)
    #expect(try meal("Pizza", in: screen).link == nil)

    let long = String(repeating: "a", count: 1000)
    screen.add(name: long, link: "")
    #expect(try meal(long, in: screen).name.count == 1000)
}

@MainActor
@Test("a meal's link opens with https:// in front where it names neither http nor https, and stays as typed")
func aMealsLinkOpensWithHttpsInFrontWhereItNamesNeitherHttpNorHttpsAndStaysAsTyped() throws {
    let screen = MealsScreen(keepingMealsAt: freshPlace())
    screen.add(name: "Risotto", link: "example.com/risotto")
    let risotto = try meal("Risotto", in: screen)
    #expect(risotto.link == "example.com/risotto")
    #expect(risotto.opens?.absoluteString == "https://example.com/risotto")

    screen.add(name: "Chili", link: "HTTP://Example.com/chili?for=4#top")
    let chili = try meal("Chili", in: screen)
    #expect(chili.link == "HTTP://Example.com/chili?for=4#top")
    #expect(chili.opens?.absoluteString == "HTTP://Example.com/chili?for=4#top")

    screen.add(name: "Lasagne", link: "https://example.com/lasagne")
    #expect(try meal("Lasagne", in: screen).opens?.absoluteString == "https://example.com/lasagne")

    screen.add(name: "Pizza", link: "")
    #expect(try meal("Pizza", in: screen).opens == nil)
}

@MainActor
@Test("a meal keeps its identity when it is selected, taken back and read again")
func aMealKeepsItsIdentityWhenItIsSelectedTakenBackAndReadAgain() throws {
    let place = freshPlace()
    let screen = MealsScreen(keepingMealsAt: place)
    screen.add(name: "Lasagne", link: "")
    screen.add(name: "Risotto", link: "")
    let lasagne = try meal("Lasagne", in: screen).identity
    let risotto = try meal("Risotto", in: screen).identity

    screen.select(try meal("Risotto", in: screen))
    #expect(screen.selected.map(\.name) == ["Risotto"])
    #expect(lasagne != risotto)
    #expect(try meal("Risotto", in: screen).identity == risotto)

    screen.takeBack(try meal("Risotto", in: screen))
    #expect(screen.selected.isEmpty)
    #expect(try meal("Risotto", in: screen).identity == risotto)

    let reopened = MealsScreen(keepingMealsAt: place)
    #expect(try meal("Lasagne", in: reopened).identity == lasagne)
    #expect(try meal("Risotto", in: reopened).identity == risotto)
}

@MainActor
@Test("a meal added through a Meals screen stands last and not selected, and is there when it is opened again")
func aMealAddedThroughAMealsScreenStandsLastAndNotSelectedAndIsThereWhenItIsOpenedAgain() throws {
    let place = freshPlace()
    let screen = MealsScreen(keepingMealsAt: place)
    #expect(screen.add(name: "Lasagne", link: "") == nil)
    #expect(screen.add(name: "Risotto", link: "example.com/risotto") == nil)
    screen.select(try meal("Risotto", in: screen))
    #expect(screen.add(name: "Pizza", link: "") == nil)

    #expect(screen.others.map(\.name) == ["Lasagne", "Pizza"])
    #expect(screen.selected.map(\.name) == ["Risotto"])

    screen.takeBack(try meal("Risotto", in: screen))
    #expect(screen.others.map(\.name) == ["Lasagne", "Risotto", "Pizza"])

    let reopened = MealsScreen(keepingMealsAt: place)
    #expect(reopened.selected.isEmpty)
    #expect(reopened.others.map(\.name) == ["Lasagne", "Risotto", "Pizza"])
    #expect(try meal("Risotto", in: reopened).link == "example.com/risotto")
}

/// A Meals screen at a fresh place holding `names`, added in that order, then `selecting` in theirs.
@MainActor
private func screenHolding(
    _ names: [String], selecting: [String] = [], at place: URL = freshPlace()
) throws -> MealsScreen {
    let screen = MealsScreen(keepingMealsAt: place)
    for name in names {
        screen.add(name: name, link: "")
    }
    for name in selecting {
        screen.select(try meal(name, in: screen))
    }
    return screen
}

@MainActor
@Test("an add is refused for a name that says nothing, a name in use or a link that is not a web address, and writes nothing")
func anAddIsRefusedForANameThatSaysNothingANameInUseOrALinkThatIsNotAWebAddressAndWritesNothing() throws {
    let place = freshPlace()
    let screen = try screenHolding(["Lasagne", "Risotto"], selecting: ["Risotto"], at: place)
    let before = try Data(contentsOf: place)

    #expect(screen.add(name: " \t ", link: "") == .namesNothing)
    #expect(screen.add(name: " LASAGNE ", link: "") == .nameAlreadyInUse("Lasagne"))
    #expect(screen.add(name: "risotto", link: "") == .nameAlreadyInUse("Risotto"))
    for link in ["focaccia rezept", "focaccia", "ftp://example.com", "anna@example.com"] {
        #expect(screen.add(name: "Focaccia", link: link) == .linkIsNotAWebAddress, "\(link)")
    }
    #expect(try Data(contentsOf: place) == before)
    #expect(screen.others.map(\.name) == ["Lasagne"])
    #expect(screen.selected.map(\.name) == ["Risotto"])

    #expect(screen.add(name: "Lasagne verde", link: "") == nil)
}

@MainActor
@Test("an add whose name and link are both refused is refused for its name")
func anAddWhoseNameAndLinkAreBothRefusedIsRefusedForItsName() throws {
    let screen = try screenHolding(["Lasagne"])

    #expect(screen.add(name: "", link: "focaccia rezept") == .namesNothing)
    #expect(screen.add(name: "lasagne", link: "focaccia rezept") == .nameAlreadyInUse("Lasagne"))
}

@MainActor
@Test("a meal its place cannot take is refused as not kept and is not listed")
func aMealItsPlaceCannotTakeIsRefusedAsNotKeptAndIsNotListed() throws {
    let file = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
    try Data("not a directory".utf8).write(to: file)
    let screen = MealsScreen(keepingMealsAt: file.appendingPathComponent("meals.json"))

    #expect(screen.add(name: "Lasagne", link: "") == .notKept)
    #expect(screen.selected.isEmpty)
    #expect(screen.others.isEmpty)
}

@MainActor
@Test("meals selected stand in the order they were selected, and the others in the order they were added")
func mealsSelectedStandInTheOrderTheyWereSelectedAndTheOthersInTheOrderTheyWereAdded() throws {
    let place = freshPlace()
    let screen = try screenHolding(["Lasagne", "Risotto", "Ofengemüse", "Pizza"], at: place)

    #expect(screen.select(try meal("Ofengemüse", in: screen)) == nil)
    #expect(screen.select(try meal("Lasagne", in: screen)) == nil)
    #expect(screen.selected.map(\.name) == ["Ofengemüse", "Lasagne"])
    #expect(screen.others.map(\.name) == ["Risotto", "Pizza"])

    let reopened = MealsScreen(keepingMealsAt: place)
    #expect(reopened.selected == screen.selected)
    #expect(reopened.others == screen.others)
}

@MainActor
@Test("a meal taken back stands where it stood in the whole list, and selected again it is last")
func aMealTakenBackStandsWhereItStoodInTheWholeListAndSelectedAgainItIsLast() throws {
    let place = freshPlace()
    let screen = try screenHolding(
        ["Lasagne", "Risotto", "Ofengemüse", "Pizza"],
        selecting: ["Pizza", "Risotto", "Lasagne"], at: place)

    #expect(screen.takeBack(try meal("Risotto", in: screen)) == nil)
    #expect(screen.selected.map(\.name) == ["Pizza", "Lasagne"])
    #expect(screen.others.map(\.name) == ["Risotto", "Ofengemüse"])

    screen.takeBack(try meal("Pizza", in: screen))
    #expect(screen.others.map(\.name) == ["Risotto", "Ofengemüse", "Pizza"])

    screen.select(try meal("Risotto", in: screen))
    #expect(screen.selected.map(\.name) == ["Lasagne", "Risotto"])

    let reopened = MealsScreen(keepingMealsAt: place)
    #expect(reopened.selected == screen.selected)
    #expect(reopened.others == screen.others)
}

@MainActor
@Test("selecting a meal twice, or taking back one that is not selected, changes nothing and writes nothing")
func selectingAMealTwiceOrTakingBackOneThatIsNotSelectedChangesNothingAndWritesNothing() throws {
    let place = freshPlace()
    let screen = try screenHolding(
        ["Lasagne", "Risotto", "Pizza"], selecting: ["Lasagne", "Risotto"], at: place)
    #expect(screen.add(name: " ", link: "") == .namesNothing)
    let before = try Data(contentsOf: place)

    #expect(screen.select(try meal("Lasagne", in: screen)) == nil)
    #expect(screen.selected.map(\.name) == ["Lasagne", "Risotto"])

    #expect(screen.takeBack(try meal("Pizza", in: screen)) == nil)
    #expect(screen.others.map(\.name) == ["Pizza"])

    let another = try screenHolding(["Lasagne", "Pizza"], selecting: ["Lasagne"])
    #expect(screen.select(try meal("Pizza", in: another)) == nil)
    #expect(screen.takeBack(try meal("Lasagne", in: another)) == nil)
    #expect(screen.selected.map(\.name) == ["Lasagne", "Risotto"])
    #expect(screen.others.map(\.name) == ["Pizza"])

    #expect(try Data(contentsOf: place) == before)
    #expect(screen.refusal == .namesNothing)
}

@MainActor
@Test("a selecting or a taking back that cannot be kept is refused as not kept, and the meal stays where it was")
func aSelectingOrATakingBackThatCannotBeKeptIsRefusedAsNotKeptAndTheMealStaysWhereItWas() throws {
    let place = freshPlace()
    let screen = try screenHolding(
        ["Lasagne", "Risotto", "Pizza"], selecting: ["Pizza", "Lasagne"], at: place)
    let restore = try makeKeepingPlaceUnwritable(place)
    defer { restore() }

    #expect(screen.select(try meal("Risotto", in: screen)) == .notKept)
    #expect(screen.others.map(\.name) == ["Risotto"])

    #expect(screen.takeBack(try meal("Pizza", in: screen)) == .notKept)
    #expect(screen.selected.map(\.name) == ["Pizza", "Lasagne"])

    let reopened = MealsScreen(keepingMealsAt: place)
    #expect(reopened.selected.map(\.name) == ["Pizza", "Lasagne"])
    #expect(reopened.others.map(\.name) == ["Risotto"])
}

@MainActor
@Test("a meal or a selecting refused as not kept does not come back with the next one kept")
func aMealOrASelectingRefusedAsNotKeptDoesNotComeBackWithTheNextOneKept() throws {
    let place = freshPlace()
    let screen = try screenHolding(["Lasagne", "Risotto"], at: place)
    let restore = try makeKeepingPlaceUnwritable(place)
    defer { restore() }

    #expect(screen.add(name: "Pizza", link: "") == .notKept)
    #expect(screen.select(try meal("Risotto", in: screen)) == .notKept)
    restore()
    #expect(screen.add(name: "Focaccia", link: "") == nil)
    #expect(screen.select(try meal("Lasagne", in: screen)) == nil)

    let reopened = MealsScreen(keepingMealsAt: place)
    for held in [screen, reopened] {
        #expect(held.selected.map(\.name) == ["Lasagne"])
        #expect(held.others.map(\.name) == ["Risotto", "Focaccia"])
    }
}

@MainActor
@Test("what a Meals screen tells ends when a field is edited, the sheet closes, the next ask is kept or the screen is shown again")
func whatAMealsScreenTellsEndsWhenAFieldIsEditedTheSheetClosesTheNextAskIsKeptOrTheScreenIsShownAgain() throws {
    let screen = try screenHolding(["Lasagne"])

    screen.add(name: "", link: "")
    #expect(screen.refusal == .namesNothing)
    screen.fieldEdited()
    #expect(screen.refusal == nil)

    screen.add(name: "", link: "")
    screen.sheetClosed()
    #expect(screen.refusal == nil)

    screen.add(name: "", link: "")
    screen.shown()
    #expect(screen.refusal == nil)

    screen.add(name: "", link: "")
    screen.add(name: "Focaccia", link: "focaccia rezept")
    #expect(screen.refusal == .linkIsNotAWebAddress)

    screen.add(name: "", link: "")
    screen.add(name: "Pizza", link: "")
    #expect(screen.refusal == nil)

    screen.add(name: "", link: "")
    screen.select(try meal("Lasagne", in: screen))
    #expect(screen.refusal == nil)

    screen.add(name: "", link: "")
    screen.takeBack(try meal("Lasagne", in: screen))
    #expect(screen.refusal == nil)
}

/// Bytes that are not what meals are written as.
private let unreadableBytes = Data("not meals".utf8)

/// Writes `data` at `place`, making its directory.
private func write(_ data: Data, at place: URL) throws {
    try FileManager.default.createDirectory(
        at: place.deletingLastPathComponent(), withIntermediateDirectories: true)
    try data.write(to: place)
}

@MainActor
@Test("a Meals screen that cannot read its meal place lists no meal and leaves the place as it was")
func aMealsScreenThatCannotReadItsMealPlaceListsNoMealAndLeavesThePlaceAsItWas() throws {
    let place = freshPlace()
    try write(unreadableBytes, at: place)
    let screen = MealsScreen(keepingMealsAt: place)
    let refusal = screen.add(name: "Lasagne", link: "")

    #expect(screen.selected.isEmpty)
    #expect(screen.others.isEmpty)
    #expect(screen.mealState == .notKept)
    #expect(refusal == .notKept)
    #expect(try Data(contentsOf: place) == unreadableBytes)
}

@MainActor
@Test("a meal place written by a later version makes a Meals screen that says so")
func aMealPlaceWrittenByALaterVersionMakesAMealsScreenThatSaysSo() throws {
    let place = freshPlace()
    let later = Data(#"{"version":2,"meals":"a shape this app does not know"}"#.utf8)
    try write(later, at: place)
    let screen = MealsScreen(keepingMealsAt: place)

    #expect(screen.selected.isEmpty)
    #expect(screen.others.isEmpty)
    #expect(screen.mealState == .writtenByALaterVersion)
    #expect(screen.add(name: "Lasagne", link: "") == .notKept)
    #expect(try Data(contentsOf: place) == later)
}

@MainActor
@Test("a Meals screen that could not read its meal place reads it again when it is shown")
func aMealsScreenThatCouldNotReadItsMealPlaceReadsItAgainWhenItIsShown() throws {
    let place = freshPlace()
    try write(unreadableBytes, at: place)
    let screen = MealsScreen(keepingMealsAt: place)

    let another = freshPlace()
    _ = try screenHolding(["Lasagne", "Risotto"], selecting: ["Risotto"], at: another)
    try write(Data(contentsOf: another), at: place)
    screen.shown()
    #expect(screen.selected.map(\.name) == ["Risotto"])
    #expect(screen.others.map(\.name) == ["Lasagne"])
    #expect(screen.mealState == .kept)

    try write(unreadableBytes, at: place)
    screen.shown()
    #expect(screen.selected.isEmpty)
    #expect(screen.others.isEmpty)
    #expect(screen.mealState == .notKept)
}

private let firstIdentity = "11111111-1111-1111-1111-111111111111"
private let secondIdentity = "22222222-2222-2222-2222-222222222222"
private let thirdIdentity = "33333333-3333-3333-3333-333333333333"

/// Two meals in the form this app writes, "Lasagne" and "Risotto" unless said otherwise.
private func written(
    selected: [String] = [], secondIdentity second: String = secondIdentity,
    secondName: String = "Risotto", secondLink: String? = nil
) -> Data {
    let link = secondLink.map { #","link":"\#($0)""# } ?? ""
    let selected = selected.map { #""\#($0)""# }.joined(separator: ",")
    return Data(
        #"""
        {"meals":[{"identity":"\#(firstIdentity)","name":"Lasagne"},
        {"identity":"\#(second)","name":"\#(secondName)"\#(link)}],
        "selected":[\#(selected)],"version":1}
        """#.utf8)
}

@MainActor
@Test("meals that contradict themselves are refused whole and left as they were")
func mealsThatContradictThemselvesAreRefusedWholeAndLeftAsTheyWere() throws {
    // What the cases below are each one change away from is read.
    let sound = freshPlace()
    try write(written(selected: [secondIdentity]), at: sound)
    #expect(MealsScreen(keepingMealsAt: sound).selected.map(\.name) == ["Risotto"])

    let contradictions: [(String, Data)] = [
        ("an unknown selected meal", written(selected: [thirdIdentity])),
        ("a meal selected twice", written(selected: [secondIdentity, secondIdentity])),
        ("a name twice", written(secondName: "LASAGNE")),
        ("an identity twice", written(secondIdentity: firstIdentity)),
        ("an identity that is none", written(secondIdentity: "two")),
        ("a name of blank space", written(secondName: "  ")),
        ("a name with space at its ends", written(secondName: " Risotto ")),
        ("a link that is none", written(secondLink: "focaccia rezept")),
    ]
    for (what, data) in contradictions {
        let place = freshPlace()
        try write(data, at: place)
        let screen = MealsScreen(keepingMealsAt: place)

        #expect(screen.selected.isEmpty, "\(what)")
        #expect(screen.others.isEmpty, "\(what)")
        #expect(screen.mealState == .notKept, "\(what)")
        #expect(try Data(contentsOf: place) == data, "\(what)")
    }
}

@MainActor
@Test("a meal changed through a Meals screen keeps its identity, its group and its place in both orders")
func aMealChangedThroughAMealsScreenKeepsItsIdentityItsGroupAndItsPlaceInBothOrders() throws {
    let place = freshPlace()
    let screen = try screenHolding(
        ["Lasagne", "Risotto", "Ofengemüse", "Pizza"], selecting: ["Pizza", "Risotto"], at: place)
    let pizza = try meal("Pizza", in: screen)

    #expect(
        screen.change(pizza, name: " Pizza Margherita ", link: " example.com/pizza ") == nil)
    #expect(screen.selected.map(\.name) == ["Pizza Margherita", "Risotto"])
    #expect(screen.selected.first?.link == "example.com/pizza")
    #expect(screen.others.map(\.name) == ["Lasagne", "Ofengemüse"])
    #expect(try meal("Pizza Margherita", in: screen).identity == pizza.identity)

    screen.change(try meal("Lasagne", in: screen), name: "Lasagne verde", link: "")
    #expect(screen.others.map(\.name) == ["Lasagne verde", "Ofengemüse"])

    screen.takeBack(try meal("Pizza Margherita", in: screen))
    #expect(screen.others.map(\.name) == ["Lasagne verde", "Ofengemüse", "Pizza Margherita"])

    let reopened = MealsScreen(keepingMealsAt: place)
    #expect(reopened.selected == screen.selected)
    #expect(reopened.others == screen.others)
}

@MainActor
@Test("a change of a meal's link alone adds it, changes it or takes it away")
func aChangeOfAMealsLinkAloneAddsItChangesItOrTakesItAway() throws {
    let place = freshPlace()
    let screen = MealsScreen(keepingMealsAt: place)
    screen.add(name: "Lasagne", link: "")
    screen.add(name: "Risotto", link: "example.com/risotto")

    #expect(
        screen.change(
            try meal("Lasagne", in: screen), name: "Lasagne", link: "example.com/lasagne") == nil)
    let lasagne = try meal("Lasagne", in: screen)
    #expect(lasagne.link == "example.com/lasagne")
    #expect(lasagne.opens?.absoluteString == "https://example.com/lasagne")

    screen.change(try meal("Risotto", in: screen), name: "Risotto", link: "example.org/risotto")
    #expect(try meal("Risotto", in: screen).link == "example.org/risotto")

    screen.change(try meal("Risotto", in: screen), name: "Risotto", link: " \t ")
    #expect(try meal("Risotto", in: screen).link == nil)
    #expect(try meal("Risotto", in: screen).opens == nil)

    let reopened = MealsScreen(keepingMealsAt: place)
    #expect(reopened.selected == screen.selected)
    #expect(reopened.others == screen.others)
}

@MainActor
@Test("a change of the capitals of a meal's own name is kept, and another meal's name is refused")
func aChangeOfTheCapitalsOfAMealsOwnNameIsKeptAndAnotherMealsNameIsRefused() throws {
    let place = freshPlace()
    let screen = try screenHolding(["Lasagne", "Risotto"], selecting: ["Risotto"], at: place)

    #expect(screen.change(try meal("Lasagne", in: screen), name: "LASAGNE", link: "") == nil)
    #expect(screen.others.map(\.name) == ["LASAGNE"])

    #expect(
        screen.change(try meal("LASAGNE", in: screen), name: " risotto ", link: "")
            == .nameAlreadyInUse("Risotto"))
    #expect(screen.refusal == .nameAlreadyInUse("Risotto"))
    #expect(
        screen.change(try meal("Risotto", in: screen), name: "lasagne", link: "")
            == .nameAlreadyInUse("LASAGNE"))
    #expect(screen.refusal == .nameAlreadyInUse("LASAGNE"))

    let reopened = MealsScreen(keepingMealsAt: place)
    #expect(reopened.selected.map(\.name) == ["Risotto"])
    #expect(reopened.others.map(\.name) == ["LASAGNE"])
}

@MainActor
@Test("a change is refused for its name first and then for its link, and leaves the meal as it was")
func aChangeIsRefusedForItsNameFirstAndThenForItsLinkAndLeavesTheMealAsItWas() throws {
    let place = freshPlace()
    let screen = MealsScreen(keepingMealsAt: place)
    screen.add(name: "Lasagne", link: "example.com/lasagne")
    screen.add(name: "Risotto", link: "")
    let lasagne = try meal("Lasagne", in: screen)
    let before = try Data(contentsOf: place)

    #expect(screen.change(lasagne, name: " \t ", link: "focaccia rezept") == .namesNothing)
    #expect(screen.refusal == .namesNothing)
    #expect(
        screen.change(lasagne, name: "risotto", link: "focaccia rezept")
            == .nameAlreadyInUse("Risotto"))
    #expect(screen.refusal == .nameAlreadyInUse("Risotto"))
    #expect(
        screen.change(lasagne, name: "Lasagne verde", link: "focaccia rezept")
            == .linkIsNotAWebAddress)
    #expect(screen.refusal == .linkIsNotAWebAddress)
    #expect(
        screen.change(lasagne, name: "Lasagne", link: "focaccia rezept")
            == .linkIsNotAWebAddress)
    #expect(screen.refusal == .linkIsNotAWebAddress)

    #expect(try Data(contentsOf: place) == before)
    #expect(screen.selected.isEmpty)
    #expect(screen.others.map(\.name) == ["Lasagne", "Risotto"])
    #expect(screen.others.first?.link == "example.com/lasagne")
}

@MainActor
@Test("a change to the name and the link a meal has writes nothing and is not refused")
func aChangeToTheNameAndTheLinkAMealHasWritesNothingAndIsNotRefused() throws {
    let place = freshPlace()
    let screen = MealsScreen(keepingMealsAt: place)
    screen.add(name: "Lasagne", link: "example.com/lasagne")
    screen.add(name: "Risotto", link: "")
    #expect(screen.add(name: "", link: "") == .namesNothing)
    let restore = try makeKeepingPlaceUnwritable(place)
    defer { restore() }

    #expect(
        screen.change(
            try meal("Lasagne", in: screen), name: " Lasagne ", link: " example.com/lasagne ")
            == nil)
    #expect(
        screen.change(try meal("Risotto", in: screen), name: "Risotto", link: " \t ") == nil)
    #expect(screen.selected.isEmpty)
    #expect(screen.others.map(\.name) == ["Lasagne", "Risotto"])
    #expect(screen.others.map(\.link) == ["example.com/lasagne", nil])
    #expect(screen.refusal == .namesNothing)
}

@MainActor
@Test("a change its place cannot take is refused as not kept, and the meal stays as it was")
func aChangeItsPlaceCannotTakeIsRefusedAsNotKeptAndTheMealStaysAsItWas() throws {
    let place = freshPlace()
    let screen = try screenHolding(["Lasagne", "Risotto"], selecting: ["Risotto"], at: place)
    let restore = try makeKeepingPlaceUnwritable(place)
    defer { restore() }

    #expect(
        screen.change(
            try meal("Risotto", in: screen), name: "Risotto verde", link: "example.com/risotto")
            == .notKept)
    #expect(screen.refusal == .notKept)
    #expect(screen.selected.map(\.name) == ["Risotto"])
    #expect(screen.selected.first?.link == nil)
    #expect(screen.others.map(\.name) == ["Lasagne"])

    let reopened = MealsScreen(keepingMealsAt: place)
    #expect(reopened.selected == screen.selected)
    #expect(reopened.others == screen.others)
}

@MainActor
@Test("a change of a meal a Meals screen does not list is refused as not kept and writes nothing")
func aChangeOfAMealAMealsScreenDoesNotListIsRefusedAsNotKeptAndWritesNothing() throws {
    let place = freshPlace()
    let screen = try screenHolding(["Lasagne"], at: place)
    let lasagne = try meal("Lasagne", in: screen)
    let before = try Data(contentsOf: place)
    let another = try screenHolding(["Risotto"])

    #expect(
        screen.change(try meal("Risotto", in: another), name: "Risotto verde", link: "")
            == .notKept)
    #expect(screen.refusal == .notKept)
    #expect(screen.selected.isEmpty)
    #expect(screen.others.map(\.name) == ["Lasagne"])
    #expect(try Data(contentsOf: place) == before)

    try write(unreadableBytes, at: place)
    screen.shown()
    #expect(screen.change(lasagne, name: "Lasagne verde", link: "") == .notKept)
    #expect(screen.refusal == .notKept)
    #expect(try Data(contentsOf: place) == unreadableBytes)
}

@MainActor
@Test("asking to delete a meal changes nothing until it is confirmed, and a cancel changes nothing")
func askingToDeleteAMealChangesNothingUntilItIsConfirmedAndACancelChangesNothing() throws {
    let place = freshPlace()
    let screen = try screenHolding(["Lasagne", "Risotto"], selecting: ["Risotto"], at: place)
    let lasagne = try meal("Lasagne", in: screen)
    let risotto = try meal("Risotto", in: screen)
    let before = try Data(contentsOf: place)

    screen.askToDelete(risotto)
    #expect(screen.mealAwaitingDeletion == risotto)
    #expect(screen.selected == [risotto])
    #expect(screen.others == [lasagne])

    screen.askToDelete(lasagne)
    #expect(screen.mealAwaitingDeletion == lasagne)

    screen.cancelDeleting()
    #expect(screen.mealAwaitingDeletion == nil)
    #expect(screen.confirmDeleting() == nil)

    screen.askToDelete(risotto)
    screen.shown()
    #expect(screen.mealAwaitingDeletion == nil)
    #expect(screen.confirmDeleting() == nil)

    let another = try screenHolding(["Pizza"])
    screen.askToDelete(risotto)
    screen.askToDelete(try meal("Pizza", in: another))
    #expect(screen.mealAwaitingDeletion == nil)
    #expect(screen.confirmDeleting() == nil)

    #expect(screen.selected == [risotto])
    #expect(screen.others == [lasagne])
    #expect(try Data(contentsOf: place) == before)
}

@MainActor
@Test("a confirmed deletion takes a meal out of both orders, and every other meal stays where it stood")
func aConfirmedDeletionTakesAMealOutOfBothOrdersAndEveryOtherMealStaysWhereItStood() throws {
    let place = freshPlace()
    let screen = try screenHolding(
        ["Lasagne", "Risotto", "Ofengemüse", "Pizza"],
        selecting: ["Pizza", "Lasagne", "Risotto"], at: place)
    let lasagne = try meal("Lasagne", in: screen)

    screen.askToDelete(lasagne)
    #expect(screen.confirmDeleting() == nil)
    #expect(screen.mealAwaitingDeletion == nil)
    #expect(screen.selected.map(\.name) == ["Pizza", "Risotto"])
    #expect(screen.others.map(\.name) == ["Ofengemüse"])

    let reopened = MealsScreen(keepingMealsAt: place)
    #expect(reopened.selected == screen.selected)
    #expect(reopened.others == screen.others)

    screen.takeBack(try meal("Pizza", in: screen))
    screen.takeBack(try meal("Risotto", in: screen))
    #expect(screen.others.map(\.name) == ["Risotto", "Ofengemüse", "Pizza"])

    #expect(screen.add(name: "Lasagne", link: "") == nil)
    #expect(screen.others.map(\.name) == ["Risotto", "Ofengemüse", "Pizza", "Lasagne"])
    #expect(try meal("Lasagne", in: screen).identity != lasagne.identity)

    for name in ["Risotto", "Ofengemüse", "Pizza", "Lasagne"] {
        screen.askToDelete(try meal(name, in: screen))
        #expect(screen.confirmDeleting() == nil)
    }
    #expect(screen.selected.isEmpty)
    #expect(screen.others.isEmpty)

    let emptied = MealsScreen(keepingMealsAt: place)
    #expect(emptied.selected.isEmpty)
    #expect(emptied.others.isEmpty)
    #expect(emptied.mealState == .kept)
}

@MainActor
@Test("a deletion its place cannot keep is refused as not kept, and the meal stays where it was")
func aDeletionItsPlaceCannotKeepIsRefusedAsNotKeptAndTheMealStaysWhereItWas() throws {
    let place = freshPlace()
    let screen = try screenHolding(
        ["Lasagne", "Risotto", "Pizza"], selecting: ["Pizza", "Lasagne"], at: place)
    let restore = try makeKeepingPlaceUnwritable(place)
    defer { restore() }

    screen.askToDelete(try meal("Pizza", in: screen))
    #expect(screen.confirmDeleting() == .notKept)
    #expect(screen.refusal == .notKept)
    #expect(screen.mealAwaitingDeletion == nil)
    #expect(screen.selected.map(\.name) == ["Pizza", "Lasagne"])
    #expect(screen.others.map(\.name) == ["Risotto"])

    let reopened = MealsScreen(keepingMealsAt: place)
    #expect(reopened.selected == screen.selected)
    #expect(reopened.others == screen.others)
}

@MainActor
@Test("what a Meals screen tells of a change or a deletion ends with the next one that is kept, and not with a question")
func whatAMealsScreenTellsOfAChangeOrADeletionEndsWithTheNextOneThatIsKeptAndNotWithAQuestion() throws {
    let place = freshPlace()
    let screen = try screenHolding(["Lasagne", "Risotto"], at: place)

    screen.change(try meal("Lasagne", in: screen), name: "", link: "")
    screen.askToDelete(try meal("Risotto", in: screen))
    screen.cancelDeleting()
    #expect(screen.refusal == .namesNothing)

    screen.change(try meal("Lasagne", in: screen), name: "Lasagne verde", link: "")
    #expect(screen.refusal == nil)

    screen.change(try meal("Lasagne verde", in: screen), name: "", link: "")
    screen.askToDelete(try meal("Risotto", in: screen))
    #expect(screen.confirmDeleting() == nil)
    #expect(screen.refusal == nil)

    let restore = try makeKeepingPlaceUnwritable(place)
    defer { restore() }
    screen.askToDelete(try meal("Lasagne verde", in: screen))
    screen.confirmDeleting()
    #expect(screen.refusal == .notKept)
    screen.fieldEdited()
    #expect(screen.refusal == nil)
}

@MainActor
@Test("a selected meal moved stands before the one it is given or last of the selected ones, and the whole list stays as it was")
func aSelectedMealMovedStandsBeforeTheOneItIsGivenOrLastOfTheSelectedOnesAndTheWholeListStaysAsItWas() throws {
    let place = freshPlace()
    let screen = try screenHolding(
        ["Lasagne", "Risotto", "Ofengemüse", "Pizza"],
        selecting: ["Lasagne", "Pizza", "Risotto"], at: place)

    #expect(
        screen.move(try meal("Risotto", in: screen), before: try meal("Lasagne", in: screen))
            == nil)
    #expect(screen.selected.map(\.name) == ["Risotto", "Lasagne", "Pizza"])
    #expect(screen.others.map(\.name) == ["Ofengemüse"])

    screen.move(try meal("Risotto", in: screen), before: try meal("Pizza", in: screen))
    #expect(screen.selected.map(\.name) == ["Lasagne", "Risotto", "Pizza"])

    screen.move(try meal("Lasagne", in: screen), before: nil)
    #expect(screen.selected.map(\.name) == ["Risotto", "Pizza", "Lasagne"])

    let reopened = MealsScreen(keepingMealsAt: place)
    #expect(reopened.selected == screen.selected)
    #expect(reopened.others == screen.others)

    screen.select(try meal("Ofengemüse", in: screen))
    #expect(screen.selected.map(\.name) == ["Risotto", "Pizza", "Lasagne", "Ofengemüse"])

    for name in ["Risotto", "Pizza", "Lasagne", "Ofengemüse"] {
        screen.takeBack(try meal(name, in: screen))
    }
    #expect(screen.others.map(\.name) == ["Lasagne", "Risotto", "Ofengemüse", "Pizza"])
}

@MainActor
@Test("a meal moved among the others stands before the one it is given or last of them, and the selected ones stay as they were")
func aMealMovedAmongTheOthersStandsBeforeTheOneItIsGivenOrLastOfThemAndTheSelectedOnesStayAsTheyWere() throws {
    let place = freshPlace()
    let screen = MealsScreen(keepingMealsAt: place)
    for name in ["Chili", "Focaccia", "Lasagne", "Risotto"] {
        screen.add(name: name, link: "")
    }
    screen.add(name: "Pizza", link: "example.com/pizza")
    screen.select(try meal("Focaccia", in: screen))
    screen.select(try meal("Chili", in: screen))
    let pizza = try meal("Pizza", in: screen)

    #expect(screen.move(pizza, before: try meal("Lasagne", in: screen)) == nil)
    #expect(screen.others.map(\.name) == ["Pizza", "Lasagne", "Risotto"])
    #expect(screen.selected.map(\.name) == ["Focaccia", "Chili"])
    #expect(try meal("Pizza", in: screen).identity == pizza.identity)
    #expect(try meal("Pizza", in: screen).link == "example.com/pizza")

    screen.move(try meal("Pizza", in: screen), before: try meal("Risotto", in: screen))
    #expect(screen.others.map(\.name) == ["Lasagne", "Pizza", "Risotto"])

    screen.move(try meal("Lasagne", in: screen), before: nil)
    #expect(screen.others.map(\.name) == ["Pizza", "Risotto", "Lasagne"])

    let reopened = MealsScreen(keepingMealsAt: place)
    #expect(reopened.selected == screen.selected)
    #expect(reopened.others == screen.others)

    screen.add(name: "Ofengemüse", link: "")
    #expect(screen.others.map(\.name) == ["Pizza", "Risotto", "Lasagne", "Ofengemüse"])
}

@MainActor
@Test("a selected meal passed unseen by a move stands, once taken back, where it stood among the ones not moved")
func aSelectedMealPassedUnseenByAMoveStandsOnceTakenBackWhereItStoodAmongTheOnesNotMoved() throws {
    let names = ["Lasagne", "Risotto", "Ofengemüse", "Pizza", "Focaccia"]
    let screen = try screenHolding(names, selecting: ["Risotto", "Focaccia"])

    screen.move(try meal("Pizza", in: screen), before: try meal("Ofengemüse", in: screen))
    #expect(screen.others.map(\.name) == ["Lasagne", "Pizza", "Ofengemüse"])

    for name in ["Risotto", "Focaccia"] {
        screen.takeBack(try meal(name, in: screen))
    }
    #expect(screen.others.map(\.name) == ["Lasagne", "Risotto", "Pizza", "Ofengemüse", "Focaccia"])

    let alike = try screenHolding(names, selecting: ["Risotto", "Focaccia"])
    alike.move(try meal("Lasagne", in: alike), before: nil)
    #expect(alike.others.map(\.name) == ["Ofengemüse", "Pizza", "Lasagne"])

    for name in ["Risotto", "Focaccia"] {
        alike.takeBack(try meal(name, in: alike))
    }
    #expect(alike.others.map(\.name) == ["Risotto", "Ofengemüse", "Pizza", "Lasagne", "Focaccia"])
}

@MainActor
@Test("a move to where a meal already stands changes nothing and writes nothing")
func aMoveToWhereAMealAlreadyStandsChangesNothingAndWritesNothing() throws {
    let place = freshPlace()
    let screen = try screenHolding(
        ["Lasagne", "Risotto", "Ofengemüse", "Pizza", "Focaccia"],
        selecting: ["Risotto", "Focaccia"], at: place)
    #expect(screen.add(name: " \t ", link: "") == .namesNothing)
    let before = try Data(contentsOf: place)

    #expect(
        screen.move(try meal("Lasagne", in: screen), before: try meal("Ofengemüse", in: screen))
            == nil)
    #expect(
        screen.move(try meal("Lasagne", in: screen), before: try meal("Lasagne", in: screen))
            == nil)
    #expect(screen.move(try meal("Pizza", in: screen), before: nil) == nil)
    #expect(
        screen.move(try meal("Risotto", in: screen), before: try meal("Focaccia", in: screen))
            == nil)
    #expect(screen.move(try meal("Focaccia", in: screen), before: nil) == nil)
    #expect(screen.selected.map(\.name) == ["Risotto", "Focaccia"])
    #expect(screen.others.map(\.name) == ["Lasagne", "Ofengemüse", "Pizza"])
    #expect(try Data(contentsOf: place) == before)
    #expect(screen.refusal == .namesNothing)
}

@MainActor
@Test("a move of a meal a Meals screen does not list, or before one outside its group, changes nothing and writes nothing")
func aMoveOfAMealAMealsScreenDoesNotListOrBeforeOneOutsideItsGroupChangesNothingAndWritesNothing() throws {
    let place = freshPlace()
    let screen = try screenHolding(
        ["Lasagne", "Risotto", "Ofengemüse"], selecting: ["Risotto"], at: place)
    let lasagne = try meal("Lasagne", in: screen)
    let ofengemuese = try meal("Ofengemüse", in: screen)
    let before = try Data(contentsOf: place)

    #expect(screen.move(lasagne, before: try meal("Risotto", in: screen)) == nil)
    #expect(screen.selected.map(\.name) == ["Risotto"])
    #expect(screen.move(try meal("Risotto", in: screen), before: lasagne) == nil)
    #expect(screen.selected.map(\.name) == ["Risotto"])

    let another = try screenHolding(["Pizza"])
    let pizza = try meal("Pizza", in: another)
    #expect(screen.move(lasagne, before: pizza) == nil)
    #expect(screen.move(pizza, before: ofengemuese) == nil)
    #expect(screen.move(pizza, before: nil) == nil)
    #expect(screen.others.map(\.name) == ["Lasagne", "Ofengemüse"])
    #expect(try Data(contentsOf: place) == before)

    try write(unreadableBytes, at: place)
    screen.shown()
    #expect(screen.move(ofengemuese, before: lasagne) == nil)
    #expect(try Data(contentsOf: place) == unreadableBytes)
}

@MainActor
@Test("a move its place cannot keep is refused as not kept, and the meal stays where it was")
func aMoveItsPlaceCannotKeepIsRefusedAsNotKeptAndTheMealStaysWhereItWas() throws {
    let place = freshPlace()
    let screen = try screenHolding(
        ["Lasagne", "Risotto", "Ofengemüse", "Pizza"], selecting: ["Pizza", "Risotto"], at: place)
    let restore = try makeKeepingPlaceUnwritable(place)
    defer { restore() }

    #expect(
        screen.move(try meal("Risotto", in: screen), before: try meal("Pizza", in: screen))
            == .notKept)
    #expect(screen.selected.map(\.name) == ["Pizza", "Risotto"])

    #expect(
        screen.move(try meal("Ofengemüse", in: screen), before: try meal("Lasagne", in: screen))
            == .notKept)
    #expect(screen.others.map(\.name) == ["Lasagne", "Ofengemüse"])

    let reopened = MealsScreen(keepingMealsAt: place)
    #expect(reopened.selected == screen.selected)
    #expect(reopened.others == screen.others)
}

@MainActor
@Test("a move that cannot be kept is what a Meals screen then tells, and one that is kept leaves it telling nothing")
func aMoveThatCannotBeKeptIsWhatAMealsScreenThenTellsAndOneThatIsKeptLeavesItTellingNothing() throws {
    let place = freshPlace()
    let screen = try screenHolding(["Lasagne", "Risotto"], at: place)
    #expect(screen.add(name: "", link: "") == .namesNothing)
    let restore = try makeKeepingPlaceUnwritable(place)
    defer { restore() }

    screen.move(try meal("Risotto", in: screen), before: try meal("Lasagne", in: screen))
    #expect(screen.refusal == .notKept)

    restore()
    screen.move(try meal("Risotto", in: screen), before: try meal("Lasagne", in: screen))
    #expect(screen.refusal == nil)

    screen.add(name: "", link: "")
    screen.move(try meal("Lasagne", in: screen), before: try meal("Risotto", in: screen))
    #expect(screen.refusal == nil)
}
