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
}
