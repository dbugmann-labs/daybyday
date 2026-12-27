import Foundation

public struct DayView: Hashable, Sendable {
    /// What a number commitment's row offers in a tick's place.
    public struct NumberEntry: Hashable, Sendable {
        /// The number the day already holds, or `nil` where it holds none.
        public let number: Decimal?
        /// The range the commitment declares, said for an empty field — "40–150" — or `nil`
        /// where it declares none or the entry is chosen. `CONTEXT.md` § *Number entry*.
        public let hint: String?
        /// Every whole number the commitment's range holds, lowest first, where the range is
        /// short — both bounds whole numbers and eleven values or fewer, both counted,
        /// `CONTEXT.md` § *Short range* — and `nil` where the entry is typed instead. Never
        /// empty where it is not `nil`; `hint` and this are never both non-`nil` — but a typed
        /// entry whose commitment declares no range at all has neither.
        public let values: [Decimal]?
        /// The same range said as the cause a number outside it is refused for — "Must be
        /// between 40 and 150" — or `nil` where the commitment declares none. Internal: the
        /// shell reads a cause off the notice, never off an entry.
        let refusalCause: String?
        /// The number this entry's commitment held on the latest date before this row's date
        /// that holds one, or `nil` where its day already holds a number, where the entry is
        /// chosen, or where that number lies outside the range this entry refuses against.
        /// `CONTEXT.md` § *Starting number*.
        public let startingNumber: Decimal?
    }

    /// What a note commitment's row offers in a tick's place.
    public struct NoteEntry: Hashable, Sendable {
        /// The note the day already holds, or `nil` where it holds none.
        public let note: String?
    }

    /// A usual amount a total entry offers, said in this package's own words: the amount as
    /// declared with no digit added or dropped, and the name or none.
    public struct UsualAmount: Hashable, Sendable {
        public let amount: String
        public let name: String?
    }

    /// What a total commitment's row offers in a tick's place.
    public struct TotalEntry: Hashable, Sendable {
        /// The day's sum and the commitment's target, in this package's own words — "150 of
        /// 120".
        public let soFarOfTarget: String
        /// The usual amounts the commitment declares now, smallest first, as a roster answers
        /// them — empty where it declares none.
        public let usualAmounts: [UsualAmount]
    }

    /// What a row makes of an amount committed in its total entry.
    public enum TotalRecord: Hashable, Sendable {
        case addition(Addition)
        case notAboveZero
        case tooLargeToAdd
    }

    public struct Row: Hashable, Sendable {
        let commitment: Commitment
        let date: CalendarDate
        public let isKept: Bool

        /// Whether this row's day is declined, and the reason it was declined with, or `nil`
        /// where it was declined with none or is not declined. Part of the row, since a
        /// commitment's equality is its identity alone.
        public let isDeclined: Bool
        public let declineReason: String?

        /// The number the history the day view was formed from holds for this row's commitment
        /// on this row's date, or `nil` where it holds none. Not given back by anything but
        /// `numberEntry(asOf:)`; see `design.md` § *A row holds the number and does not give it
        /// out*.
        let number: Decimal?

        /// The number this row's commitment held on the latest date before this row's date that
        /// holds one, kept only where this row's day holds no number, its range is not short —
        /// a short range is chosen, never typed — and that number does not lie outside it; `nil`
        /// otherwise. Worked out at formation, from the history this row's day view was formed
        /// from, and part of the row: `design.md` § *The row works the starting number out at
        /// formation, and it is part of the row*. Not given back by anything but
        /// `numberEntry(asOf:)`.
        let startingNumber: Decimal?

        /// The note the history the day view was formed from holds for this row's commitment on
        /// this row's date, or `nil` where it holds none. Not given back by anything but
        /// `noteEntry(asOf:)`.
        let note: String?

        /// The sum the history the day view was formed from has added for this row's commitment
        /// on this row's date. Not given back by anything but `totalEntry(asOf:)`.
        let total: Decimal

        /// The last addition the history the day view was formed from holds for this row's
        /// commitment on this row's date, or `nil` where it holds none. Part of the row, since
        /// two days can sum alike and end differently. Not given back by anything but
        /// `takeBackLastInWords(asOf:)`.
        let lastAddition: Decimal?

