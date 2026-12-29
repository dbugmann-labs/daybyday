import Foundation

/// One commitment seen on its own, over everything since the day it was kept from —
/// `openspec/changes/look-back-at-a-tick/design.md` § *The seam*. A value: asking twice for the
/// same commitment answers the same look-back, and nothing about it is read again once formed.
public struct LookBack: Hashable, Sendable {
    public let name: String
    public let rhythmInWords: String
    public let keptFromInWords: String
    public let keptUntilInWords: String?
    public let whole: String?
    /// Its months, newest first, each holding its own lines — `openspec/changes/
    /// add-month-calendar/design.md` § *The seam*.
    public let months: [Month]
    public let graph: Graph?
    /// A note commitment's notes, newest first — empty on every other kind, and on a note that
    /// says no note. `openspec/changes/look-back-at-a-note/design.md` § *The seam*.
    public let notes: [DatedNote]
    /// A note commitment's count of the notes it says, "38 notes" or "1 note" — `nil` on every
    /// other kind, and where `notes` is empty. `design.md` § *The seam*.
    public let noteCountInWords: String?
    /// How many of the days this look-back counts, from the day kept from through the last day it
    /// counts, hold a decline on a day it counts due — said as a number, `nil` where none does.
    /// `openspec/changes/count-declined-days/design.md` § *The seam*.
    public let declinedInWords: String?

    /// One day's note, said as a look-back says a day, and the text the record holds for it
    /// exactly, line breaks included. `design.md` § *The seam*.
    public struct DatedNote: Hashable, Sendable {
        public let dayInWords: String
        public let text: String
    }

    /// The four spans the look-back's picker offers, and the number of newest days of a graph each
    /// takes in — `design.md` § *The span crosses the seam*.
    public enum Span: CaseIterable, Hashable, Sendable {
        case month, threeMonths, year, all

        public var lengthInDays: Int? {
            switch self {
            case .month: 31
            case .threeMonths: 92
            case .year: 366
            case .all: nil
            }
        }
    }

    /// A number commitment's numbers over its dates axis — `nil` for every other kind, and for a
    /// number holding none. `design.md` § *The seam*: `day` on a point and a month is a place in
    /// `days`, which says every calendar day of the span in words, so the shell can plot and
    /// scroll on plain integers and label any position without composing a date itself
    /// (ADR-1022).
    public struct Graph: Hashable, Sendable {
        /// The average of the values of the points among the newest days of `span`, said to one
        /// decimal place as a number is said — `nil` where the span holds no point. `design.md`
        /// § *A method on the graph, not a stored figure*.
        public func averageInWords(over span: Span) -> String? {
            var among = points
            if let length = span.lengthInDays {
                let first = days.count - length
                among = points.filter { $0.day >= first }
            }
            guard !among.isEmpty else {
                return nil
            }
            var mean = among.reduce(0) { $0 + $1.value } / Decimal(among.count)
            var rounded = Decimal()
            NSDecimalRound(&rounded, &mean, 1, .plain)
            return LookBackWords.number(rounded)
        }

        /// The lowest and the highest value the values axis runs between while `shown` — places in
        /// `days`, as a point's `day` is, running past either end or not — are on screen. A
        /// number's graph takes them from the points on those days, or from every point where
        /// those days hold none, and keeps both ends of a short range whatever is shown. A
        /// total's graph says zero and its greatest sum or target for any days. Neither is ever
        /// taken from the trend.
        public func bounds(over shown: ClosedRange<Int>) -> Bounds {
            // Only a total's graph has a target rule.
            let ends: [Decimal]
            if targetRule.isEmpty {
                let onShown = points.filter { shown.contains($0.day) }.map(\.value)
                if let shortRange {
                    ends = [shortRange.lowest, shortRange.highest] + onShown
                } else {
                    ends = onShown.isEmpty ? points.map(\.value) : onShown
                }
            } else {
                // The values axis stays in view of the target rule too, not only the sums —
                // `spec.md` § *A total commitment's graph runs its values from zero to its
                // greatest sum or target*.
                ends = [0] + points.map(\.value) + targetRule.map(\.target)
            }
            // A graph says at least one point, so there is always a least and a greatest.
            let least = ends.min()!
            let greatest = ends.max()!
            return Bounds(
                lowest: least, lowestInWords: LookBackWords.number(least),
                highest: greatest, highestInWords: LookBackWords.number(greatest))
        }

