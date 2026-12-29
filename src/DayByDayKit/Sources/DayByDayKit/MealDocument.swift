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

    /// Re-forms the meals and the selected ones, keeping each part exactly as written: `nil`, and
    /// nothing mended, where the app could not have kept what is here.
    func formMeals() -> (meals: [Meal], selected: [Meal.Identity])? {
        guard version >= 1 else {
            return nil
        }
        var formed: [Meal] = []
        var identities: Set<Meal.Identity> = []
        var names: Set<String> = []
        for record in meals {
            guard let identity = Meal.Identity(record.identity),
                !Blank.saysNothing(record.name), Blank.trimmed(record.name) == record.name,
                record.link.map(Self.couldBeKept) ?? true,
                identities.insert(identity).inserted,
                names.insert(record.name.lowercased()).inserted
            else {
                return nil
            }
            formed.append(Meal(identity: identity, name: record.name, link: record.link))
        }
        var chosen: [Meal.Identity] = []
        var unchosen = identities
        for record in selected {
            guard let identity = Meal.Identity(record), unchosen.remove(identity) != nil else {
                return nil
            }
            chosen.append(identity)
        }
        return (formed, chosen)
    }

    private static func couldBeKept(_ link: String) -> Bool {
        Blank.trimmed(link) == link && WebAddress.readsAsAWebAddress(link)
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
