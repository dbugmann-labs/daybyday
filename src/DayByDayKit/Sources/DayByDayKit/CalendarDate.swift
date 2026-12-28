public struct CalendarDate: Hashable, Sendable {
    /// The three components a validating initializer already checked. Public so that the edge —
    /// where an instant becomes a calendar date and back, per ADR-1004 — can rebuild a `Date` in
    /// whatever calendar it is asking on, the reverse of `ContentView.today()`'s own conversion.
    /// Read-only: the only way to change one is to form a new `CalendarDate`.
    public let year: Int
    public let month: Int
    public let day: Int

    public init?(year: Int, month: Int, day: Int) {
        // The year's lower bound is 1583 because the Gregorian calendar was adopted in October
        // 1582, and a date before that would be given a weekday that the day it names never had.
        // 1583 is the first year that is Gregorian throughout. ADR-1004.
        guard (1583...9999).contains(year), (1...12).contains(month), day >= 1,
            day <= Self.length(ofMonth: month, in: year)
        else {
            return nil
        }

        self.year = year
        self.month = month
        self.day = day
    }

    private static func length(ofMonth month: Int, in year: Int) -> Int {
        switch month {
        case 2: year.isMultiple(of: 4) && (!year.isMultiple(of: 100) || year.isMultiple(of: 400)) ? 29 : 28
        case 4, 6, 9, 11: 30
        default: 31
        }
    }

    /// The days from 1 January 1970 to this date, negative before it. The arithmetic, here and
    /// in `adding(days:)`, is Howard Hinnant's `days_from_civil` and `civil_from_days`: years
    /// are counted from 1 March, so that the leap day falls last, in 400-year eras of 146,097
    /// days each.
    private var dayNumber: Int {
        let marchYear = month <= 2 ? year - 1 : year
        let era = marchYear / 400
        let yearOfEra = marchYear - era * 400
        let dayOfYear = (153 * (month > 2 ? month - 3 : month + 9) + 2) / 5 + day - 1
        let dayOfEra = yearOfEra * 365 + yearOfEra / 4 - yearOfEra / 100 + dayOfYear
        return era * 146_097 + dayOfEra - 719_468
    }

    /// The Gregorian weekday of this date.
    var weekday: Weekday {
        // 1 January 1970 was a Thursday, and `Weekday` numbers Sunday as 1. The remainder is
        // negative before 1970, which adding 11 rather than 4 makes up for.
        Weekday(foundationWeekday: (dayNumber % 7 + 11) % 7 + 1)
    }

    /// The true length of the month this date falls in — 28 or 29 for February according to
    /// whether `year` is a leap year, 30 or 31 otherwise.
    var daysInMonth: Int {
        Self.length(ofMonth: month, in: year)
    }

    /// The signed number of calendar days from this date to `other`, counting a leap day like
    /// any other and independent of month length, weekday, time of day and time zone. Negative
    /// when `other` falls before this date. ADR-1004 fixes the supported year range at 1583
    /// through 9999 — under four million days end to end even counting every year as a leap
    /// year — so the result comfortably fits in `Int` and a remainder taken against it cannot
    /// overflow.
    func days(until other: CalendarDate) -> Int {
        other.dayNumber - dayNumber
    }

    /// The calendar date `days` calendar days from this one, or `nil` when that date falls
    /// outside the supported range, however large the step.
    func adding(days: Int) -> CalendarDate? {
        // No step longer than the whole supported range lands inside it, and refusing one here
        // keeps the arithmetic below from overflowing.
        guard (-4_000_000...4_000_000).contains(days) else {
            return nil
        }

        let fromEraStart = dayNumber + days + 719_468
        let era = (fromEraStart >= 0 ? fromEraStart : fromEraStart - 146_096) / 146_097
        let dayOfEra = fromEraStart - era * 146_097
        let yearOfEra = (dayOfEra - dayOfEra / 1460 + dayOfEra / 36_524 - dayOfEra / 146_096) / 365
        let dayOfYear = dayOfEra - (365 * yearOfEra + yearOfEra / 4 - yearOfEra / 100)
        let marchMonth = (5 * dayOfYear + 2) / 153
        let month = marchMonth < 10 ? marchMonth + 3 : marchMonth - 9
        return CalendarDate(
            year: yearOfEra + era * 400 + (month <= 2 ? 1 : 0),
            month: month,
            day: dayOfYear - (153 * marchMonth + 2) / 5 + 1)
    }
}