        public struct Bounds: Hashable, Sendable {
            public let lowest: Decimal
            public let lowestInWords: String
            public let highest: Decimal
            public let highestInWords: String
        }

        public let days: [String]
        public let months: [Month]
        public let points: [Point]
        /// A number's seven-day average, one `TrendPoint` on each day the graph says a point,
        /// oldest first — empty on a total's graph. `design.md` § *The seam*.
        public let trend: [TrendPoint]
        /// A total commitment's target across its whole dates axis, one `Stretch` per run of
        /// consecutive days owed one target — empty on a number's graph. `design.md` § *The
        /// rule is stretches, not a target per day*.
        public let targetRule: [Stretch]
        /// The short range the newest era of a number's chain declares — `nil` where it declares
        /// any other range or none, and on a total's graph.
        fileprivate let shortRange: Commitment.Range?

        public struct Month: Hashable, Sendable {
            public let inWords: String
            public let day: Int
        }

        public struct Point: Hashable, Sendable {
            public let day: Int
            public let value: Decimal
            public let inWords: String
            /// Whether a total's point reached its day's target — `nil` on a number's point,
            /// which the graph judges nothing about. `design.md` § *`isKept` is optional*.
            public let isKept: Bool?
        }

        public struct TrendPoint: Hashable, Sendable {
            public let day: Int
            public let value: Decimal
        }

        public struct Stretch: Hashable, Sendable {
            public let from: Int
            public let through: Int
            public let target: Decimal
            public let inWords: String
        }
    }

    /// One era of a look-back's **chain**: a commitment, and the last day it holds — the day it
    /// was kept until for every era behind the one this look-back was asked about, and for that
    /// one itself where it is stopped; `nil` where it is not, so it holds every day from its own
    /// day kept from on, days after today included — `openspec/changes/
    /// stop-and-resume-as-eras/specs/look-back/spec.md` § *A week a weekly quota era holds owes
    /// its quota in proportion to the days held*.
    /// `openspec/changes/give-a-commitment-an-identity/design.md`
    /// § *A look-back reads a commitment's eras off the roster by its identity*. The same shape
    /// `WeekQuota.Link` already is — this is that type under the name a look-back's own chain
    /// reads by, rather than a second struct alike it.
    private typealias Era = WeekQuota.Link

    /// A key naming a calendar month, so a walk can tell whether the day just visited has left
    /// the calendar month it was in.
    private struct YearMonth: Hashable {
        let year: Int
        let month: Int
    }

    /// A month this look-back has walked: the calendar month, and the days it counted kept out
    /// of the days it counted due across every day of it held by an era not running on a weekly
    /// quota. `hasNonQuotaDay` is false, and no month line is said, where every day of the month
    /// the chain covers is held by an era running on a weekly quota — those days are said by a
    /// `WeekTally`'s line instead.
    private struct MonthTally {
        let yearMonth: YearMonth
        var due: Int = 0
        var kept: Int = 0
        var declined: Int = 0
        var hasNonQuotaDay: Bool = false
        /// The reading of each day of the month, the 1st first.
        var readings: [DayReading]

        init(yearMonth: YearMonth) {
            self.yearMonth = yearMonth
            let first = CalendarDate(year: yearMonth.year, month: yearMonth.month, day: 1)!
            readings = Array(repeating: .uncounted, count: first.daysInMonth)
        }

        /// Takes the reading of a day no weekly quota holds into the month and its line's counts.
        mutating func take(_ reading: DayReading, of day: CalendarDate) {
            readings[day.day - 1] = reading
            switch reading {
            case .uncounted, .outcome(.notDue):
                break
            case .stillDue, .outcome(.missed):
                due += 1
            case .outcome(.kept):
                due += 1
                kept += 1
            case .outcome(.declined):
                due += 1
                declined += 1
            }
        }

        func month(holding weeks: [Week], today: CalendarDate, source: Source) -> Month {
            Month(
                inWords: LookBackWords.month(year: yearMonth.year, month: yearMonth.month),
                fraction: hasNonQuotaDay ? LookBackWords.fraction(kept: kept, due: due) : nil,
                declinedInWords: declined > 0 ? LookBackWords.declined(declined) : nil,
                weeks: weeks, year: yearMonth.year, month: yearMonth.month,
                readings: readings, today: today, source: source)
        }
    }