        /// The usual amounts this row's commitment declares as the roster the day view was
        /// formed from answers them, read at formation and part of the row — a commitment's
        /// identity is all its equality is, so a change of usual amounts alone would otherwise
        /// leave a row equal to the one before it. Not given back by anything but
        /// `totalEntry(asOf:)`.
        let usualAmounts: [UsualAmount]

        /// This row's commitment's standing on a weekly quota — the days of its week, from its
        /// Monday through this row's date, that a weekly-quota era of the commitment's chain
        /// holds and history answers kept against, and what that week owes — `nil` on every
        /// other schedule. A fourth thing a weekly-quota row is, alongside its commitment, its
        /// date and what that day holds; see `design.md` § *A row stores its standing, and
        /// stores none off a weekly quota* and § *One week rule, in one place*.
        struct WeekStanding: Hashable, Sendable {
            let kept: Int
            let owed: Int
            /// The days of the row's week from its date through the Sunday that the commitment's
            /// chain holds: a gap of days away is no day left.
            let daysLeft: Int
        }

        let weekStanding: WeekStanding?

        /// The shift of a due day this row's date is one end of, or `nil` where none is: the day
        /// the row's due day came from, or the day a shift took its due day to. Part of the row,
        /// since a commitment's equality is its identity alone and a row before and after a shift
        /// would otherwise be equal. `design.md` § *The row stores its shift*.
        enum Shift: Hashable, Sendable {
            case cameFrom(CalendarDate)
            case wentTo(CalendarDate)
        }

        let shift: Shift?

        /// The day a waiting row waits since, or `nil` on every other row. Its commitment already
        /// carries the shift keeping it would make, so what it offers is offered as of its date.
        let waitsSince: CalendarDate?

        /// Whether this row waits for a due day that went by with nothing recorded.
        public var isWaiting: Bool { waitsSince != nil }

        /// Whether a shift took this row's commitment's due day from this row's date: the row
        /// offers nothing at all.
        private var tookItsDueDay: Bool {
            if case .wentTo = shift {
                return true
            }
            return false
        }

        /// Whether this row's day holds any record of its commitment: a tick, a number, a note or a
        /// sum above zero, a total short of its target included.
        var holdsARecord: Bool {
            isDeclined || holdsARecordOtherThanADecline
        }

        /// Whether this row's day holds a record of any kind but a decline.
        private var holdsARecordOtherThanADecline: Bool {
            isKept || number != nil || note != nil || total > 0
        }

        /// Whether this row offers declining its day: it offers a tick or an entry as of `today`,
        /// its commitment is not on a weekly quota, and its day holds no record but a decline.
        func offersDecline(asOf today: CalendarDate) -> Bool {
            if case .weeklyQuota = commitment.schedule {
                return false
            }
            return offersAnything(asOf: today) && !holdsARecordOtherThanADecline
        }

        public var name: String { commitment.name }

        /// Whether this row's words tell something a rhythm does not: a weekly quota's standing,
        /// or where a shifted due day came from or went.
        var saysNews: Bool { weekStanding != nil || shift != nil }

        /// The rhythm this row's commitment runs on, in words — given this row's standing and
        /// what its week owes on a weekly quota, and plainly otherwise. See
        /// `docs/adr/1034-a-schedule-says-its-rhythm-in-words.md`.
        public var rhythmInWords: String {
            if let waitsSince {
                return "since \(DayTitle.shiftedDayInWords(waitsSince))"
            }
            switch shift {
            case .cameFrom(let day):
                return "from \(DayTitle.shiftedDayInWords(day))"
            case .wentTo(let day):
                return "to \(DayTitle.shiftedDayInWords(day))"
            case nil:
                break
            }
            guard let weekStanding else {
                return commitment.rhythmInWords
            }
            return commitment.schedule.inWords(given: weekStanding.kept, owing: weekStanding.owed)
        }

        /// Whether this row is a weekly-quota row of `today`, not kept, whose week owes exactly
        /// as many days as are left in it, its own date through the Sunday, both counted. Reads
        /// only the row's own date, `isKept` and standing — the numbers `rhythmInWords` says.
        func hasNoSlack(on today: CalendarDate) -> Bool {
            guard let weekStanding, date == today, !isKept else {
                return false
            }
            return weekStanding.owed - weekStanding.kept == weekStanding.daysLeft
        }

        /// The tick this row makes, or `nil` when the row's date is later than `today`.
        public func tick(asOf today: CalendarDate) -> Tick? {
            guard !tookItsDueDay, today.days(until: date) <= 0 else {
                return nil
            }

            return Tick(commitment, on: date)
        }

