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
