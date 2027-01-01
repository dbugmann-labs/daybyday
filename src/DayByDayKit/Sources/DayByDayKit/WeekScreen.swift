import Foundation
import Observation

/// Every commitment against one week, Monday through Sunday, over a record place and a roster
/// place, and the happenings that came in it over a happening place. See
/// `openspec/changes/add-week-screen/design.md` § *The seam* and
/// `openspec/changes/show-happenings-in-the-week/design.md` § *The seam*.
@MainActor
@Observable
public final class WeekScreen {
    /// One week as it is drawn.
    public struct Week: Hashable, Sendable {
        public let inWords: String
        public let days: [Day]
        public let groups: [Group]
        /// The week's happening lines under their heading, `nil` where no happening came.
        public let happenings: HappeningGroup?
    }

    /// One of a week's seven days: its letter, its date — `nil` past either end of the calendar —
    /// and whether it is the today.
    public struct Day: Hashable, Sendable {
        public let letter: String
        public let date: CalendarDate?
        public let isToday: Bool
    }

    public struct Group: Hashable, Sendable {
        public let category: String?
        public let rows: [Row]
    }

    public struct Row: Hashable, Sendable {
        public let name: String
        public let quotaInWords: String?
        public let marks: [Mark]
    }

    public struct Mark: Hashable, Sendable {
        public let outcome: DayOutcome?
        public let inWords: String?
        public let dueDayWent: ShiftDirection?
    }

    public struct HappeningGroup: Hashable, Sendable {
        public let heading: String
        public let lines: [HappeningLine]
    }

    public struct HappeningLine: Hashable, Sendable {
        public let name: String
        public let timesInWords: String
        public let timesReadAloud: String
        public let marks: [HappeningMark]
    }

    public struct HappeningMark: Hashable, Sendable {
        public let times: Int
        public let inWords: String?
    }

    private static let letters = ["M", "T", "W", "T", "F", "S", "S"]

    public private(set) var week: Week
    public private(set) var previousWeek: Week?
    public private(set) var nextWeek: Week?
    /// What this screen is doing with the record, and with the roster, as a day screen says it.
    public private(set) var recordState: DayScreen.RecordState
    public private(set) var rosterState: RosterState
    /// What this screen is doing with the happenings, read on their own.
    public private(set) var happeningState: RosterState

    /// Whether a copy could put right what cannot be read: exactly where the record, the roster or
    /// the happenings cannot be read for a cause other than a later version.
    public var saysACopyCanBeRestored: Bool {
        recordState == .unreadable || rosterState == .notKept || happeningState == .notKept
    }

    private let recordPlace: URL
    private let rosterPlace: URL
    private let happeningPlace: URL
    private var today: CalendarDate
    /// The first day of the week shown: its Monday, or the calendar's first day.
    private var shown: CalendarDate
    private var roster: Roster
    private var history: History
    private var happenings: Happenings

    public init(
        asOf today: CalendarDate,
        keepingRecordAt recordPlace: URL = DayScreen.recordPlace,
        keepingRosterAt rosterPlace: URL = DayScreen.rosterPlace,
        keepingHappeningsAt happeningPlace: URL? = nil
    ) {
        self.recordPlace = recordPlace
        self.rosterPlace = rosterPlace
        self.happeningPlace =
            happeningPlace ?? DayScreen.happeningPlace(besideRecordAt: recordPlace)
        self.today = today
        shown = WeekQuota.monday(of: today)
        let read = Self.read(recordAt: recordPlace, rosterAt: rosterPlace)
        roster = read.roster
        history = read.history
        recordState = read.recordState
        rosterState = read.rosterState
        let came = Self.readHappenings(at: self.happeningPlace)
        let held = came.happenings
        happenings = held
        happeningState = came.state
        week = Self.week(
            holding: today, today: today, roster: read.roster, history: read.history,
            happenings: held)
        formNeighbours()
    }

    /// Reads its places again and goes on showing the week shown, with what they now hold.
    public func returnedTo() {
        readAgain()
    }

    /// Takes `today` as this screen's today and reads its places again. Shows the present week
    /// where `today` is later than the last one, or where the week shown would be after the
    /// present one; otherwise the week it showed.
    public func shown(asOf today: CalendarDate) {
        let present = WeekQuota.monday(of: today)
        if self.today.days(until: today) > 0 || present.days(until: shown) > 0 {
            shown = present
        }
        self.today = today
        readAgain()
    }

    /// Shows the week before the one shown, where this screen offers it. Reads no place.
    public func showPreviousWeek() {
        guard let previousWeek, let start = previousStart else {
            return
        }
        nextWeek = week
        shown = start
        week = previousWeek
        self.previousWeek = previousStart.map(week(from:))
    }

    /// Shows the week after the one shown, where this screen offers it. Reads no place.
    public func showNextWeek() {
        guard let nextWeek, let start = nextStart else {
            return
        }
        let left = week
        shown = start
        week = nextWeek
        previousWeek = previousStart == nil ? nil : left
        self.nextWeek = nextStart.map(week(from:))
    }