        /// The number entry this row offers, or `nil` when its commitment's kind is not a number
        /// or the row's date is later than `today`. Chosen where the commitment's range is short
        /// (`Commitment.Range.isShort`), typed otherwise — `CONTEXT.md` § *Short range*.
        public func numberEntry(asOf today: CalendarDate) -> NumberEntry? {
            guard !tookItsDueDay, today.days(until: date) <= 0 else {
                return nil
            }

            guard case .number(let range) = commitment.kind else {
                return nil
            }

            if let range, range.isShort {
                return NumberEntry(
                    number: number, hint: nil, values: range.wholeNumbers,
                    refusalCause: "Must be between \(range.lowest) and \(range.highest)",
                    startingNumber: startingNumber)
            }

            return NumberEntry(
                number: number, hint: range.map { "\($0.lowest)–\($0.highest)" }, values: nil,
                refusalCause: range.map { "Must be between \($0.lowest) and \($0.highest)" },
                startingNumber: startingNumber)
        }

        /// The number record this row makes of `decimal` — this row's commitment, on this row's
        /// date — or `nil` when the row offers no number entry as of `today`, or its commitment
        /// refuses the value.
        public func numberRecord(_ decimal: Decimal, asOf today: CalendarDate) -> Number? {
            guard numberEntry(asOf: today) != nil else {
                return nil
            }

            return Number(decimal, for: commitment, on: date)
        }

        /// The record a number for this row is kept under: this row's commitment on this row's
        /// date. Internal, and the only thing a take-back needs.
        var recordedDay: RecordedDay {
            RecordedDay(commitment: commitment, date: date)
        }

        /// The note entry this row offers, or `nil` when its commitment's kind is not a note or
        /// the row's date is later than `today`.
        public func noteEntry(asOf today: CalendarDate) -> NoteEntry? {
            guard !tookItsDueDay, today.days(until: date) <= 0 else {
                return nil
            }

            guard case .note = commitment.kind else {
                return nil
            }

            return NoteEntry(note: note)
        }

        /// The note record this row makes of `text` — this row's commitment, on this row's date
        /// — or `nil` when the row offers no note entry as of `today`, or the text says nothing.
        public func noteRecord(_ text: String, asOf today: CalendarDate) -> Note? {
            guard noteEntry(asOf: today) != nil else {
                return nil
            }

            return Note(text, for: commitment, on: date)
        }

        /// The total entry this row offers, or `nil` when its commitment's kind is not a total
        /// or the row's date is later than `today`.
        public func totalEntry(asOf today: CalendarDate) -> TotalEntry? {
            guard !tookItsDueDay, today.days(until: date) <= 0 else {
                return nil
            }

            guard case .total(let target) = commitment.kind else {
                return nil
            }

            return TotalEntry(
                soFarOfTarget: "\(total) of \(target.amount)", usualAmounts: usualAmounts)
        }

        /// What this row makes of `amount` — an addition of this row's commitment on this row's
        /// date, or the reason it makes none. `nil` when the row offers no total entry as of
        /// `today`.
        public func totalRecord(_ amount: Decimal, asOf today: CalendarDate) -> TotalRecord? {
            guard totalEntry(asOf: today) != nil else {
                return nil
            }

            guard let addition = Addition(amount, for: commitment, on: date) else {
                return .notAboveZero
            }

            guard Digits.canAdd(amount, to: total) else {
                return .tooLargeToAdd
            }

            return .addition(addition)
        }

        /// Whether this row offers taking its day's last addition back: exactly when it offers
        /// a total entry as of `today` and its day's sum is above zero.
        public func offersTakeBackLast(asOf today: CalendarDate) -> Bool {
            totalEntry(asOf: today) != nil && total > 0
        }

        /// The words of the take-back this row offers as of `today`: "Take back last", a space and
        /// its day's last addition in round brackets, or `nil` where it offers none.
        public func takeBackLastInWords(asOf today: CalendarDate) -> String? {
            guard offersTakeBackLast(asOf: today), let lastAddition else {
                return nil
            }
            return "Take back last (\(lastAddition))"
        }

        /// Whether this row offers anything at all as of `today`: a tick, a number entry, a
        /// note entry or a total entry. Read off those four and never off the date.
        public func offersAnything(asOf today: CalendarDate) -> Bool {
            tick(asOf: today) != nil || numberEntry(asOf: today) != nil
                || noteEntry(asOf: today) != nil || totalEntry(asOf: today) != nil
        }
    }

