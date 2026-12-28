/// What a month calendar says of one day the look-back counts —
/// `openspec/changes/add-month-calendar/design.md` § *The seam*.
public enum DayOutcome: Hashable, Sendable {
    case kept, missed, declined, notDue
}

extension LookBack {
    /// One calendar month of a look-back: its month line, where it has one, and the week lines
    /// that stand in it.
    public struct Month: Hashable, Sendable {
        public let inWords: String
        /// `nil` where the month has no month line.
        public let fraction: String?
        public let declinedInWords: String?
        /// Newest week first.
        public let weeks: [Week]

        /// The month's days in rows of seven, Monday first, a place outside the month holding
        /// none. Formed on being read, not with the look-back — `design.md` § *What is computed
        /// when*.
        public var rows: [[Day?]] { [] }

        /// This month as a number's, a total's or a note's look-back says it: no month line, no
        /// declined count and no week line.
        var namedAlone: Month {
            Month(inWords: inWords, fraction: nil, declinedInWords: nil, weeks: [])
        }
    }

    /// One week line: the week's span and its fraction.
    public struct Week: Hashable, Sendable {
        public let inWords: String
        public let fraction: String
    }

    /// One day of a month calendar.
    public struct Day: Hashable, Sendable {
        private let date: CalendarDate
        private let reading: DayReading
        public let isToday: Bool

        public var number: Int { date.day }
        public var isCounted: Bool { reading != .uncounted }
        public var outcome: DayOutcome? {
            if case .outcome(let outcome) = reading { outcome } else { nil }
        }
        public var inWords: String { LookBackWords.day(date) }
    }
}