    /// A calendar week — Monday through the following Sunday — this look-back has walked: whether
    /// any day of it is said in the unit of a weekly-quota era, whether that era genuinely holds
    /// the day or a gap after one does, `design.md` § *One week rule, in one place*. `hasQuotaDay`
    /// false says no line at all; true, the fraction itself is read off `WeekQuota.standing(_:)`
    /// against the chain, once the whole week has been walked, rather than accumulated here one
    /// day at a time — a week two quota eras share is judged against both, not the last one
    /// walked. `lastDay` is the last day of the week said in weeks, a gap day among them, and
    /// `lastCountedDay` the last one of them a weekly-quota era holds, `nil` where none does.
    private struct WeekTally {
        let monday: CalendarDate
        var hasQuotaDay: Bool = false
        var lastDay: CalendarDate
        var lastCountedDay: CalendarDate?

        /// The day whose month the week's line stands in — `spec.md` § *A month calendar holds
        /// the month line of its month and the week lines that stand in it*.
        var placingDay: CalendarDate { lastCountedDay ?? lastDay }

        /// The days this week counts kept, and what it owes — reading `eras` and `history` fresh
        /// rather than a running total, once the whole week has been walked, so a week two quota
        /// eras share is judged against both. `nil` where `hasQuotaDay` is false. `keptThrough` is
        /// this look-back's own walk end, `through`, so a week in progress or a week the walk's
        /// own stop cuts counts a tick no later than the walk itself ever reads — the same day
        /// the fraction it counts against is judged through. `WeekQuota.standing(monday:links:
        /// history:keptThrough:)` itself answers `nil` for a week holding no day any era of
        /// `eras` genuinely holds — a week a gap alone carries every day of, said in the unit of
        /// the era before it — which this reads as owing nothing, "0/0".
        func standing(eras: [Era], history: History, keptThrough: CalendarDate) -> (
            kept: Int, owed: Int
        )? {
            guard hasQuotaDay else { return nil }
            return WeekQuota.standing(
                monday: monday, links: eras, history: history, keptThrough: keptThrough) ?? (0, 0)
        }

        func week(_ standing: (kept: Int, owed: Int)) -> Week {
            Week(
                inWords: LookBackWords.week(from: monday, through: LookBack.sunday(of: monday)),
                fraction: LookBackWords.fraction(kept: standing.kept, due: standing.owed))
        }
    }

    /// Forms the look-back at `commitment`, on either of a commitments screen's lists —
    /// `keptUntil` is the day the roster stopped keeping it, `nil` where the roster is still
    /// keeping it. `entries` is the roster's own entries, in its own order, so the chain behind
    /// `commitment` can be read off every entry carrying its identity — `design.md` § *A
    /// look-back reads a commitment's eras off the roster by its identity*. `today` is the day
    /// the screen was handed, and `history` is the record this screen reads.
    static func form(
        for commitment: Commitment, keptUntil: CalendarDate?, entries: [Roster.Entry],
        daysAway: DaysAwayMask, today: CalendarDate, history: History
    ) -> LookBack {
        let frontEnd = keptUntil ?? today
        let eras = chain(from: commitment, keptUntil: keptUntil, entries: entries, daysAway: daysAway)
        let earliestEra = eras.last!

        switch commitment.kind {
        case .number, .total:
            let graph = Self.graph(from: earliestEra.start, through: frontEnd, eras: eras, history: history)
            let walked = Self.walkDays(
                from: earliestEra.start, through: frontEnd, eras: eras, history: history,
                asOf: today)
            return LookBack(
                name: commitment.name, rhythmInWords: commitment.rhythmInWords,
                keptFromInWords: LookBackWords.day(earliestEra.start),
                keptUntilInWords: keptUntil.map(LookBackWords.day), whole: nil,
                months: walked.months.map(\.namedAlone),
                graph: graph, notes: [], noteCountInWords: nil,
                declinedInWords: Self.inWords(declined: walked.totalDeclined))
        case .note:
            let notes = Self.notes(from: earliestEra.start, through: frontEnd, eras: eras, history: history)
            let walked = Self.walkDays(
                from: earliestEra.start, through: frontEnd, eras: eras, history: history,
                asOf: today)
            return LookBack(
                name: commitment.name, rhythmInWords: commitment.rhythmInWords,
                keptFromInWords: LookBackWords.day(earliestEra.start),
                keptUntilInWords: keptUntil.map(LookBackWords.day), whole: nil,
                months: walked.months.map(\.namedAlone),
                graph: nil, notes: notes,
                noteCountInWords: notes.isEmpty ? nil : LookBackWords.notes(notes.count),
                declinedInWords: Self.inWords(declined: walked.totalDeclined))
        case .tick:
            break
        }

        let (months, totalDue, totalKept, totalDeclined) = Self.walkDays(
            from: earliestEra.start, through: frontEnd, eras: eras, history: history, asOf: today)

        return LookBack(
            name: commitment.name, rhythmInWords: commitment.rhythmInWords,
            keptFromInWords: LookBackWords.day(earliestEra.start),
            keptUntilInWords: keptUntil.map(LookBackWords.day),
            whole: LookBackWords.fraction(kept: totalKept, due: totalDue),
            months: months, graph: nil, notes: [], noteCountInWords: nil,
            declinedInWords: Self.inWords(declined: totalDeclined))
    }