    /// What this day view says its day is: the three-letter name of the weekday its date falls
    /// on, and nothing else. The words are this package's own and do not follow the device's
    /// locale; see ADR-1022.
    public var title: String {
        DayTitle.weekdayNames[date.weekday]!
    }

    /// A category, or no category at all, together with the rows under it that are due on this
    /// day view's date. `design.md` § *The seam*.
    public struct Group: Hashable, Sendable {
        public let category: String?
        public let rows: [Row]

        public init(category: String?, rows: [Row]) {
            self.category = category
            self.rows = rows
        }
    }

    /// A one-off standing on a day view's date: its one-off, that date and whether it is done.
    /// `design.md` § *Lateness is derived from what the row is, never stored*.
    public struct OneOffRow: Hashable, Sendable {
        let oneOff: OneOff
        let date: CalendarDate
        public let isDone: Bool

        /// A one-off row's key: its one-off and its row's date, neither given back on their own
        /// — `DayView.OneOffRow` already gives back neither, and a key must not either.
        /// `design.md` § *A one-off row's key, and the animation in the shell*: the shell keys a
        /// one-off row by this rather than by the row's own value, so a tick — which changes
        /// `isDone` and so the row's value — still keys to the same place and `List` can animate
        /// the move. Two one-offs of one name stand on today together (a rename onto a name
        /// already held on the same date is refused, but two different dates are not), so the
        /// key carries the one-off whole, not its name alone.
        public struct Key: Hashable, Sendable {
            let oneOff: OneOff
            let date: CalendarDate
        }

        /// This row's key. `design.md` § *The seam*.
        public var key: Key { Key(oneOff: oneOff, date: date) }

        public var name: String { oneOff.name }

        /// How late this row's one-off is, said in days — "1 day late", "400 days late" — or
        /// `nil` while it is done or not yet late. `design.md` § *The seam*.
        public var lateInWords: String? {
            guard !isDone else {
                return nil
            }

            let daysLate = oneOff.date.days(until: date)
            guard daysLate > 0 else {
                return nil
            }

            return daysLate == 1 ? "1 day late" : "\(daysLate) days late"
        }

        /// Whether this row offers its tick as of `today`: `true` exactly when `today` is no
        /// earlier than this row's date, whether or not the one-off is done. `design.md` § *The
        /// seam*.
        public func offersTick(asOf today: CalendarDate) -> Bool {
            today.days(until: date) <= 0
        }
    }

    /// The one-offs standing on a day view's date, headed "One-offs". `design.md` § *A One-offs
    /// group of its own, not a fifth `Group`*.
    public struct OneOffGroup: Hashable, Sendable {
        public let heading: String
        public let rows: [OneOffRow]
    }

    /// A birthday falling on a day view's date, and whether it is ticked. `design.md` § *The
    /// seam*. Holds its birthday privately — a row gives back its words, whether it is ticked
    /// and whether it offers its tick, and nothing else; `openspec/changes
    /// /draw-birthdays-on-day-screen/specs/day-screen/spec.md` requirement *A birthday row is
    /// its birthday and whether it is ticked...* "MUST NOT give back its birthday's contact or
    /// day."
    public struct BirthdayRow: Hashable, Sendable {
        let birthday: Birthday
        public let isTicked: Bool

        /// The calendar's own words for this row's birthday, exactly as handed — empty space
        /// included, never trimmed.
        public var words: String { birthday.words }

        /// Whether this row offers its tick as of `today`: `true` exactly when `today` is no
        /// earlier than this row's birthday's day, whether or not it is ticked.
        public func offersTick(asOf today: CalendarDate) -> Bool {
            today.days(until: birthday.day) <= 0
        }
    }

    /// The birthdays falling on a day view's date, headed "Birthdays". `design.md` § *A group
    /// of its own, mirroring the one-offs*.
    public struct BirthdayGroup: Hashable, Sendable {
        public let heading: String
        public let rows: [BirthdayRow]
    }

    let date: CalendarDate

    /// This day view's rows, in **groups** — one for each group it was handed that holds at
    /// least one row due on this day view's date, in the order it was handed them. A day view
    /// works out no group of its own: it sorts none, combines none under the same category, and
    /// decides no place for the commitments under no category. `design.md` § *The seam*.
    public let groups: [Group]

