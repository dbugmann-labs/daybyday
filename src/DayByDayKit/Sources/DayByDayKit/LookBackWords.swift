import Foundation

/// The package's own fixed English a look-back is said in — the same shape `DayTitle.swift` and
/// `ScheduleWords.swift` hold. Nothing here is public: `LookBack.form(...)` and `WeekScreen`
/// are the callers,
/// and it exposes no member of this table. See
/// `docs/adr/1022-the-day-is-said-in-the-apps-own-words.md` and
/// `docs/adr/1034-a-schedule-says-its-rhythm-in-words.md`, the two ADRs this table follows the
/// pattern of.
enum LookBackWords {
    static let monthNames: [Int: String] = [
        1: "January",
        2: "February",
        3: "March",
        4: "April",
        5: "May",
        6: "June",
        7: "July",
        8: "August",
        9: "September",
        10: "October",
        11: "November",
        12: "December",
    ]

    /// The three-letter month names a week's span is said in, `openspec/specs/week/spec.md`
    /// § *A week screen says its week as the span of its days, in short month names*, and a day
    /// said short, as where a moved due day went or came from.
    static let shortMonthNames: [Int: String] = [
        1: "Jan",
        2: "Feb",
        3: "Mar",
        4: "Apr",
        5: "May",
        6: "Jun",
        7: "Jul",
        8: "Aug",
        9: "Sep",
        10: "Oct",
        11: "Nov",
        12: "Dec",
    ]

    /// A month as that month's name and its year, separated by a single space.
    static func month(year: Int, month: Int) -> String {
        "\(monthNames[month]!) \(year)"
    }

    /// A day as the day of the month, that month's name and the year, each part separated by a
    /// single space.
    static func day(_ date: CalendarDate) -> String {
        "\(date.day) \(monthNames[date.month]!) \(date.year)"
    }

    /// A day as a month calendar and a week screen say it: the day, "today" where it is today,
    /// and what it was where it was anything.
    static func day(_ date: CalendarDate, isToday: Bool, outcome: DayOutcome?) -> String {
        var words = day(date)
        if isToday {
            words += ", today"
        }
        if let outcome {
            words += ", " + Self.outcome(outcome)
        }
        return words
    }

    /// A day as a happening's month calendar says it: the day, "today" where it is today, and how
    /// many times the happening came where it came.
    static func day(_ date: CalendarDate, isToday: Bool, times: Int) -> String {
        var words = day(date, isToday: isToday, outcome: nil)
        if times > 0 {
            words += ", " + Self.times(times)
        }
        return words
    }

    /// A week as the span of its seven days, `start` through `end` — inside one calendar month,
    /// the two days joined by an en dash with no space on either side, then that month's short
    /// name and the year; across two months in one year, each end as its day and short month
    /// name, an en dash with a single space on either side between them, and the year once after
    /// the second end; across two years, each end's own day, short month and year. See
    /// `openspec/specs/week/spec.md` § *A week screen says its week as the span of its days, in
    /// short month names*.
    static func week(from start: CalendarDate, through end: CalendarDate) -> String {
        if start.year == end.year && start.month == end.month {
            return "\(start.day)–\(end.day) \(shortMonthNames[start.month]!) \(start.year)"
        }
        if start.year == end.year {
            return
                "\(start.day) \(shortMonthNames[start.month]!) – \(end.day) \(shortMonthNames[end.month]!) \(end.year)"
        }
        return
            "\(start.day) \(shortMonthNames[start.month]!) \(start.year) – \(end.day) \(shortMonthNames[end.month]!) \(end.year)"
    }

    /// A fraction as the count of days kept, a slash with no space on either side, and the count
    /// of what is due and owed.
    static func fraction(kept: Int, due: Int) -> String {
        "\(kept)/\(due)"
    }

    /// A number as its own digits and nothing else — `TypedNumber.swift`'s own reading run in
    /// reverse: `"\(decimal)"` says a `Decimal`'s whole part with no leading zero and no
    /// thousands separator, a full stop before its fraction where it has one with no trailing
    /// zero, a leading minus where it is below zero, and no exponent — the one spelling every
    /// number recorded through `TypedNumber.read(_:)` already carries. `design.md` § *A number is
    /// said as `Decimal`'s own digits*.
    static func number(_ decimal: Decimal) -> String {
        "\(decimal)"
    }

    /// A total commitment's point as its sum, a single space, the word "of", a single space and
    /// its target — "150 of 120" — each said as `number(_:)` says it. `design.md` § *The seam*.
    static func sum(_ sum: Decimal, of target: Decimal) -> String {
        "\(number(sum)) of \(number(target))"
    }

    /// A note commitment's count as `count` said as a number, a single space and "notes" — "38
    /// notes" — except "1 note" for exactly one. `openspec/changes/look-back-at-a-note/design.md`
    /// § *The seam*.
    static func notes(_ count: Int) -> String {
        "\(number(Decimal(count))) \(count == 1 ? "note" : "notes")"
    }

    /// A count of occurrences as its number, a single space and "times" — "6 times" — except
    /// "1 time" for exactly one.
    static func times(_ count: Int) -> String {
        "\(number(Decimal(count))) \(count == 1 ? "time" : "times")"
    }

    /// A count of occurrences as a week's happening line says it after the name: its number and
    /// an "x", "3x".
    static func timesShort(_ count: Int) -> String {
        "\(number(Decimal(count)))x"
    }

    /// What a day was, as a month calendar says it after the day.
    static func outcome(_ outcome: DayOutcome) -> String {
        switch outcome {
        case .kept: "kept"
        case .missed: "missed"
        case .declined: "declined"
        case .notDue: "not due"
        }
    }

    /// What a read-out says in an outcome's place on a today still to be kept.
    static let dueToday = "due today"

    /// A month's count of declined days as the number, a single space and "declined" — "3
    /// declined" — which takes no plural.
    static func declined(_ count: Int) -> String {
        "\(number(Decimal(count))) declined"
    }
}
