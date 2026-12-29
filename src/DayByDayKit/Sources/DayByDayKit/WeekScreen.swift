import Foundation
import Observation

/// Every commitment against one week, Monday through Sunday, over a record place and a roster
/// place. See `openspec/changes/add-week-screen/design.md` § *The seam*.
@MainActor
@Observable
public final class WeekScreen {
    /// One week as it is drawn.
    public struct Week: Hashable, Sendable {
        public let inWords: String
        public let days: [Day]
        public let groups: [Group]

        public init(inWords: String, days: [Day], groups: [Group]) {
            self.inWords = inWords
            self.days = days
            self.groups = groups
        }
    }

    /// One of a week's seven days: its letter, its date — `nil` past either end of the calendar —
    /// and whether it is the today.
    public struct Day: Hashable, Sendable {
        public let letter: String
        public let date: CalendarDate?
        public let isToday: Bool

        public init(letter: String, date: CalendarDate?, isToday: Bool) {
            self.letter = letter
            self.date = date
            self.isToday = isToday
        }
    }

    public struct Group: Hashable, Sendable {
        public let category: String?
        public let rows: [Row]

        public init(category: String?, rows: [Row]) {
            self.category = category
            self.rows = rows
        }
    }

    public struct Row: Hashable, Sendable {
        public let name: String
        public let quotaInWords: String?
        public let marks: [Mark]

        public init(name: String, quotaInWords: String?, marks: [Mark]) {
            self.name = name
            self.quotaInWords = quotaInWords
            self.marks = marks
        }
    }

    public struct Mark: Hashable, Sendable {
        public let outcome: DayOutcome?
        public let inWords: String?

        public init(outcome: DayOutcome?, inWords: String?) {
            self.outcome = outcome
            self.inWords = inWords
        }
    }

    private static let letters = ["M", "T", "W", "T", "F", "S", "S"]

    public private(set) var week: Week
    public private(set) var previousWeek: Week?
    public private(set) var nextWeek: Week?

    public init(
        asOf today: CalendarDate,
        keepingRecordAt recordPlace: URL = DayScreen.recordPlace,
        keepingRosterAt rosterPlace: URL = DayScreen.rosterPlace
    ) {
        week = Self.week(holding: today, today: today)
    }

    /// The week holding `date`, each of its seven days by letter and — `nil` past either end of
    /// the calendar — by date.
    private static func week(holding date: CalendarDate, today: CalendarDate) -> Week {
        let place = date.weekday.placeFromMonday
        let dates = (0..<7).map { date.adding(days: $0 - place) }
        let held = dates.compactMap { $0 }
        return Week(
            inWords: LookBackWords.week(from: held.first!, through: held.last!),
            days: zip(letters, dates).map { Day(letter: $0, date: $1, isToday: $1 == today) },
            groups: [])
    }
}