    /// The one-offs standing on this day view's date, or `nil` where none stand. `design.md`
    /// § *A One-offs group of its own, not a fifth `Group`*.
    public let oneOffGroup: OneOffGroup?

    /// The birthdays standing on this day view's date, or `nil` where none fall there —
    /// `openspec/changes/draw-birthdays-on-day-screen/specs/day-screen/spec.md` requirement *A
    /// day screen draws the birthdays falling on each day...*: "SHALL hold no such group where
    /// none falls there." Also `nil` from every `public` initializer below, none of which takes
    /// one; the two package-internal initializers' own `birthdayGroup:` parameter, defaulted to
    /// `nil`, is the only way to hand one in — `DayScreen` is their one caller.
    public let birthdayGroup: BirthdayGroup?

    /// One happening that came on this day view's date: its name as now held and the times it came,
    /// said in words. No note, and no tap.
    public struct HappeningRow: Hashable, Sendable {
        public let name: String
        public let timesInWords: String
    }

    /// A row for each happening with an occurrence on this day view's date, in the order the
    /// happenings were made. `[]` from every initializer; `DayScreen` fills it through
    /// `withHappenings(_:)`.
    public private(set) var happeningRows: [HappeningRow] = []

    /// This day view with a row for each happening that came on its date.
    func withHappenings(_ happenings: Happenings) -> DayView {
        var formed = self
        formed.happeningRows = happenings.all.compactMap { happening in
            let came = happenings.occurrences(of: happening, on: date)
            guard !came.isEmpty else {
                return nil
            }
            return HappeningRow(
                name: happening.name, timesInWords: came.map(\.timeInWords).joined(separator: ", "))
        }
        return formed
    }

    /// A line for each days away that holds this day view's date, by the days away's title, in the
    /// order of their first days. `[]` from every initializer.
    public private(set) var daysAwayInWords: [String] = []

    /// This day view with a line for each of `roster`'s days away that holds its date.
    func withDaysAway(of roster: Roster) -> DayView {
        var formed = self
        formed.daysAwayInWords = roster.daysAway.filter { daysAway in
            daysAway.firstDay.days(until: date) >= 0 && date.days(until: daysAway.lastDay) >= 0
        }.map(\.title)
        return formed
    }

    /// Every row this day view holds, read across `groups` in the order the groups are drawn —
    /// the same rows `groups` holds and each exactly once.
    public var rows: [Row] { groups.flatMap(\.rows) }

    public init(of commitments: [Commitment], on date: CalendarDate, in history: History) {
        self.init(of: [Roster.Group(category: nil, commitments: commitments)], on: date, in: history)
    }

    /// Forms a day view from `groups` — the same shape a roster reads its commitments back in —
    /// each drawn as its own group, dropping every commitment not due on `date` and, with it, a
    /// group left holding none. `design.md` § *The seam*. Reads every commitment as its own only
    /// era: `init(of:on:in:roster:)` is the form that reads a commitment's whole chain instead,
    /// package-internal because `DayScreen` is its only caller.
    public init(of groups: [Roster.Group], on date: CalendarDate, in history: History) {
        self.init(of: groups, on: date, in: history, roster: nil)
    }

    /// Forms a day view exactly as `init(of:on:in:)` does, and additionally reads a weekly-quota
    /// row's standing off `roster`'s whole chain for its commitment rather than the one era
    /// `groups` itself holds, where `roster` is given — so a week a resume's gap or a stop cuts is
    /// judged against every era it holds and not the one shown alone,
    /// `openspec/changes/stop-and-resume-as-eras/design.md` § *One week rule, in one place*.
    /// Package-internal: `DayScreen.formDayView` is the one caller, which always has a roster to
    /// give; nothing outside the package needs a day view read this way.
    init(
        of groups: [Roster.Group], on date: CalendarDate, in history: History, roster: Roster?,
        birthdayGroup: BirthdayGroup? = nil, waiting: [Commitment.Identity: CalendarDate] = [:]
    ) {
        self.date = date
        self.groups = Self.makeGroups(
            from: groups, on: date, in: history, roster: roster, waiting: waiting)
        self.oneOffGroup = nil
        self.birthdayGroup = birthdayGroup
    }

