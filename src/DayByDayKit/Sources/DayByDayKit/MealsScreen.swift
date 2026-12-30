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
    public private(set) var mealAwaitingDeletion: Meal?

    /// Whether this screen says a copy can be restored from Settings: exactly while its meals
    /// could not be read, and never where they were written by a later version of DayByDay. Words
    /// alone; reads no place and changes nothing.
    public var saysACopyCanBeRestored: Bool { mealState == .notKept }

    /// The copy place written to after every change kept here, `nil` where there is none.
    private let copyPlace: CopyPlace?

    public init(keepingMealsAt mealPlace: URL, copyingTo copyPlace: CopyPlace? = nil) {
        self.place = mealPlace
        self.copyPlace = copyPlace
        read()
    }

    /// The app has come back to the page: reads the meal place again.
    public func shown() {
        refusal = nil
        mealAwaitingDeletion = nil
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
        switch judge(name: name, link: link) {
        case .failure(let why):
            return refuse(why)
        case .success(let (name, link)):
            guard let store, (try? store.add(Meal(name: name, link: link))) != nil else {
                return refuse(.notKept)
            }
            return kept()
        }
    }

    /// Changes `meal` to `name` and `link` where it stands, judged as a new meal's are, save that
    /// its own name is not one in use.
    @discardableResult
    public func change(_ meal: Meal, name: String, link: String) -> MealRefusal? {
        switch judge(name: name, link: link, besides: meal.identity) {
        case .failure(let why):
            return refuse(why)
        case .success(let (name, link)):
            let held = listed(meal)
            // The same again asks for no change, so there is nothing a place could refuse.
            if let held, held.name == name, held.link == link {
                return nil
            }
            guard let held, let store,
                (try? store.change(Meal(identity: held.identity, name: name, link: link))) != nil
            else {
                return refuse(.notKept)
            }
            return kept()
        }
    }

    /// What a meal would hold of a typed name and link, or why it can hold neither. `own` is the
    /// meal whose name does not count as one in use.
    private func judge(
        name: String, link: String, besides own: Meal.Identity? = nil
    ) -> Result<(String, String?), MealRefusal> {
        let name = Blank.trimmed(name)
        let link = Blank.saysNothing(link) ? nil : Blank.trimmed(link)
        guard !name.isEmpty else {
            return .failure(.namesNothing)
        }
        if let held = (selected + others).first(where: {
            $0.identity != own && $0.name.lowercased() == name.lowercased()
        }) {
            return .failure(.nameAlreadyInUse(held.name))
        }
        if let link, !WebAddress.readsAsAWebAddress(link) {
            return .failure(.linkIsNotAWebAddress)
        }
        return .success((name, link))
    }

    /// Holds `meal` awaiting deletion, in place of any other: none where the screen does not list it.
    public func askToDelete(_ meal: Meal) {
        mealAwaitingDeletion = listed(meal)
    }

    public func cancelDeleting() {
        mealAwaitingDeletion = nil
    }

    @discardableResult
    public func confirmDeleting() -> MealRefusal? {
        guard let meal = mealAwaitingDeletion else {
            return nil
        }
        mealAwaitingDeletion = nil
        guard let store, (try? store.delete(meal.identity)) != nil else {
            return refuse(.notKept)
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

    /// Puts `meal` within its group, before `next` or, where it is `nil`, to the end. Asks for no
    /// change, and so for nothing to be written or told, where the screen does not list `meal`, or
    /// `next` is not of its group, or it already stands there.
    @discardableResult
    public func move(_ meal: Meal, before next: Meal?) -> MealRefusal? {
        let selectedOnes = selected.contains { $0.identity == meal.identity }
        let group = (selectedOnes ? selected : others).map(\.identity)
        guard let place = group.firstIndex(of: meal.identity),
            next.map({ group.contains($0.identity) }) ?? true
        else {
            return nil
        }
        // Its own place is judged in its group, not in the whole list, where a hidden meal may
        // stand between it and the one that follows.
        guard next?.identity != meal.identity,
            next?.identity != group.dropFirst(place + 1).first
        else {
            return nil
        }
        guard let store, (try? store.move(meal.identity, before: next?.identity)) != nil else {
            return refuse(.notKept)
        }
        return kept()
    }

    /// The meal this screen lists under `meal`'s identity, in either group.
    private func listed(_ meal: Meal) -> Meal? {
        (selected + others).first { $0.identity == meal.identity }
    }

    /// Where every ask that is kept ends, a move among them: no refusal, and the groups as the
    /// place now holds them, and a copy at the copy place.
    private func kept() -> MealRefusal? {
        refusal = nil
        form()
        copyPlace?.keptAChange()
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