    /// The chain of eras behind `commitment`, newest first: `commitment` itself, ending on
    /// `keptUntil` — `nil` where the roster is still keeping it, so it holds every day from its
    /// own day kept from on — then every entry `entries` holds carrying the same identity, each
    /// ending on the day it was kept until, the day between one such day and the era in front of
    /// it a gap neither holds — the order `entries` already holds a commitment's eras in,
    /// `Roster.eras(of:)`'s own. Reaches no era of any other commitment, however alike it is in
    /// name, kind, rhythm or day: what chains is the identity alone. `design.md` § *A look-back
    /// reads a commitment's eras off the roster by its identity* and
    /// `openspec/changes/stop-and-resume-as-eras/design.md` § *One mend carries the gap and the
    /// stop's collapse*.
    private static func chain(
        from commitment: Commitment, keptUntil: CalendarDate?, entries: [Roster.Entry],
        daysAway: DaysAwayMask
    ) -> [Era] {
        let matching = entries.filter { $0.commitment.identity == commitment.identity }

        guard !matching.isEmpty else {
            return [Era(commitment, end: keptUntil, away: daysAway)]
        }

        return matching.enumerated().map { offset, entry in
            offset == 0
                ? Era(commitment, end: keptUntil, away: daysAway)
                : Era(entry.commitment, end: entry.keptUntil, away: daysAway)
        }
    }

    /// The Sunday six days after `monday`, walked forward one day at a time, as
    /// `WeekQuota.monday(of:)` walks backward.
    private static func sunday(of monday: CalendarDate) -> CalendarDate {
        var current = monday
        for _ in 0..<6 {
            current = current.adding(days: 1)!
        }
        return current
    }

    /// The era of `eras` that holds `day` — the one whose day kept from is on or before `day` and
    /// whose end, where it has one, is on or after it, and which days away do not hide on it — or
    /// `nil` where none does: a day before the earliest era's own day kept from, a day of a gap
    /// between two eras, or a day days away hide. Shared by `walkDays`
    /// and `graph`, so a day is read against the same era's commitment wherever it is walked.
    /// `design.md` § *A second walk, not a wider `walkDays`*.
    private static func era(holding day: CalendarDate, in eras: [Era], history: History) -> Era? {
        eras.first { $0.holds(day, in: history) }
    }

    /// Whether the schedule `schedule` runs on a weekly quota — the one thing that decides which
    /// unit a day, held or a gap, is said in.
    private static func isWeeklyQuota(_ schedule: Schedule) -> Bool {
        if case .weeklyQuota = schedule { return true }
        return false
    }