    /// Forms a day view exactly as `init(of:on:in:)` does, and additionally holds a `OneOffGroup`
    /// headed "One-offs" of the one-offs standing on `date` as of `today` — holding no rows where
    /// none stand, rather than no group at all, since this initializer was handed one-offs.
    /// `design.md` § *The empty group is the offer*.
    public init(
        of groups: [Roster.Group], oneOffs: OneOffs, asOf today: CalendarDate,
        on date: CalendarDate, in history: History
    ) {
        self.init(
            of: groups, oneOffs: oneOffs, asOf: today, on: date, in: history, roster: nil)
    }

    /// Forms a day view exactly as `init(of:oneOffs:asOf:on:in:)` does, reading a weekly-quota
    /// row's standing off `roster`'s whole chain where `roster` is given, exactly as
    /// `init(of:on:in:roster:)` does. Package-internal for the same reason: `DayScreen
    /// .formDayView` is the one caller.
    init(
        of groups: [Roster.Group], oneOffs: OneOffs, asOf today: CalendarDate,
        on date: CalendarDate, in history: History, roster: Roster?,
        birthdayGroup: BirthdayGroup? = nil, waiting: [Commitment.Identity: CalendarDate] = [:]
    ) {
        self.date = date
        self.groups = Self.makeGroups(
            from: groups, on: date, in: history, roster: roster, waiting: waiting)

        let standing = oneOffs.standing(on: date, asOf: today)
        self.oneOffGroup = OneOffGroup(
            heading: "One-offs",
            rows: standing.map { oneOff in
                OneOffRow(oneOff: oneOff, date: date, isDone: oneOffs.isDone(oneOff))
            })
        self.birthdayGroup = birthdayGroup
    }

    /// The groups `init(of:on:in:roster:)` and `init(of:oneOffs:asOf:on:in:roster:)` both hold:
    /// one for each group handed in that keeps at least one row due on `date`, dropping every
    /// commitment not due and, with it, a group left holding none. A weekly-quota row's standing
    /// is read off `WeekQuota`, against `commitment`'s whole chain where `roster` holds one.
    private static func makeGroups(
        from groups: [Roster.Group], on date: CalendarDate, in history: History, roster: Roster?,
        waiting: [Commitment.Identity: CalendarDate]
    ) -> [Group] {
        groups.compactMap { group in
            let rows = group.commitments
                .map { commitment in
                    waiting[commitment.identity].map { commitment.keeping($0, on: date) }
                        ?? commitment
                }
                .filter { $0.isDue(on: date) || $0.tookDueDay(from: date) }
                .map { commitment -> Row in
                    let weekStanding: Row.WeekStanding?
                    if case .weeklyQuota = commitment.schedule {
                        let links = WeekQuota.chain(of: commitment, in: roster)
                        let monday = WeekQuota.monday(of: date)
                        let standing =
                            WeekQuota.standing(
                                monday: monday, links: links, history: history, keptThrough: date)
                            ?? (kept: 0, owed: 0)
                        weekStanding = Row.WeekStanding(
                            kept: standing.kept, owed: standing.owed,
                            daysLeft: WeekQuota.daysHeld(from: date, links: links, history: history))
                    } else {
                        weekStanding = nil
                    }
                    let shift: Row.Shift?
                    let tookDueDay = commitment.tookDueDay(from: date)
                    if tookDueDay {
                        shift = .wentTo(commitment.shifts[date]!)
                    } else if let from = commitment.shifts.first(where: { $0.value == date })?.key {
                        shift = .cameFrom(from)
                    } else {
                        shift = nil
                    }
                    let number = history.number(for: commitment, on: date)
                    let decline = tookDueDay ? nil : history.decline(for: commitment, on: date)
                    return Row(
                        commitment: commitment, date: date,
                        isKept: !tookDueDay && history.isKept(commitment, on: date),
                        isDeclined: decline != nil, declineReason: decline?.reason,
                        number: number,
                        startingNumber: Self.startingNumber(
                            for: commitment, heldNumber: number, on: date, in: history),
                        note: history.note(for: commitment, on: date),
                        total: history.total(for: commitment, on: date),
                        lastAddition: history.lastAddition(for: commitment, on: date),
                        usualAmounts: (roster?.usualAmounts(of: commitment) ?? []).map {
                            UsualAmount(amount: "\($0.amount)", name: $0.name)
                        },
                        weekStanding: weekStanding, shift: shift,
                        waitsSince: waiting[commitment.identity])
                }
            guard !rows.isEmpty else {
                return nil
            }
            return Group(category: group.category, rows: rows)
        }
    }

