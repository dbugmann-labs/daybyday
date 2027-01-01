/// One happening seen on its own, over every occurrence of it noted. A value: asking twice for the
/// same happening answers the same one. `openspec/changes/add-happening-look-back/design.md`
/// § *The seam*.
public struct HappeningLookBack: Hashable, Sendable {
    /// One calendar month: its line, and its days, so that two months saying a day differently are
    /// not the same.
    public struct Month: Hashable, Sendable {
        public let inWords: String
        public let countInWords: String
        /// Every day of the month, the 1st first.
        let days: [Day]

        /// The month's days in rows of seven, Monday first, a place outside the month holding
        /// none.
        public var rows: [[Day?]] {
            LookBack.rows(ofTheMonthFrom: days[0].date) { days[$0 - 1] }
        }
    }

    /// One day of a happening's month calendar.
    public struct Day: Hashable, Sendable {
        let date: CalendarDate
        public let isToday: Bool
        /// After today, and with no occurrence.
        public let isToCome: Bool
        /// The day's read-out, in its order; empty where the day has none.
        public let occurrences: [SaidOccurrence]

        public var number: Int { date.day }
        public var dayInWords: String { LookBackWords.day(date) }
        public var inWords: String {
            LookBackWords.day(date, isToday: isToday, times: occurrences.count)
        }
        /// The day said to be read aloud: `inWords`, then each occurrence's time and note.
        public var readAloud: String {
            let said = occurrences.flatMap { [$0.timeInWords, $0.note] }.compactMap { $0 }
            return ([inWords] + said).joined(separator: ", ")
        }
    }

    public struct SaidOccurrence: Hashable, Sendable {
        public let dayInWords: String
        public let timeInWords: String
        public let note: String?
    }

    public let name: String
    public let sinceInWords: String?
    public let countInWords: String?
    public let months: [Month]
    public let occurrences: [SaidOccurrence]
}
