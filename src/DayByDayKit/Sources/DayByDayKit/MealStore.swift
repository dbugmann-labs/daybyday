import Foundation

/// Meals kept at a place, across the app being closed and opened again. See
/// `openspec/changes/add-meal/design.md`: one screen writes this place, so there is no guard
/// against a second writer.
final class MealStore {
    private let place: URL

    /// The whole list, in the order the meals were added.
    private(set) var meals: [Meal] = []

    /// The identities of the selected meals, in the order they were selected.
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
        meals = document.meals.compactMap { record in
            Meal.Identity(record.identity).map {
                Meal(identity: $0, name: record.name, link: record.link)
            }
        }
        selected = document.selected.compactMap(Meal.Identity.init)
    }

    func add(_ meal: Meal) throws {
        try write(meals + [meal], selected)
    }

    func select(_ meal: Meal.Identity) throws {
        try write(meals, selected + [meal])
    }

    func takeBack(_ meal: Meal.Identity) throws {
        try write(meals, selected.filter { $0 != meal })
    }

    /// Writes the whole document. What is held changes only after the place took it.
    private func write(_ meals: [Meal], _ selected: [Meal.Identity]) throws {
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.sortedKeys]
        let data = try encoder.encode(MealDocument(meals: meals, selected: selected))
        try FileManager.default.createDirectory(
            at: place.deletingLastPathComponent(), withIntermediateDirectories: true)
        try data.write(to: place, options: .atomic)

        self.meals = meals
        self.selected = selected
    }
}

enum MealStoreError: Error, Equatable {
    /// A store in a form later than this app writes; `version` is the form found.
    case laterForm(at: URL, version: Int)
}