    /// The starting number a number row of `commitment` stores: `nil` where `heldNumber` is not
    /// `nil` — the day already holds a number — where `commitment`'s kind is not a number or its
    /// range is short — a short range is chosen, never typed — or where `history` holds no
    /// earlier number for `commitment` before `date`; otherwise the latest number `history`
    /// holds for `commitment` before `date`, or `nil` where it lies outside `commitment`'s own
    /// range, both bounds included. `design.md` § *The row works the starting number out at
    /// formation, and it is part of the row* and § *A refused latest number is none, never a
    /// reach further back*.
    private static func startingNumber(
        for commitment: Commitment, heldNumber: Decimal?, on date: CalendarDate, in history: History
    ) -> Decimal? {
        guard heldNumber == nil, case .number(let range) = commitment.kind,
            !(range?.isShort ?? false)
        else {
            return nil
        }

        guard let latest = history.latestNumber(for: commitment, before: date) else {
            return nil
        }

        if let range, !(range.lowest <= latest && latest <= range.highest) {
            return nil
        }

        return latest
    }

    /// The day view of the calendar date one day before this one's, or `nil` when this day view
    /// is of 1 January 1583.
    public func previousDay(of commitments: [Commitment], in history: History) -> DayView? {
        guard let previousDate = date.adding(days: -1) else {
            return nil
        }

        return DayView(of: commitments, on: previousDate, in: history)
    }

    /// The day view of the calendar date one day before this one's, or `nil` when this day view
    /// is of 1 January 1583.
    public func previousDay(of groups: [Roster.Group], in history: History) -> DayView? {
        guard let previousDate = date.adding(days: -1) else {
            return nil
        }

        return DayView(of: groups, on: previousDate, in: history)
    }

    /// The day view of the calendar date one day after this one's, or `nil` when this day view
    /// is of 31 December 9999.
    public func nextDay(of commitments: [Commitment], in history: History) -> DayView? {
        guard let nextDate = date.adding(days: 1) else {
            return nil
        }

        return DayView(of: commitments, on: nextDate, in: history)
    }

    /// The day view of the calendar date one day after this one's, or `nil` when this day view
    /// is of 31 December 9999.
    public func nextDay(of groups: [Roster.Group], in history: History) -> DayView? {
        guard let nextDate = date.adding(days: 1) else {
            return nil
        }

        return DayView(of: groups, on: nextDate, in: history)
    }
}

/// A range is short where both its bounds are whole numbers and it holds eleven whole numbers or
/// fewer, both bounds counted — `CONTEXT.md` § *Short range*. A short range's number entry is
/// chosen from `wholeNumbers`; every other range is typed. Kept here rather than on
/// `Commitment.Range` itself, where the day view's entries are; `LookBack` reads `isShort` too, so
/// the Kit has one short-range rule.
extension Commitment.Range {
    var isShort: Bool {
        guard lowest.isWholeNumber, highest.isWholeNumber else {
            return false
        }
        return (highest - lowest + 1) <= 11
    }

    /// Every whole number from `lowest` to `highest`, both included, lowest first — the values a
    /// short range's entry offers. Bounded to `highest − lowest + 1` steps by the loop itself, so
    /// it can never run more than eleven times: a `Decimal` past its own precision can make
    /// `value + 1 == value` hold forever (`1e50 + 1 == 1e50`), so the loop counts steps down
    /// rather than comparing `value` against `highest` on every pass.
    fileprivate var wholeNumbers: [Decimal] {
        let stepCount = NSDecimalNumber(decimal: highest - lowest + 1).intValue
        var values: [Decimal] = []
        var value = lowest
        for _ in 0..<max(stepCount, 0) {
            values.append(value)
            value += 1
        }
        return values
    }
}

extension Decimal {
    /// Whether this decimal holds no fractional part — 40 is, 40.5 is not, and 40.0 is (a
    /// `Decimal`'s own trailing zeros never make it fractional). Compares against the value
    /// rounded toward zero, so how many trailing zeros this decimal's own representation happens
    /// to carry never changes the answer.
    fileprivate var isWholeNumber: Bool {
        guard !isNaN else {
            return false
        }
        var rounded = Decimal()
        var value = self
        NSDecimalRound(&rounded, &value, 0, .down)
        return rounded == self
    }
}
