public enum Weekday: Hashable, Sendable {
    case monday
    case tuesday
    case wednesday
    case thursday
    case friday
    case saturday
    case sunday

    /// Numbers Sunday as 1, as `Foundation.Calendar`'s weekday component does.
    private static let byFoundationWeekday: [Int: Weekday] = [
        1: .sunday,
        2: .monday,
        3: .tuesday,
        4: .wednesday,
        5: .thursday,
        6: .friday,
        7: .saturday,
    ]

    /// This day's place in a week running Monday through Sunday, Monday being 0.
    var placeFromMonday: Int {
        switch self {
        case .monday: 0
        case .tuesday: 1
        case .wednesday: 2
        case .thursday: 3
        case .friday: 4
        case .saturday: 5
        case .sunday: 6
        }
    }

    init(foundationWeekday: Int) {
        self = Self.byFoundationWeekday[foundationWeekday]!
    }
}
