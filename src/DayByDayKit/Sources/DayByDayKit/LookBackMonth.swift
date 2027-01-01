/// What a month calendar says of one day the look-back counts —
/// `openspec/changes/add-month-calendar/design.md` § *The seam*.
public enum DayOutcome: Hashable, Sendable {
    case kept, missed, declined, notDue
}

/// Which way a due day a shift moved went: to an earlier day or a later one —
/// `openspec/changes/mark-a-moved-day/design.md` § *The seam*.
public enum ShiftDirection: Hashable, Sendable {
    case earlier, later
}

extension LookBack {
    /// A month's days in rows of seven, Monday first, a place outside the month holding none:
    /// `first` is the month's 1st, and `day` answers each of its days by its number. Both kinds
    /// of month calendar lay their days out here.
    static func rows<Day>(ofTheMonthFrom first: CalendarDate, _ day: (Int) -> Day) -> [[Day?]] {
        // Off the weekday, not by walking back to a Monday: January 1583 opens the range.
        var places: [Day?] = Array(repeating: nil, count: first.weekday.placeFromMonday)
        for number in 1...first.daysInMonth {
            places.append(day(number))
        }
        while places.count % 7 != 0 {
            places.append(nil)
        }
        return stride(from: 0, to: places.count, by: 7).map { Array(places[$0..<$0 + 7]) }
    }

    /// One calendar month of a look-back: its month line, where it has one.
    public struct Month: Hashable, Sendable {
        public let inWords: String
        /// `nil` only on a number's, a total's or a note's month.
        public let fraction: String?
        public let declinedInWords: String?
        let year: Int
        let month: Int
        /// The reading of each day of the month, the 1st first.
        let readings: [DayReading]
        let today: CalendarDate
        /// What the month's days are read out of.
        let source: Source

        /// The month's days in rows of seven, Monday first, a place outside the month holding
        /// none. Formed on being read, not with the look-back — `design.md` § *What is computed
        /// when*.
        public var rows: [[Day?]] {
            let first = CalendarDate(year: year, month: month, day: 1)!
            return LookBack.rows(ofTheMonthFrom: first) { number in
                let date = CalendarDate(year: year, month: month, day: number)!
                return Day(
                    date: date, reading: readings[number - 1], isToday: date == today,
                    source: source)
            }
        }

        /// This month as a number's, a total's or a note's look-back says it: no month line and no
        /// declined count.
        var namedAlone: Month {
            Month(
                inWords: inWords, fraction: nil, declinedInWords: nil, year: year,
                month: month, readings: readings, today: today, source: source)
        }
    }

    /// One day of a month calendar.
    public struct Day: Hashable, Sendable {
        fileprivate let date: CalendarDate
        fileprivate let reading: DayReading
        public let isToday: Bool
        fileprivate let source: Source

        public var number: Int { date.day }
        public var isCounted: Bool { reading != .uncounted }
        /// Which way the due day a shift took from this day went.
        public var dueDayWent: ShiftDirection? {
            source.commitment(on: date)?.dueDayWent(on: date)
        }
        public var outcome: DayOutcome? {
            if case .outcome(let outcome) = reading { outcome } else { nil }
        }
        public var inWords: String {
            LookBackWords.day(date, isToday: isToday, outcome: outcome)
        }

        /// What the day was or held, read off the record when asked — `nil` on a day the
        /// look-back does not count.
        public var readOut: ReadOut? {
            // The era holding the day, so that its target is the one said: a day the look-back
            // counts has one.
            guard isCounted, let held = source.commitment(on: date) else {
                return nil
            }
            var headline: String? = outcome.map(LookBackWords.outcome) ?? LookBackWords.dueToday
            var cameFrom: String?
            // Where a due day went stands in the word's place, where it came from beside it.
            if let move = held.dueDayMove(on: date) {
                switch move {
                case .wentTo: headline = move.inWords
                case .cameFrom: cameFrom = move.inWords
                }
            }
            let note = source.history.note(for: held, on: date)
            if note != nil {
                headline = nil
            } else if let number = source.history.number(for: held, on: date) {
                headline = LookBackWords.number(number)
            } else if case .total(let target) = held.kind {
                let sum = source.history.total(for: held, on: date)
                if sum > 0 {
                    headline = LookBackWords.sum(sum, of: target.amount)
                }
            }
            let reason =
                outcome == .declined ? source.history.decline(for: held, on: date)?.reason : nil
            return ReadOut(
                headline: headline, reason: reason, note: note, cameFrom: cameFrom,
                dayInWords: LookBackWords.day(date))
        }

        /// The day said to be read aloud: `inWords`, then what the read-out says and those words
        /// do not.
        public var readAloud: String {
            guard let readOut else {
                return inWords
            }
            // The outcome's own word is in `inWords` already.
            let headline = readOut.headline == outcome.map(LookBackWords.outcome)
                ? nil : readOut.headline
            let more = [headline, readOut.reason ?? readOut.note, readOut.cameFrom]
            return ([inWords] + more.compactMap { $0 }).joined(separator: ", ")
        }
    }

    /// What a day the look-back counts was or held, in words.
    public struct ReadOut: Hashable, Sendable {
        /// `nil` where a note stands in its place.
        public let headline: String?
        public let reason: String?
        public let note: String?
        public let cameFrom: String?
        public let dayInWords: String
    }

    /// What a look-back's days are read out of: the chain of eras and the record, as they stood
    /// when the look-back was asked for.
    struct Source: Hashable, Sendable {
        let eras: [WeekQuota.Link]
        let history: History

        /// The commitment of the era holding `day`, as days away over it leave it there.
        func commitment(on day: CalendarDate) -> Commitment? {
            WeekQuota.link(holding: day, in: eras, history: history)?.commitment(
                on: day, in: history)
        }

        /// The record and, era by era, what a read-out can turn on. Written out because two
        /// commitments are equal by identity alone, and days away are left out because their
        /// effect is in the readings.
        static func == (lhs: Source, rhs: Source) -> Bool {
            lhs.eras.count == rhs.eras.count
                && zip(lhs.eras, rhs.eras).allSatisfy { left, right in
                    let (a, b) = (left.commitment, right.commitment)
                    return a.identity == b.identity && a.keptFrom == b.keptFrom
                        && left.end == right.end && a.schedule == b.schedule && a.kind == b.kind
                        && a.shifts == b.shifts
                }
                && lhs.history == rhs.history
        }

        /// Of the eras' identities and dates alone: hashing the record would cost what comparing
        /// it does, for every day of a month hashed.
        func hash(into hasher: inout Hasher) {
            for era in eras {
                hasher.combine(era.commitment.identity)
                hasher.combine(era.commitment.keptFrom)
                hasher.combine(era.end)
            }
        }
    }
}
