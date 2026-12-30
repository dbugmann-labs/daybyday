import Foundation

/// Meals kept at a place, across the app being closed and opened again. See
/// `openspec/changes/add-meal/design.md`: one screen writes this place, so there is no guard
/// against a second writer.
final class MealStore {
    private let place: URL

    /// The whole list, in the order the meals were added, but for the moves made in it.
    private(set) var meals: [Meal] = []

    /// The identities of the selected meals, in the order they were selected, but for the moves
    /// made among them.
    private(set) var selected: [Meal.Identity] = []

    /// Opens the store kept at `place`, reading what is there. A place where nothing has been kept
    /// opens holding no meal.
    init(at place: URL) throws {
        self.place = place

        guard FileManager.default.fileExists(atPath: place.path) else {
            return
        }
        let data = try Data(contentsOf: place)
        let version = try JSONDecoder().decode(MealDocumentEnvelope.self, from: data).version
        guard version <= MealDocument.currentVersion else {
            throw MealStoreError.laterForm(at: place, version: version)
        }
        let document = try JSONDecoder().decode(MealDocument.self, from: data)
        guard let formed = document.formMeals() else {
            throw MealStoreError.notAStore(at: place)
        }
        meals = formed.all
        selected = formed.selected
    }

    /// Everything held, as a copy holds it.
    var all: Meals { Meals(all: meals, selected: selected) }

    func add(_ meal: Meal) throws {
        try write(meals + [meal], selected)
    }

    /// Puts `meal` where the one of its identity stands.
    func change(_ meal: Meal) throws {
        try write(meals.map { $0.identity == meal.identity ? meal : $0 }, selected)
    }

    /// Takes the meal out of the list and out of the selected ones, in the one write: an identity
    /// left selected would make the place one that cannot be read.
    func delete(_ meal: Meal.Identity) throws {
        try write(meals.filter { $0.identity != meal }, selected.filter { $0 != meal })
    }

    func select(_ meal: Meal.Identity) throws {
        try write(meals, selected + [meal])
    }

    func takeBack(_ meal: Meal.Identity) throws {
        try write(meals, selected.filter { $0 != meal })
    }

    /// Puts the meal of `identity` directly before `next` in the order of its group: that of the
    /// selected ones for a selected meal, and the whole list for any other. Where `next` is `nil`,
    /// it goes last of its group.
    func move(_ identity: Meal.Identity, before next: Meal.Identity?) throws {
        if selected.contains(identity) {
            var reordered = selected.filter { $0 != identity }
            let index = next.flatMap { reordered.firstIndex(of: $0) } ?? reordered.endIndex
            reordered.insert(identity, at: index)
            try write(meals, reordered)
        } else {
            guard let meal = meals.first(where: { $0.identity == identity }) else {
                return
            }
            var reordered = meals.filter { $0.identity != identity }
            // To the end is directly after the last that is not selected, before any hidden one
            // standing behind it.
            let index =
                next.flatMap { next in reordered.firstIndex { $0.identity == next } }
                ?? reordered.lastIndex { !selected.contains($0.identity) }.map { $0 + 1 }
                ?? reordered.endIndex
            reordered.insert(meal, at: index)
            try write(reordered, selected)
        }
    }

    /// Writes the whole document. What is held changes only after the place took it.
    private func write(_ meals: [Meal], _ selected: [Meal.Identity]) throws {
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.sortedKeys]
        let data = try encoder.encode(MealDocument(Meals(all: meals, selected: selected)))
        try FileManager.default.createDirectory(
            at: place.deletingLastPathComponent(), withIntermediateDirectories: true)
        try data.write(to: place, options: .atomic)

        self.meals = meals
        self.selected = selected
    }
}

enum MealStoreError: Error, Equatable {
    /// What is at `place` holds what the app could not have kept.
    case notAStore(at: URL)
    /// A store in a form later than this app writes; `version` is the form found.
    case laterForm(at: URL, version: Int)
}
