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
        let year: Int
        let month: Int
        /// The reading of each day of the month, the 1st first.
        let readings: [DayReading]
        let today: CalendarDate

        /// The month's days in rows of seven, Monday first, a place outside the month holding
        /// none. Formed on being read, not with the look-back — `design.md` § *What is computed
        /// when*.
        public var rows: [[Day?]] {
            let first = CalendarDate(year: year, month: month, day: 1)!
            // Off the weekday, not by walking back to a Monday: January 1583 opens the range.
            var places: [Day?] = Array(repeating: nil, count: first.weekday.placeFromMonday)
            for number in 1...first.daysInMonth {
                let date = CalendarDate(year: year, month: month, day: number)!
                places.append(Day(date: date, reading: readings[number - 1], isToday: date == today))
            }
            while places.count % 7 != 0 {
                places.append(nil)
            }
            return stride(from: 0, to: places.count, by: 7).map { Array(places[$0..<$0 + 7]) }
        }

        /// This month as a number's, a total's or a note's look-back says it: no month line, no
        /// declined count and no week line.
        var namedAlone: Month {
            Month(
                inWords: inWords, fraction: nil, declinedInWords: nil, weeks: [], year: year,
                month: month, readings: readings,
                today: today)
        }
    }

    /// One week line: the week's span and its fraction.
    public struct Week: Hashable, Sendable {
        public let inWords: String
        public let fraction: String
    }

    /// One day of a month calendar.
    public struct Day: Hashable, Sendable {
        fileprivate let date: CalendarDate
        fileprivate let reading: DayReading
        public let isToday: Bool

        public var number: Int { date.day }
        public var isCounted: Bool { reading != .uncounted }
        public var outcome: DayOutcome? {
            if case .outcome(let outcome) = reading { outcome } else { nil }
        }
        public var inWords: String {
            var words = LookBackWords.day(date)
            if isToday {
                words += ", today"
            }
            if let outcome {
                words += ", " + LookBackWords.outcome(outcome)
            }
            return words
        }
    }
}
