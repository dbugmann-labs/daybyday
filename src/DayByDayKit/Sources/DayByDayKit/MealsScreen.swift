import Foundation
import Observation

/// The screen that lists the meals a person cooks. See `openspec/changes/add-meal/design.md`
/// § *The seam*.
@MainActor
@Observable
public final class MealsScreen {
    private let place: URL

    public private(set) var selected: [Meal] = []
    public private(set) var others: [Meal] = []
    public private(set) var mealState: RosterState = .kept

    public init(keepingMealsAt mealPlace: URL) {
        self.place = mealPlace
    }

    public func shown() {}

    public static var mealPlace: URL {
        let applicationSupport = FileManager.default.urls(
            for: .applicationSupportDirectory, in: .userDomainMask)[0]
        return applicationSupport
            .appendingPathComponent("DayByDay", isDirectory: true)
            .appendingPathComponent("meals.json")
    }
}
