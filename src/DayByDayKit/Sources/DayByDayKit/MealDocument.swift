import Foundation

/// The form a `MealStore` writes to and reads from disk, shaped by hand as `HappeningDocument` is.
/// `meals` is the whole list in its order, `selected` the identities of the selected meals in
/// theirs; a missing link is left out. `openspec/changes/add-meal/design.md` § *Two orders, in one
/// file, from its first form*.
struct MealDocument: Codable {
    static let currentVersion = 1

    var version: Int
    var meals: [MealRecord]
    var selected: [String]

    init(meals: [Meal], selected: [Meal.Identity]) {
        version = Self.currentVersion
        self.meals = meals.map {
            MealRecord(identity: $0.identity.uuidString, name: $0.name, link: $0.link)
        }
        self.selected = selected.map(\.uuidString)
    }
}

/// Reads only `version`, so a later form is told apart from a body this app cannot parse.
struct MealDocumentEnvelope: Decodable {
    var version: Int
}

struct MealRecord: Codable {
    var identity: String
    var name: String
    var link: String?
}