    /// Shows the present week, reading no place; left as it is where it shows it already.
    public func showPresentWeek() {
        let present = WeekQuota.monday(of: today)
        guard shown != present else {
            return
        }
        shown = present
        week = week(from: present)
        formNeighbours()
    }

    /// The first day of the week before the one shown, where it is offered: exactly while a
    /// commitment on the roster, kept or stopped, is kept from a day before the one shown begins,
    /// or an occurrence of a happening lies on such a day.
    private var previousStart: CalendarDate? {
        let earliestCame = happenings.occurrences.map(\.day).min { $0.days(until: $1) > 0 }
        let earliest = [roster.earliestKeptFrom, earliestCame].compactMap { $0 }
            .min { $0.days(until: $1) > 0 }
        guard let earliest, earliest.days(until: shown) > 0 else {
            return nil
        }
        return shown.adding(days: -1).map(WeekQuota.monday(of:))
    }

    /// The first day of the week after the one shown, where it is offered: exactly while the one
    /// shown is before the present week.
    private var nextStart: CalendarDate? {
        guard shown.days(until: WeekQuota.monday(of: today)) > 0 else {
            return nil
        }
        return shown.adding(days: 7 - shown.weekday.placeFromMonday)
    }

    private func readAgain() {
        let read = Self.read(recordAt: recordPlace, rosterAt: rosterPlace)
        roster = read.roster
        history = read.history
        recordState = read.recordState
        rosterState = read.rosterState
        let came = Self.readHappenings(at: happeningPlace)
        happenings = came.happenings
        happeningState = came.state
        week = week(from: shown)
        formNeighbours()
    }

    private func formNeighbours() {
        previousWeek = previousStart.map(week(from:))
        nextWeek = nextStart.map(week(from:))
    }

    /// What stands at the happening place, read without writing it, as a day screen opens it: on
    /// its own, whatever the record and the roster are.
    private static func readHappenings(at place: URL) -> (
        happenings: Happenings, state: RosterState
    ) {
        let opened = DayScreen.openHappenings(at: place)
        return (opened.store?.happenings ?? Happenings(), opened.state)
    }

    /// What stands at the two places, read without writing either. A screen that cannot read one
    /// of the two holds no roster and no history, and so no row in any week.
    private static func read(recordAt recordPlace: URL, rosterAt rosterPlace: URL) -> (
        roster: Roster, rosterState: RosterState, history: History,
        recordState: DayScreen.RecordState
    ) {
        // Left as they stand, for a day screen to undo: a restore in progress leaves neither
        // place to be read, a save in progress not the record.
        let manager = FileManager.default
        if manager.fileExists(atPath: RestoreInProgress.place(besideRecordAt: recordPlace).path) {
            return (Roster(), .notKept, History(), .unreadable)
        }
        let saveStands = manager.fileExists(
            atPath: SaveInProgress.place(besideRecordAt: recordPlace).path)

        var rosterStore: RosterStore?
        var rosterState = RosterState.kept
        do {
            rosterStore = try RosterStore(at: rosterPlace)
        } catch RosterStoreError.laterForm {
            rosterState = .writtenByALaterVersion
        } catch {
            rosterState = .notKept
        }

        var recordStore: RecordStore?
        var recordState = saveStands ? DayScreen.RecordState.unreadable : .kept
        if !saveStands {
            do {
                recordStore = try RecordStore(at: recordPlace)
            } catch RecordStoreError.laterForm {
                recordState = .writtenByALaterVersion
            } catch {
                recordState = .unreadable
            }
        }

        guard let rosterStore, let recordStore else {
            return (Roster(), rosterState, History(), recordState)
        }
        // What a day screen would settle in the places, settled in memory alone.
        var roster = rosterStore.roster
        var history = recordStore.history
        _ = history.settle(rosterStore.fold)
        _ = history.erase(rosterStore.erased)
        _ = roster.takeBackUnkeptKeepings(recordedIn: history)
        return (roster, rosterState, history, recordState)
    }

    private func week(from start: CalendarDate) -> Week {
        Self.week(
            holding: start, today: today, roster: roster, history: history, happenings: happenings)
    }

    /// The week holding `date`, each of its seven days by letter and — `nil` past either end of
    /// the calendar — by date.
    private static func week(
        holding date: CalendarDate, today: CalendarDate, roster: Roster, history: History,
        happenings: Happenings
    ) -> Week {
        let place = date.weekday.placeFromMonday
        let dates = (0..<7).map { date.adding(days: $0 - place) }
        let held = dates.compactMap { $0 }
        return Week(
            inWords: LookBackWords.week(from: held.first!, through: held.last!),
            days: zip(letters, dates).map { Day(letter: $0, date: $1, isToday: $1 == today) },
            groups: groups(on: dates, today: today, roster: roster, history: history),
            happenings: group(of: happenings, on: dates, today: today))
    }