    /// Walks every day from `start` through `end` inclusive, one calendar day at a time —
    /// `design.md` § *Risks / Trade-offs*: opened deliberately, once, on a phone, not on the
    /// daily path. Buckets each day into the calendar month or the calendar week it falls in,
    /// according to whether the era holding it — or, for a day of a gap, the era immediately
    /// before it — runs on a weekly quota, `openspec/changes/
    /// stop-and-resume-as-eras/specs/look-back/spec.md` § *A look-back counts nothing in a gap,
    /// and says its lines unbroken through it* — a month or a week that holds only such days
    /// still says a line, "nothing out of nothing", rather than being left out. Returns every
    /// month, newest first, each week line in the month of its last counted day, together with
    /// the whole's numerator and denominator — the sum of every line's own, month due days and
    /// week owed days alike, `openspec/changes/look-back-at-a-quota/specs/look-back/spec.md` § *A
    /// look-back says one whole across everything since the day the commitment is kept from*.
    /// The fourth value, `totalDeclined`, is the sum of every month's declined days, counted on a
    /// day the holding era is due on and does not run on a weekly quota; a number, total or note
    /// look-back calls this walk for its months' days and that count.
    private static func walkDays(
        from start: CalendarDate, through end: CalendarDate, eras: [Era], history: History,
        asOf today: CalendarDate
    ) -> (months: [Month], totalDue: Int, totalKept: Int, totalDeclined: Int) {
        guard start.days(until: end) >= 0 else {
            return ([], 0, 0, 0)
        }

        var months: [MonthTally] = []
        var weeks: [WeekTally] = []
        var currentMonth = MonthTally(yearMonth: YearMonth(year: start.year, month: start.month))
        var currentWeekMonday = WeekQuota.monday(of: start)
        var currentWeek = WeekTally(monday: currentWeekMonday, lastDay: start)
        var day = start
        // The unit of the era holding the most recent day walked — updated only on a day some era
        // genuinely holds, never on a gap day, so every gap day is said in the unit of the era
        // before it. `start` is always the earliest era's own day kept from, so this is set truly
        // before any gap can be reached.
        var lastEraWasQuota = false

        while true {
            if day.year != currentMonth.yearMonth.year || day.month != currentMonth.yearMonth.month {
                months.append(currentMonth)
                currentMonth = MonthTally(yearMonth: YearMonth(year: day.year, month: day.month))
            }

            let dayMonday = WeekQuota.monday(of: day)
            if dayMonday != currentWeekMonday {
                weeks.append(currentWeek)
                currentWeekMonday = dayMonday
                currentWeek = WeekTally(monday: dayMonday, lastDay: day)
            }

            if let era = Self.era(holding: day, in: eras, history: history) {
                let isQuota = Self.isWeeklyQuota(era.commitment.schedule)
                lastEraWasQuota = isQuota
                if isQuota {
                    currentWeek.hasQuotaDay = true
                    currentWeek.lastDay = day
                    currentWeek.lastCountedDay = day
                    // Read for the calendar alone: the week's line counts it, not the month's.
                    currentMonth.readings[day.day - 1] = DayReading(
                        of: day, in: era, asOf: today, history: history)
                } else {
                    currentMonth.hasNonQuotaDay = true
                    currentMonth.take(
                        DayReading(of: day, in: era, asOf: today, history: history), of: day)
                }
            } else if lastEraWasQuota {
                currentWeek.hasQuotaDay = true
                currentWeek.lastDay = day
            } else {
                currentMonth.hasNonQuotaDay = true
            }

            guard day != end, let next = day.adding(days: 1) else {
                break
            }
            day = next
        }

        months.append(currentMonth)
        weeks.append(currentWeek)

        var totalDue = 0
        var totalKept = 0
        // Walked oldest first, so putting each week in front of those before it leaves every
        // month's newest first.
        var weeksOfMonth: [YearMonth: [Week]] = [:]
        for tally in weeks {
            guard let standing = tally.standing(eras: eras, history: history, keptThrough: end)
            else { continue }
            totalDue += standing.owed
            totalKept += standing.kept
            let yearMonth = YearMonth(year: tally.placingDay.year, month: tally.placingDay.month)
            weeksOfMonth[yearMonth, default: []].insert(tally.week(standing), at: 0)
        }
        for tally in months where tally.hasNonQuotaDay {
            totalDue += tally.due
            totalKept += tally.kept
        }

        // Every month walked, whether or not it holds a line — `spec.md` § *A look-back says a
        // month calendar for every month since the day the commitment is kept from*.
        let source = Source(eras: eras, history: history)
        let said: [Month] = months.reversed().map { tally in
            tally.month(
                holding: weeksOfMonth[tally.yearMonth] ?? [], today: today, source: source)
        }

        let totalDeclined = months.reduce(0) { $0 + $1.declined }

        return (said, totalDue, totalKept, totalDeclined)
    }

    /// A declined count said as a number, `nil` where it is zero — `design.md` § *The seam*.
    private static func inWords(declined count: Int) -> String? {
        count > 0 ? LookBackWords.number(Decimal(count)) : nil
    }

