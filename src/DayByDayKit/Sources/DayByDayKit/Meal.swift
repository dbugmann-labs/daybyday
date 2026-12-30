import Foundation

/// A meal a person cooks: a name, a link if it has one, and an identity of its own. See
/// `openspec/changes/add-meal/design.md` § *The seam*.
public struct Meal: Hashable, Sendable {
    public struct Identity: Hashable, Sendable {
        private let value: UUID

        fileprivate init() {
            value = UUID()
        }

        init?(_ uuidString: String) {
            guard let value = UUID(uuidString: uuidString) else {
                return nil
            }
            self.value = value
        }

        var uuidString: String { value.uuidString }
    }

    public let identity: Identity
    public let name: String
    public let link: String?

    /// The address a tap on the link opens, `nil` where there is no link.
    public var opens: URL? { link.flatMap { URL(string: WebAddress.kept($0)) } }

    init(identity: Identity, name: String, link: String?) {
        self.identity = identity
        self.name = name
        self.link = link
    }

    /// A new meal of `name` and `link`, both already trimmed, with an identity of its own.
    init(name: String, link: String?) {
        self.identity = Identity()
        self.name = name
        self.link = link
    }
}

/// Every meal held: the whole list in its order, and the identities of the selected ones in theirs.
/// `openspec/changes/carry-meals-in-a-copy/design.md` § *The seam*.
public struct Meals: Hashable, Sendable {
    public let all: [Meal]
    public let selected: [Meal.Identity]

    public init() {
        self.all = []
        self.selected = []
    }

    init(all: [Meal], selected: [Meal.Identity]) {
        self.all = all
        self.selected = selected
    }
}

public enum MealRefusal: Error, Equatable, Sendable {
    case namesNothing, nameAlreadyInUse(String), linkIsNotAWebAddress, notKept
}