    /// The happening lines of the week whose days are `dates`: one for each happening, stopped or
    /// not, that came on one of them, in the order the happenings were made. Every occurrence of a
    /// day counts, whether that day is today's, before it or after.
    private static func group(
        of happenings: Happenings, on dates: [CalendarDate?], today: CalendarDate
    ) -> HappeningGroup? {
        let lines = happenings.all.compactMap { happening -> HappeningLine? in
            let times = dates.map { date in
                date.map { happenings.occurrences(of: happening, on: $0).count } ?? 0
            }
            let inTheWeek = times.reduce(0, +)
            guard inTheWeek > 0 else {
                return nil
            }
            return HappeningLine(
                name: happening.name, timesInWords: LookBackWords.timesShort(inTheWeek),
                timesReadAloud: LookBackWords.times(inTheWeek),
                marks: zip(dates, times).map { date, count in
                    HappeningMark(
                        times: count,
                        inWords: date.map {
                            LookBackWords.day($0, isToday: $0 == today, times: count)
                        })
                })
        }
        return lines.isEmpty ? nil : HappeningGroup(heading: "Happenings", lines: lines)
    }

    /// The groups of the week whose days are `dates`, in the order the day screen draws them in
    /// on the week's last day, or on today where today is earlier, the rows not on that day taken
    /// in at their places — `design.md` § *The day screen's groups, with the week's other rows
    /// taken in*.
    private static func groups(
        on dates: [CalendarDate?], today: CalendarDate, roster: Roster, history: History
    ) -> [Group] {
        let held = dates.compactMap { $0 }
        let rows = rows(on: dates, today: today, roster: roster, history: history)
        let last = held.last!
        let day = last.days(until: today) >= 0 ? last : today
        return roster.entryGroups(on: day, takingIn: Set(rows.keys), recordedIn: history)
            .compactMap { group in
                let inGroup = group.places.compactMap { rows[$0] }
                return inGroup.isEmpty ? nil : Group(category: group.category, rows: inGroup)
            }
    }

    /// The rows of the week, each at the place in `roster`'s entries of the era that holds its
    /// last counted day, the era whose category it stands under. Each commitment is read as its
    /// look-back reads it: the same chain, the same era holding a day, the same reading of the
    /// day — `design.md` § *One path for what a day was*.
    private static func rows(
        on dates: [CalendarDate?], today: CalendarDate, roster: Roster, history: History
    ) -> [Int: Row] {
        let eras = Dictionary(grouping: roster.entries.indices) {
            roster.entries[$0].commitment.identity
        }
        var rows: [Int: Row] = [:]
        for places in eras.values {
            let commitment = roster.entries[places[0]].commitment
            let chain = WeekQuota.chain(of: commitment, in: roster)
            // A row is for a commitment a day of the week counts for, today at the latest. Its
            // chain stands in the order of its places.
            let throughToday = dates.compactMap { $0 }.filter { $0.days(until: today) >= 0 }
            guard
                let era = throughToday.reversed().lazy.compactMap({ day in
                    chain.firstIndex { $0.holds(day, in: history) }
                }).first
            else {
                continue
            }
            let marks = dates.map { date in
                mark(on: date, chain: chain, today: today, history: history)
            }
            rows[places[era]] = Row(
                name: commitment.name,
                quotaInWords: figure(of: chain, on: throughToday, today: today, history: history),
                marks: marks)
        }
        return rows
    }

    /// The figure a weekly quota's row says of the week whose days through today are `throughToday`:
    /// the days kept out of what the week owes, as a day screen's row counts them — `nil` where no
    /// weekly quota holds one of those days.
    private static func figure(
        of chain: [WeekQuota.Link], on throughToday: [CalendarDate], today: CalendarDate,
        history: History
    ) -> String? {
        let heldByAQuota = throughToday.contains { day in
            if case .weeklyQuota = WeekQuota.link(holding: day, in: chain, history: history)?
                .commitment.schedule
            {
                true
            } else {
                false
            }
        }
        guard heldByAQuota,
            let standing = WeekQuota.standing(
                monday: throughToday[0], links: chain, history: history, keptThrough: today)
        else {
            return nil
        }
        return LookBackWords.fraction(kept: standing.kept, due: standing.owed)
    }

    /// What one day of a row says: nothing past the calendar's end; after today its date and which
    /// way a due day went from it; otherwise what a month calendar says of it.
    private static func mark(
        on date: CalendarDate?, chain: [WeekQuota.Link], today: CalendarDate, history: History
    ) -> Mark {
        guard let date else {
            return Mark(outcome: nil, inWords: nil, dueDayWent: nil)
        }
        let link = WeekQuota.link(holding: date, in: chain, history: history)
        let went = link?.commitment(on: date, in: history).dueDayWent(on: date)
        guard date.days(until: today) >= 0 else {
            return Mark(outcome: nil, inWords: LookBackWords.day(date), dueDayWent: went)
        }
        var outcome: DayOutcome?
        if case .outcome(let held) = DayReading(of: date, in: link, asOf: today, history: history) {
            outcome = held
        }
        return Mark(
            outcome: outcome,
            inWords: LookBackWords.day(date, isToday: date == today, outcome: outcome),
            dueDayWent: went)
    }
}