    /// A note commitment's notes, oldest first as walked then reversed — `design.md` § *A walk of
    /// the span, reading the era holding each day*: shares `era(holding:in:)` with `walkDays` and
    /// `graph` rather than widening either, and reads a day's note only where an era holds it, so
    /// no note after the day kept until is said. Empty where `start` is after `end`.
    private static func notes(
        from start: CalendarDate, through end: CalendarDate, eras: [Era], history: History
    ) -> [LookBack.DatedNote] {
        guard start.days(until: end) >= 0 else {
            return []
        }

        var notes: [LookBack.DatedNote] = []
        var day = start

        while true {
            if let era = Self.era(holding: day, in: eras, history: history),
                let text = history.note(for: era.commitment, on: day)
            {
                notes.append(LookBack.DatedNote(dayInWords: LookBackWords.day(day), text: text))
            }

            guard day != end, let next = day.adding(days: 1) else {
                break
            }
            day = next
        }

        return notes.reversed()
    }

    /// A number or a total commitment's graph: a walk of `start` through `end` inclusive of its
    /// own, sharing `era(holding:in:)` with `walkDays` rather than widening it — `design.md` § *A
    /// second walk, not a wider `walkDays`* and § *The graph walk grows; `walkDays` is not
    /// reached*. `nil` where no day it counts holds a number or an addition.
    private static func graph(
        from start: CalendarDate, through end: CalendarDate, eras: [Era], history: History
    ) -> LookBack.Graph? {
        guard start.days(until: end) >= 0 else {
            return nil
        }

        let isTotal: Bool
        if case .total = eras.first!.commitment.kind {
            isTotal = true
        } else {
            isTotal = false
        }

        var days: [String] = []
        var months: [LookBack.Graph.Month] = []
        var points: [LookBack.Graph.Point] = []
        var stretches: [LookBack.Graph.Stretch] = []
        var currentStretchFrom: Int?
        var currentStretchTarget: Decimal?
        var currentYearMonth: YearMonth?
        var day = start
        var index = 0

        while true {
            days.append(LookBackWords.day(day))

            let yearMonth = YearMonth(year: day.year, month: day.month)
            if yearMonth != currentYearMonth {
                months.append(
                    LookBack.Graph.Month(
                        inWords: LookBackWords.month(year: day.year, month: day.month), day: index))
                currentYearMonth = yearMonth
            }

            if let era = Self.era(holding: day, in: eras, history: history) {
                if isTotal, case .total(let target) = era.commitment.kind {
                    let sum = history.total(for: era.commitment, on: day)
                    if sum > 0 {
                        points.append(
                            LookBack.Graph.Point(
                                day: index, value: sum,
                                inWords: LookBackWords.sum(sum, of: target.amount),
                                isKept: history.isKept(era.commitment, on: day)))
                    }

                    // One stretch per run of consecutive days owed the same target —
                    // `design.md` § *The rule is stretches, not a target per day*. A day with
                    // no addition is still owed a target, so this reads every day, not only
                    // those that made a point.
                    if currentStretchTarget != target.amount {
                        if let from = currentStretchFrom, let previousTarget = currentStretchTarget
                        {
                            stretches.append(
                                LookBack.Graph.Stretch(
                                    from: from, through: index - 1, target: previousTarget,
                                    inWords: LookBackWords.number(previousTarget)))
                        }
                        currentStretchFrom = index
                        currentStretchTarget = target.amount
                    }
                } else if !isTotal, let value = history.number(for: era.commitment, on: day) {
                    points.append(
                        LookBack.Graph.Point(
                            day: index, value: value, inWords: LookBackWords.number(value),
                            isKept: nil))
                }
            }

            guard day != end, let next = day.adding(days: 1) else {
                break
            }
            day = next
            index += 1
        }

        if let from = currentStretchFrom, let target = currentStretchTarget {
            stretches.append(
                LookBack.Graph.Stretch(
                    from: from, through: index, target: target,
                    inWords: LookBackWords.number(target)))
        }

        guard !points.isEmpty else {
            return nil
        }

        let shortRange: Commitment.Range?
        if !isTotal, case .number(let range) = eras.first!.commitment.kind, let range, range.isShort
        {
            shortRange = range
        } else {
            shortRange = nil
        }

        return LookBack.Graph(
            days: days, months: months, points: points,
            trend: isTotal ? [] : points.indices.map { i in
                let held = points[...i].filter { points[i].day - $0.day < 7 }
                return Graph.TrendPoint(
                    day: points[i].day, value: held.reduce(0) { $0 + $1.value } / Decimal(held.count))
            },
            targetRule: stretches, shortRange: shortRange)
    }
}
