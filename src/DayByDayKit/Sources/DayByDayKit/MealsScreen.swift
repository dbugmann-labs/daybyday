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
    public private(set) var refusal: MealRefusal?

    public init(keepingMealsAt mealPlace: URL) {
        self.place = mealPlace
        read()
    }

    /// The app has come back to the page: reads the meal place again.
    public func shown() {
        refusal = nil
        read()
    }

    /// A field of the meal sheet has been edited.
    public func fieldEdited() {
        refusal = nil
    }

    /// The meal sheet has been closed.
    public func sheetClosed() {
        refusal = nil
    }

    /// Adds a meal of `name` and `link`, last in the whole list and not selected. `nil` where it
    /// is kept; otherwise why not, and nothing written. Where both are refused, the name is.
    @discardableResult
    public func add(name: String, link: String) -> MealRefusal? {
        let name = Blank.trimmed(name)
        let link = Blank.saysNothing(link) ? nil : Blank.trimmed(link)
        guard !name.isEmpty else {
            return refuse(.namesNothing)
        }
        if let held = (selected + others).first(where: { $0.name.lowercased() == name.lowercased() })
        {
            return refuse(.nameAlreadyInUse(held.name))
        }
        if let link, !WebAddress.readsAsAWebAddress(link) {
            return refuse(.linkIsNotAWebAddress)
        }
        guard let store, (try? store.add(Meal(name: name, link: link))) != nil else {
            return refuse(.notKept)
        }
        return kept()
    }

    /// Changes `meal` to `name` and `link` where it stands.
    @discardableResult
    public func change(_ meal: Meal, name: String, link: String) -> MealRefusal? {
        let name = Blank.trimmed(name)
        let link = Blank.saysNothing(link) ? nil : Blank.trimmed(link)
        if let other = (selected + others).first(where: {
            $0.identity != meal.identity && $0.name.lowercased() == name.lowercased()
        }) {
            return refuse(.nameAlreadyInUse(other.name))
        }
        guard let held = listed(meal), let store,
            (try? store.change(Meal(identity: held.identity, name: name, link: link))) != nil
        else {
            return nil
        }
        return kept()
    }

    /// Puts `meal` last among the selected ones.
    @discardableResult
    public func select(_ meal: Meal) -> MealRefusal? {
        guard others.contains(where: { $0.identity == meal.identity }) else {
            return nil
        }
        guard let store, (try? store.select(meal.identity)) != nil else {
            return refuse(.notKept)
        }
        return kept()
    }

    /// Takes `meal` out of the selected ones.
    @discardableResult
    public func takeBack(_ meal: Meal) -> MealRefusal? {
        guard selected.contains(where: { $0.identity == meal.identity }) else {
            return nil
        }
        guard let store, (try? store.takeBack(meal.identity)) != nil else {
            return refuse(.notKept)
        }
        return kept()
    }

    /// The meal this screen lists under `meal`'s identity, in either group.
    private func listed(_ meal: Meal) -> Meal? {
        (selected + others).first { $0.identity == meal.identity }
    }

    /// What a kept ask leaves behind: no refusal, and the groups as the place now holds them.
    private func kept() -> MealRefusal? {
        refusal = nil
        form()
        return nil
    }

    private func refuse(_ refusal: MealRefusal) -> MealRefusal {
        self.refusal = refusal
        return refusal
    }

    /// Reads the meal place afresh.
    private func read() {
        do {
            store = try MealStore(at: place)
            mealState = .kept
        } catch MealStoreError.laterForm {
            store = nil
            mealState = .writtenByALaterVersion
        } catch {
            store = nil
            mealState = .notKept
        }
        form()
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
