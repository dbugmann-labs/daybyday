import Foundation
import Observation

/// The screen that lists the meals a person cooks. See `openspec/changes/add-meal/design.md`
/// § *The seam*.
@MainActor
@Observable
public final class MealsScreen {
    private let place: URL
    private var store: MealStore?

    public private(set) var selected: [Meal] = []
    public private(set) var others: [Meal] = []
    public private(set) var mealState: RosterState = .kept

    public init(keepingMealsAt mealPlace: URL) {
        self.place = mealPlace
        self.store = try? MealStore(at: mealPlace)
        form()
    }

    public func shown() {}

    /// Adds a meal of `name` and `link`, last. `nil` where it is kept.
    @discardableResult
    public func add(name: String, link: String) -> MealRefusal? {
        let meal = Meal(
            name: Blank.trimmed(name),
            link: Blank.saysNothing(link) ? nil : Blank.trimmed(link))
        try? store?.add(meal)
        form()
        return nil
    }

    /// Puts `meal` last among the selected ones.
    @discardableResult
    public func select(_ meal: Meal) -> MealRefusal? {
        try? store?.select(meal.identity)
        form()
        return nil
    }

    /// Takes `meal` out of the selected ones.
    @discardableResult
    public func takeBack(_ meal: Meal) -> MealRefusal? {
        try? store?.takeBack(meal.identity)
        form()
        return nil
    }

    /// The two groups, from what the store holds.
    private func form() {
        let meals = store?.meals ?? []
        let selectedIdentities = store?.selected ?? []
        selected = selectedIdentities.compactMap { identity in
            meals.first { $0.identity == identity }
        }
        others = meals.filter { !selectedIdentities.contains($0.identity) }
    }

    public static var mealPlace: URL {
        let applicationSupport = FileManager.default.urls(
            for: .applicationSupportDirectory, in: .userDomainMask)[0]
        return applicationSupport
            .appendingPathComponent("DayByDay", isDirectory: true)
            .appendingPathComponent("meals.json")
    }
}
