import Foundation
import Observation
#if canImport(os)
import os
#endif

/// The day view a person is looking at, and the record it is read from and kept at. See
/// `openspec/specs/day-screen/spec.md` for the behaviour contract and this change's `design.md`
/// § *The seam* for why the surface is shaped this way.
@MainActor
@Observable
public final class DayScreen {
    /// A look-back opened from a row: the commitment it is at, and the commitments screen to look
    /// back on.
    public struct LookBackPage {
        public let screen: CommitmentsScreen
        public let commitment: Commitment
    }

    /// What a day screen is doing with the record at its place.
    public enum RecordState: Equatable, Sendable {
        /// The record was read, and a tick made on this screen is kept.
        case kept
        /// The record could not be read, for a reason a person cannot act on differently.
        case unreadable
        /// The record was written by a later version of DayByDay. It is whole; the app is what is
        /// behind, and what is at the place must not be replaced.
        case writtenByALaterVersion
    }

    /// What a day screen is doing with the one-offs at its place. `design.md` § *The seam*.
    public enum OneOffState: Equatable, Sendable {
        /// The one-offs were read, and a change made on this screen is kept.
        case kept
        /// The one-offs could not be read, for a reason a person cannot act on differently.
        case unreadable
        /// The one-offs were written by a later version of DayByDay. They are whole; the app is
        /// what is behind, and what is at the place must not be replaced.
        case writtenByALaterVersion
    }

    /// What a day screen says about birthdays: off before anything about the calendar or the
    /// birthday ticks is asked; then whether the calendar could be read; then the birthday
    /// ticks. `design.md` § *One state, the calendar first*.
    public enum BirthdayState: Equatable, Sendable {
        /// Birthdays are off — no calendar and no birthday switch were handed in, or the switch
        /// reads off. The calendar is asked nothing.
        case off
        /// Birthdays are on, but the calendar could not be read. No Birthdays group is drawn,
        /// on any day, and nothing is said about the birthday ticks.
        case calendarUnreadable
        /// Birthdays are on and the calendar answered; the birthday ticks were read, and a tick
        /// made on this screen is kept.
        case on
        /// Birthdays are on and the calendar answered, but the birthday ticks could not be
        /// read, for a reason a person cannot act on differently.
        case ticksUnreadable
        /// Birthdays are on and the calendar answered, but the birthday ticks were written by a
        /// later version of DayByDay. They are whole; the app is what is behind, and what is at
        /// the place must not be replaced.
        case ticksWrittenByALaterVersion
    }

    /// What a day screen is doing with the birthday ticks at its place — read at `init` and
    /// `shown(asOf:)` only, exactly as `recordState` and `oneOffState` are, but never given back
    /// on its own: `BirthdayState` folds this in behind whether the calendar itself could be
    /// read. `design.md` § *One state, the calendar first*.
    private enum BirthdayTicksState: Equatable {
        case kept
        case unreadable
        case writtenByALaterVersion
    }

    /// What the last ask of the calendar, for the span around whichever day was last formed,
    /// came back as — cached so a neighbour's day view reads it back rather than asking again.
    /// `design.md` § *Asked once per forming of the shown day, for three days*. The birthdays
    /// `.read` holds are already filtered to the span that was actually asked for.
    private enum CalendarReading {
        case off
        case unreadable
        case read([Birthday])
    }

    /// Whether a day screen offers folding a group, and whether that group stands folded.
    public enum Folding: Hashable, Sendable {
        case notOffered, open, folded
    }

    private let commitments: [Commitment]
    private let recordPlace: URL
    private let rosterPlace: URL
    private let oneOffPlace: URL
    private let birthdayPlace: URL
    private let happeningPlace: URL
    private let calendar: BirthdayCalendar?
    private let birthdaySwitch: BirthdaySwitch?
    private let rhythmSwitch: RhythmSwitch?
    private var today: CalendarDate
    private var shownDay: CalendarDate
    private var recordStore: RecordStore?
    private var roster: Roster
    private var oneOffStore: OneOffStore?
    private var birthdayStore: BirthdayStore?
    private var happeningStore: HappeningStore?
    private var birthdayTicksState: BirthdayTicksState
    private var lastBirthdayReading: CalendarReading
    /// The categories of the finished groups that stand folded. Kept nowhere but here, beside the
    /// day view, so that forming it again forgets nothing.
    private var foldedCategories: Set<String> = []

    /// The copy place this screen writes to after every change it keeps — `nil` where none was
    /// handed in, which is the whole of "no copying": every call site that reaches a place
    /// compiles and behaves unchanged. `openspec/changes/copy-on-every-change/design.md` § *One
    /// copy place, handed to both screens*.
    private let copyPlace: CopyPlace?

    /// The place happenings are kept at: one file, in the same directory as `recordPlace`, but
    /// none of the places beside it. `openspec/changes/add-happening/design.md` § *Migration*.
    public static var happeningPlace: URL {
        applicationSupportPlace(fileName: "happenings.json")
    }

    /// The place a day screen keeps its record when it is not told another: one file, in a
    /// directory of this app's own, under the platform's application-support directory.
    public static var recordPlace: URL {
        applicationSupportPlace(fileName: "record.json")
    }

    /// The place a day screen keeps its roster when it is not told another: one file, in the same
    /// directory as `recordPlace`, but not the same file.
    public static var rosterPlace: URL {
        applicationSupportPlace(fileName: "roster.json")
    }

    /// The place a day screen keeps its one-offs when it is not told another: one file, in the
    /// same directory as `recordPlace` and `rosterPlace`, but not either of those files.
    public static var oneOffPlace: URL {
        applicationSupportPlace(fileName: "one-offs.json")
    }

    /// The place a day screen keeps its birthday ticks when it is not told another: one file,
    /// in the same directory as `recordPlace`, `rosterPlace` and `oneOffPlace`, but none of
    /// those files, and not `BirthdaySwitch.place` either. `design.md` § *Migration*.
    public static var birthdayPlace: URL {
        applicationSupportPlace(fileName: "birthday-ticks.json")
    }

    /// The place named `fileName`, inside a directory of this app's own under the platform's
    /// application-support directory. `recordPlace` and `rosterPlace` differ only in `fileName`.
    private static func applicationSupportPlace(fileName: String) -> URL {
        let applicationSupport = FileManager.default.urls(
            for: .applicationSupportDirectory, in: .userDomainMask)[0]
        return applicationSupport
            .appendingPathComponent("DayByDay", isDirectory: true)
            .appendingPathComponent(fileName)
    }

    /// The place a screen given no happening place of its own keeps its happenings at: one file,
    /// `happenings.json`, beside `recordPlace`, on the footing of `birthdayPlace(besideRecordAt:)`.
    nonisolated static func happeningPlace(besideRecordAt recordPlace: URL) -> URL {
        recordPlace.deletingLastPathComponent().appendingPathComponent("happenings.json")
    }

    /// The place a screen given no present-idea place of its own keeps its present ideas at: one
    /// file, `present-ideas.json`, beside `recordPlace`. Where `recordPlace` is itself
    /// `DayScreen.recordPlace`, this equals `BirthdaysScreen.presentIdeaPlace`.
    nonisolated static func presentIdeaPlace(besideRecordAt recordPlace: URL) -> URL {
        recordPlace.deletingLastPathComponent().appendingPathComponent("present-ideas.json")
    }

    /// The place a screen given no meal place of its own keeps its meals at: one file,
    /// `meals.json`, beside `recordPlace`. Where `recordPlace` is itself `DayScreen.recordPlace`,
    /// this equals `MealsScreen.mealPlace`.
    nonisolated static func mealPlace(besideRecordAt recordPlace: URL) -> URL {
        recordPlace.deletingLastPathComponent().appendingPathComponent("meals.json")
    }

    /// The place a screen given no birthday place of its own keeps its birthday ticks at: one
    /// file, `birthday-ticks.json`, beside `recordPlace` — whatever `recordPlace` is, real or a
    /// test's own temporary one. `design.md` § *A birthday place not given is the one beside the
    /// record place*: every screen (`DayScreen`, `CommitmentsScreen`, `CopyPlace`) given no
    /// birthday place falls back to this, so a test that hands a temporary record place never has
    /// a birthday place default to the real Application Support file. Where `recordPlace` is
    /// itself `DayScreen.recordPlace`, this equals `DayScreen.birthdayPlace` above.
    static func birthdayPlace(besideRecordAt recordPlace: URL) -> URL {
        recordPlace.deletingLastPathComponent().appendingPathComponent("birthday-ticks.json")
    }

    /// Opens on `today`, reading the record kept at `recordPlace`. `copyingTo` is the copy place
    /// a kept change writes to, `nil` by default so every existing call site still compiles
    /// unchanged — `openspec/changes/copy-on-every-change/design.md` § *The seam*.
    /// `readingBirthdaysFrom` and `whileOn` are `nil` by default for the same reason — every
    /// existing call site draws no Birthdays group and asks no calendar, `design.md` § *One
    /// state, the calendar first*: birthdays are off wherever either is missing.
    /// `sayingRhythmsWhileOn` is `nil` by default too, and a screen handed none answers as one
    /// whose rhythm switch is off.
    public init(
        startingFrom dayOne: [Commitment],
        asOf today: CalendarDate,
        keepingRecordAt recordPlace: URL = DayScreen.recordPlace,
        keepingRosterAt rosterPlace: URL = DayScreen.rosterPlace,
        keepingOneOffsAt oneOffPlace: URL = DayScreen.oneOffPlace,
        keepingBirthdayTicksAt birthdayPlace: URL? = nil,
        keepingHappeningsAt happeningPlace: URL? = nil,
        readingBirthdaysFrom calendar: BirthdayCalendar? = nil,
        whileOn birthdaySwitch: BirthdaySwitch? = nil,
        sayingRhythmsWhileOn rhythmSwitch: RhythmSwitch? = nil,
        copyingTo copyPlace: CopyPlace? = nil
    ) {
        self.commitments = dayOne
        self.today = today
        self.shownDay = today
        self.recordPlace = recordPlace
        self.rosterPlace = rosterPlace
        self.oneOffPlace = oneOffPlace
        self.birthdayPlace = birthdayPlace ?? Self.birthdayPlace(besideRecordAt: recordPlace)
        self.happeningPlace = happeningPlace ?? Self.happeningPlace(besideRecordAt: recordPlace)
        self.calendar = calendar
        self.birthdaySwitch = birthdaySwitch
        self.rhythmSwitch = rhythmSwitch
        self.copyPlace = copyPlace

        let read = Self.readRecordAndRoster(
            recordAt: recordPlace, rosterAt: rosterPlace, oneOffAt: oneOffPlace,
            birthdayTicksAt: self.birthdayPlace,
            happeningsAt: self.happeningPlace, takingOnIfEmpty: dayOne)
        self.recordStore = read.recordStore
        self.recordState = read.recordState
        self.rosterState = read.rosterState
        self.roster = read.roster
        self.oneOffStore = read.oneOffStore
        self.oneOffState = read.oneOffState

        let openedBirthdays = Self.openBirthdays(at: self.birthdayPlace)
        self.birthdayStore = openedBirthdays.store
        self.birthdayTicksState = openedBirthdays.state

        let openedHappenings = Self.openHappenings(at: self.happeningPlace)
        self.happeningStore = openedHappenings.store
        self.happeningState = openedHappenings.state
        self.happenings = Self.notStopped(openedHappenings.store)

        // `calendar` and `birthdaySwitch` here are the parameters above, not `self.calendar` and
        // `self.birthdaySwitch`: `self` is not yet fully initialized (`dayView` is being assigned
        // right now), so neither can be read back — the same reason `today`, not `self.today`,
        // is used just below.
        let reading = Self.readCalendar(
            for: today, calendar: calendar, isOn: birthdaySwitch?.isOn ?? false)
        self.lastBirthdayReading = reading
        self.birthdayState = Self.birthdayState(from: reading, ticksState: openedBirthdays.state)

        // `today` here is the parameter above, not `self.today`: `self` is not yet fully
        // initialized (`dayView` is being assigned right now), so `self.shownDay` cannot be read
        // back. The parameter holds the same value `shownDay` was just set to, two lines up.
        self.dayView = Self.formDayView(
            of: read.roster.groups(on: today, recordedIn: read.recordStore?.history), roster: read.roster,
            oneOffs: read.oneOffStore, asOf: today, on: today,
            in: read.recordStore?.history,
            birthdayGroup: Self.birthdayGroup(
                on: today, from: reading, calendar: calendar, ticks: openedBirthdays.store?.ticks)
        ).withHappenings(openedHappenings.store?.happenings ?? Happenings())
        foldFinishedGroups()
    }

    /// Whether `group` stands folded, stands open and can be folded, or offers no folding.
    public func folding(of group: DayView.Group) -> Folding {
        guard let category = finishedCategory(of: group) else {
            return .notOffered
        }
        return foldedCategories.contains(category) ? .folded : .open
    }

    /// `group`'s category where folding is offered for it — a finished group of the today, under a
    /// category — and `nil` otherwise. Reads the group's own date, so the today drawn beside the
    /// day shown answers for itself.
    private func finishedCategory(of group: DayView.Group) -> String? {
        guard group.rows.first?.date == today, group.rows.allSatisfy(\.leavesNothingToDo) else {
            return nil
        }
        return group.category
    }

    /// Folds `group` where it stands open and unfolds it where it is folded, touching no other.
    public func toggleFold(of group: DayView.Group) {
        guard dayView.groups.contains(group), let category = finishedCategory(of: group) else {
            return
        }
        foldedCategories.formSymmetricDifference([category])
    }

    /// The categories of the today's finished groups, whichever day is shown.
    private var finishedCategories: Set<String> {
        let groups = shownDay == today ? dayView.groups : dayView(on: today).groups
        return Set(groups.compactMap(finishedCategory(of:)))
    }

    /// Folds every finished group of the today, and no other.
    private func foldFinishedGroups() {
        foldedCategories = finishedCategories
    }

    /// Whether this screen offers the way to the Birthdays screen: exactly while birthdays are on
    /// as of the last forming of the day view, whichever day is shown. Asks nothing.
    public var offersGoingToBirthdays: Bool { birthdayState != .off }

    /// The Birthdays screen this one opens, as of the today it was last handed, whichever day it
    /// is showing, or `nil` where it offers no way. Keeps present ideas beside the record place
    /// and copies to this screen's copy place. Leaves the day shown as it was.
    public func birthdaysScreen() -> BirthdaysScreen? {
        guard offersGoingToBirthdays, let calendar, let birthdaySwitch else {
            return nil
        }
        return BirthdaysScreen(
            asOf: today, readingBirthdaysFrom: calendar, whileOn: birthdaySwitch,
            keepingPresentIdeasAt: Self.presentIdeaPlace(besideRecordAt: recordPlace),
            copyingTo: copyPlace)
    }

    /// Whether this screen offers a look-back from `row`. Asked of every row on every redraw, so
    /// it reads nothing but what this screen already holds.
    public func offersLookBack(for row: DayView.Row) -> Bool {
        recordStore != nil && dayView.rows.contains(row)
    }

    /// The look-back `row` opens, or `nil` where this screen offers none from it: the row's
    /// commitment, and a commitments screen of its own over this screen's places and copy place,
    /// opened as of the today this screen was last handed, whichever day it is showing. Opens
    /// files, so it is asked on the tap alone.
    public func lookBackPage(for row: DayView.Row) -> LookBackPage? {
        guard offersLookBack(for: row) else {
            return nil
        }
        return LookBackPage(
            screen: CommitmentsScreen(
                asOf: today, keepingRosterAt: rosterPlace, keepingRecordAt: recordPlace,
                keepingOneOffsAt: oneOffPlace, keepingBirthdayTicksAt: birthdayPlace,
                keepingHappeningsAt: happeningPlace,
                keepingPresentIdeasAt: Self.presentIdeaPlace(besideRecordAt: recordPlace),
                whileOn: birthdaySwitch, copyingTo: copyPlace),
            commitment: row.commitment)
    }

    /// Opens the happening place at `place`, telling apart the one refusal a person can act on
    /// differently, a later form, from every other. Writes nothing.
    private static func openHappenings(at place: URL) -> (store: HappeningStore?, state: RosterState) {
        do {
            return (try HappeningStore(at: place), .kept)
        } catch HappeningStoreError.laterForm {
            return (nil, .writtenByALaterVersion)
        } catch {
            return (nil, .notKept)
        }
    }

    /// Opens the happening place afresh and lists what it holds, or lists none and says why.
    private func readHappenings() {
        let opened = Self.openHappenings(at: happeningPlace)
        happeningStore = opened.store
        happeningState = opened.state
        happenings = Self.notStopped(opened.store)
    }

    /// The happenings `store` holds that are not stopped, in the order held: those a day screen
    /// lists and offers noting. A stopped one still has its rows, read from every happening held.
    private static func notStopped(_ store: HappeningStore?) -> [Happening] {
        guard let held = store?.happenings else {
            return []
        }
        return held.all.filter { !held.isStopped($0) }
    }

    /// What the happening store holds as it stands, or nothing where the screen is not keeping it.
    private var heldHappenings: Happenings {
        happeningStore?.happenings ?? Happenings()
    }

    /// What reading the record, the roster and the one-off places produces: a restore in
    /// progress undone first, then a save in progress — `openspec/changes/restore-from-a-copy
    /// /design.md` § *Whole or nothing, across a stop* (ADR-1056) and `openspec/specs/commitment
    /// /spec.md` § *Reading the places undoes a torn save as it was, before anything is drawn from
    /// them* — then the roster opened, taking on `dayOne` where it holds nothing, the record
    /// opened, any orphaned record carried back to its one possible source, and the one-offs
    /// opened. Shared by `init` and
    /// `shown(asOf:)`, which always read all three; `returnedTo()` undoes a restore in progress
    /// the same way this does, before either of its own two paths, but does not share this
    /// function for what follows — `returnedToAfterARestore()` then reopens all three
    /// unconditionally, and `returnedToOrdinarily()` reads its record place, and calls
    /// `SaveInProgress`, only where it is already keeping one — so both call `RestoreInProgress`
    /// and `SaveInProgress` directly rather than through this. Where the restore in progress
    /// cannot be undone, nothing is read at all, from any of the three, for `init` and
    /// `shown(asOf:)` — `openspec/changes/restore-from-a-copy/specs/restore/spec.md` § *A restore
    /// that cannot be made whole leaves the three places as they were*: "nothing SHALL be read
    /// from those places nor written over them." The one exception is a day screen returned to
    /// ordinarily from a commitments screen that restored no copy: it keeps what it had already
    /// read instead, which is `returnedToOrdinarily()`'s own case, not this function's.
    /// Where only the save in progress cannot be undone, the record answers as one that could not
    /// be read without opening it for real — `openspec/changes/save-change-whole/design.md` §
    /// *A torn save that cannot be undone reuses two existing states* — and the roster is opened
    /// read-only: taking `dayOne` on
    /// writes the roster place, which the same requirement's "write nothing at either place"
    /// forbids while a torn save stands unresolved, so the check runs first and day one is
    /// offered only once it has cleared. `openspec/specs/commitment/spec.md` § *A torn save that
    /// cannot be undone keeps nothing from the record place*. The one-offs, unlike the record,
    /// are unaffected by a torn save — that condition is specific to the record and the roster —
    /// so they are still opened in that branch.
    private static func readRecordAndRoster(
        recordAt recordPlace: URL, rosterAt rosterPlace: URL, oneOffAt oneOffPlace: URL,
        birthdayTicksAt birthdayPlace: URL, happeningsAt happeningPlace: URL,
        takingOnIfEmpty dayOne: [Commitment]
    ) -> (
        recordStore: RecordStore?, recordState: RecordState, roster: Roster, rosterState: RosterState,
        oneOffStore: OneOffStore?, oneOffState: OneOffState
    ) {
        // A restore in progress that cannot be undone: nothing is read from the three places nor
        // written over them — `openspec/changes/restore-from-a-copy/design.md` § *Whole or
        // nothing, across a stop* (ADR-1056), a stricter rule than a torn save's own read-only
        // fallback just below, which still reads a roster this condition never reaches for.
        guard
            RestoreInProgress.undoTornRestore(
                recordAt: recordPlace, rosterAt: rosterPlace, oneOffsAt: oneOffPlace,
                birthdayTicksAt: birthdayPlace, happeningsAt: happeningPlace)
        else {
            return (nil, .unreadable, Roster(), .notKept, nil, .unreadable)
        }
        guard SaveInProgress.undoTornSave(recordAt: recordPlace, rosterAt: rosterPlace) else {
            let readOnly = Self.openRoster(at: rosterPlace, takingOnIfEmpty: [])
            let openedOneOffs = Self.openOneOffs(at: oneOffPlace)
            return (
                nil, .unreadable, readOnly.roster, readOnly.state, openedOneOffs.store,
                openedOneOffs.state
            )
        }

        let openedRoster = Self.openRoster(at: rosterPlace, takingOnIfEmpty: dayOne)

        var recordStore = Self.open(at: recordPlace)
        var roster = openedRoster.roster
        if let store = recordStore.store, openedRoster.state == .kept {
            recordStore = Self.settleAndErase(
                store, fold: openedRoster.fold, erased: openedRoster.erased,
                against: openedRoster.roster)
            if let kept = recordStore.store {
                roster = Self.undoingUnkeptKeepings(
                    in: roster, at: rosterPlace, recordedIn: kept.history)
            }
        }

        let openedOneOffs = Self.openOneOffs(at: oneOffPlace)

        return (
            recordStore.store, recordStore.state, roster, openedRoster.state,
            openedOneOffs.store, openedOneOffs.state
        )
    }

    /// `roster`, with every shift a keeping made onto a day `history` holds no record of taken
    /// back and kept at `place` in one write: what a stop between the two writes of a keeping or
    /// of its take-back leaves, ADR-1070. Answers `roster` as it was where there is none, or
    /// where `place` cannot be written, the next reading trying again. No change a person made,
    /// so no copy is asked for.
    private static func undoingUnkeptKeepings(
        in roster: Roster, at place: URL, recordedIn history: History
    ) -> Roster {
        var undone = roster
        guard undone.takeBackUnkeptKeepings(recordedIn: history),
            (try? RosterStore(at: place).replace(with: undone)) == true
        else {
            return roster
        }
        return undone
    }

    /// Settles `store`'s history onto `fold`, erases the records of `erased` and carries any
    /// orphaned record back against `roster`, in that order — `design.md` § *Migration*. Where
    /// the erasure cannot be written, `store` is answered without its record, `.unreadable`:
    /// `openspec/changes/delete-a-commitment-for-good/specs/commitment/spec.md` § *Reading the
    /// places erases the records of a commitment a stored roster held removed*.
    private static func settleAndErase(
        _ store: RecordStore, fold: [CommitmentRecord: Commitment.Identity?],
        erased: Set<Commitment.Identity>, against roster: Roster
    ) -> (store: RecordStore?, state: RecordState) {
        _ = try? store.settle(fold)

        if !erased.isEmpty {
            do {
                try store.erase(erased)
            } catch {
                return (nil, .unreadable)
            }
        }

        SaveInProgress.carryBackOrphanedRecords(in: store, against: roster)
        return (store, .kept)
    }

    /// Opens the record at `place`, telling apart the one refusal a person can act on
    /// differently: `RecordStoreError.laterForm` says the record was written by a later version
    /// of DayByDay, and every other reason a store can refuse to open — a run of bytes that is
    /// not a record, a tick that could not be formed, or anything Foundation itself throws — is
    /// answered alike, as `.unreadable`.
    private static func open(at place: URL) -> (store: RecordStore?, state: RecordState) {
        do {
            let store = try RecordStore(at: place)
            return (store, .kept)
        } catch RecordStoreError.laterForm {
            return (nil, .writtenByALaterVersion)
        } catch {
            return (nil, .unreadable)
        }
    }

    /// Opens the one-offs at `place`, telling apart the one refusal a person can act on
    /// differently — `OneOffStoreError.laterForm` says the one-offs were written by a later
    /// version of DayByDay — exactly as `open(at:)` answers the record's own refusals.
    private static func openOneOffs(at place: URL) -> (store: OneOffStore?, state: OneOffState) {
        do {
            let store = try OneOffStore(at: place)
            return (store, .kept)
        } catch OneOffStoreError.laterForm {
            return (nil, .writtenByALaterVersion)
        } catch {
            return (nil, .unreadable)
        }
    }

    /// Forms a day view of `groups` on `date`, from `history`, and of the one-offs `oneOffStore`
    /// holds as of `today` — or of no one-offs at all where `oneOffStore` is `nil`, so a screen
    /// not keeping one-offs draws no One-offs group rather than an empty one. `design.md` § *The
    /// empty group is the offer*. `roster` is the roster `groups` was read from, so a
    /// weekly-quota row can read its commitment's whole chain rather than the one era `groups`
    /// itself holds — `openspec/changes/stop-and-resume-as-eras/design.md` § *One week rule, in
    /// one place*. `birthdayGroup` is `date`'s own Birthdays group, formed by the caller —
    /// `nil` where birthdays are off, the calendar could not be read, or none fall on `date`.
    /// Required, not defaulted (G7 review finding 3): every caller already forms this value —
    /// this type's own instance `birthdayGroup(on:)`, or, from `init`, the static function
    /// directly — so a default here would only let a later call site that forgot the argument
    /// compile clean and silently drop the group instead of failing to build.
    private static func formDayView(
        of groups: [Roster.Group], roster: Roster, oneOffs oneOffStore: OneOffStore?,
        asOf today: CalendarDate, on date: CalendarDate, in history: History?,
        birthdayGroup: DayView.BirthdayGroup?
    ) -> DayView {
        // Only the today holds a waiting row, and only a record that was read says that
        // nothing was recorded.
        let waiting =
            date == today ? history.map { roster.waitingDays(on: today, recordedIn: $0) } ?? [:] : [:]
        let history = history ?? History()
        guard let oneOffStore else {
            return DayView(
                of: groups, on: date, in: history, roster: roster, birthdayGroup: birthdayGroup,
                waiting: waiting
            ).withDaysAway(of: roster)
        }
        return DayView(
            of: groups, oneOffs: oneOffStore.oneOffs, asOf: today, on: date, in: history,
            roster: roster, birthdayGroup: birthdayGroup, waiting: waiting
        ).withDaysAway(of: roster)
    }

    /// Opens the birthday ticks at `place`, telling apart the one refusal a person can act on
    /// differently — a later form — exactly as `open(at:)` and `openOneOffs(at:)` answer their
    /// own refusals. Opening writes nothing, and is called at `init` and `shown(asOf:)` only —
    /// `design.md` § *The switch at every forming, the birthday place at opening and showing*.
    private static func openBirthdays(
        at place: URL
    ) -> (store: BirthdayStore?, state: BirthdayTicksState) {
        do {
            let store = try BirthdayStore(at: place)
            return (store, .kept)
        } catch BirthdayStoreError.laterForm {
            return (nil, .writtenByALaterVersion)
        } catch {
            return (nil, .unreadable)
        }
    }

    /// Reads `calendar` for the span around `day` — the day before through the day after,
    /// clamped at the supported range's own ends — filtered to birthdays actually falling
    /// inside that span, so a day the calendar hands but was not asked for is never drawn.
    /// `.off` where birthdays are off: no calendar was handed in, or `isOn` reads `false`, in
    /// which case the calendar is asked nothing at all. `.unreadable` where the ask throws.
    /// `design.md` § *Asked once per forming of the shown day, for three days*.
    private static func readCalendar(
        for day: CalendarDate, calendar: BirthdayCalendar?, isOn: Bool
    ) -> CalendarReading {
        guard let calendar, isOn else {
            return .off
        }

        let first = day.adding(days: -1) ?? day
        let last = day.adding(days: 1) ?? day

        guard let handed = try? calendar.reading(first, last) else {
            return .unreadable
        }

        let inSpan = handed.filter {
            first.days(until: $0.day) >= 0 && $0.day.days(until: last) >= 0
        }
        return .read(inSpan)
    }

    /// What a day screen says about birthdays, from a calendar reading already taken and the
    /// birthday ticks already read — `design.md` § *One state, the calendar first*: off before
    /// the calendar, then whether the calendar could be read, then the ticks.
    private static func birthdayState(
        from reading: CalendarReading, ticksState: BirthdayTicksState
    ) -> BirthdayState {
        switch reading {
        case .off:
            return .off
        case .unreadable:
            return .calendarUnreadable
        case .read:
            switch ticksState {
            case .kept: return .on
            case .unreadable: return .ticksUnreadable
            case .writtenByALaterVersion: return .ticksWrittenByALaterVersion
            }
        }
    }

    /// The Birthdays group `date` draws, from a calendar reading already taken — `nil` where
    /// birthdays are off, the calendar could not be read, or none fall on `date`. Rows are
    /// sorted by `calendar`'s own collation of their words, then by contact where neither comes
    /// before the other — `design.md` § *The calendar is handed in, and the Kit orders by the
    /// collation it is handed*. `ticks` is `nil` exactly where the birthday ticks could not be
    /// read, in which case every row says it is not ticked.
    private static func birthdayGroup(
        on date: CalendarDate, from reading: CalendarReading, calendar: BirthdayCalendar?,
        ticks: BirthdayTicks?
    ) -> DayView.BirthdayGroup? {
        guard case .read(let birthdays) = reading, let calendar else {
            return nil
        }
        let falling = Birthday.falling(on: date, among: birthdays)
        guard !falling.isEmpty else {
            return nil
        }

        let ordered = falling.sorted { first, second in
            if calendar.collating(first.words, second.words) {
                return true
            }
            if calendar.collating(second.words, first.words) {
                return false
            }
            return first.contact < second.contact
        }
        let rows = ordered.map { birthday in
            DayView.BirthdayRow(birthday: birthday, isTicked: ticks?.isTicked(birthday) ?? false)
        }
        return DayView.BirthdayGroup(heading: "Birthdays", rows: rows)
    }

    /// Opens the roster at `place`. A place written by a later version of DayByDay is told apart
    /// as `.writtenByALaterVersion`; every other reason the store can refuse to open is answered
    /// as `.notKept`, exactly as `open(at:)` answers the record's own refusals.
    ///
    /// Day one: when the roster this opens holds nothing at all, `dayOne` is taken on and kept at
    /// `place` before this returns, in the order it was handed. A roster already holding anything
    /// — including one every one of whose commitments has been stopped — is left exactly as it
    /// is. A failure keeping `dayOne` leaves `.notKept` and, ordinarily, a roster holding nothing:
    /// whatever of `dayOne` had already been kept at `place` before the failure is removed again
    /// on a best-effort basis, so nothing it takes on survives and a later `shown(asOf:)` finds
    /// `place` holding nothing and retries day one, exactly as it would have found it after a
    /// failure on the very first commitment. That removal can itself fail; when it does, `place`
    /// is left holding a partial day one instead, which reads back as a legitimate non-empty
    /// roster, and day one is not retried.
    private static func openRoster(
        at place: URL, takingOnIfEmpty dayOne: [Commitment]
    ) -> (
        state: RosterState, roster: Roster, fold: [CommitmentRecord: Commitment.Identity?],
        erased: Set<Commitment.Identity>
    ) {
        let store: RosterStore
        do {
            store = try RosterStore(at: place)
        } catch RosterStoreError.laterForm {
            return (.writtenByALaterVersion, Roster(), [:], [])
        } catch {
            return (.notKept, Roster(), [:], [])
        }

        guard store.roster == Roster() else {
            return (.kept, store.roster, store.fold, store.erased)
        }

        do {
            for commitment in dayOne {
                try store.add(commitment)
            }
        } catch {
            // The write that just failed may have left day one partly kept at `place` — but it
            // may equally have failed before any byte reached `place` at all (the spec'd case is
            // a path beneath an existing ordinary file, where `createDirectory` throws first).
            // Only attempt removal, and only log, when something is actually there to remove;
            // otherwise this is an ordinary refusal to write, not a partial roster left behind.
            if FileManager.default.fileExists(atPath: place.path) {
                do {
                    try FileManager.default.removeItem(at: place)
                } catch let removalError {
                    // This removal is what stops a later open from reading that partial write
                    // back as a legitimate roster. A failure here — a sticky bit this process may
                    // write but not unlink in, a `uchg` flag on the file — must not be swallowed
                    // the way `try?` swallows it: logged rather than thrown, because the screen's
                    // answer is `.notKept` either way — design.md's own reading of `RosterState`
                    // — and rule 5 forbids inventing a state the delta does not carry to say more
                    // than that.
                    let message =
                        "could not remove the partial roster left at \(place.path) after day one "
                        + "failed to write: \(String(describing: removalError))"
#if canImport(os)  // Linux, where CI tests the kit, has no unified log.
                    Logger(subsystem: "DayByDayKit", category: "RosterStore")
                        .error("\(message, privacy: .public)")
#endif
                }
            }
            return (.notKept, Roster(), [:], [])
        }

        return (.kept, store.roster, store.fold, store.erased)
    }

    /// The day view the person is looking at, as the record stood when it was last read.
    public private(set) var dayView: DayView {
        // Every change forms the day view again, so this is where a folded group that has
        // something left to do, on this day or another, stops being folded.
        didSet {
            if !foldedCategories.isEmpty {
                foldedCategories.formIntersection(finishedCategories)
            }
        }
    }

    /// The day this screen is showing, said in words: its day view's title. Reads no clock.
    public var title: String {
        dayView.title
    }

    /// Whether this screen offers the way back to the today it was handed: `true` exactly where
    /// the day being shown is not that today. Reads no clock; the today is the one this screen
    /// was last handed, at `init` or at `shown(asOf:)`.
    public var offersGoingBackToToday: Bool {
        shownDay != today
    }

    /// What a day screen says about the reach of its day picker: the day the picker opens on,
    /// and the earliest day it reaches. `openspec/changes/add-day-picker/design.md` § *The seam*.
    public struct Reach: Hashable, Sendable {
        public let opensOn: CalendarDate
        public let earliest: CalendarDate
    }

    /// The reach of this screen's day picker: it opens on the day being shown, and reaches back
    /// to the calendar's first date, 1 January 1583, whatever the roster, the record and the
    /// one-offs hold. `openspec/specs/day-screen/spec.md` § *A day screen's day picker opens on
    /// the day it is showing and reaches back to the first supported date*.
    public var dayPickerReach: Reach {
        Reach(opensOn: shownDay, earliest: Self.firstSupportedDate)
    }

    /// One day of this screen's week strip: its letter, its date where the calendar supports one,
    /// and the three marks the shell draws from — never a fourth. `design.md` § *The seam* and
    /// § *Seven values, each saying everything the shell draws*.
    public struct WeekStripDay: Hashable, Sendable {
        /// This day's own letter, "M" through "S" — this capability's own English, Monday first,
        /// and the same letter at the same position whether or not this day holds a date.
        public let letter: String
        /// This day's calendar date, or `nil` where the week strip's Monday-to-Sunday span runs
        /// past either end of the calendar this app supports.
        public let date: CalendarDate?
        /// Whether this is the day the screen is showing.
        public let isShown: Bool
        /// Whether this is the today the screen was last handed.
        public let isToday: Bool
        /// Whether a tap on this day is offered: it holds a date and it is not the day being
        /// shown.
        public let isOffered: Bool
        /// Whether some days away its roster holds includes this day, whatever is recorded on it.
        public let isAway: Bool
        /// Whether this is the earliest day anything on the roster is kept from, as the roster
        /// itself answers it: stopped commitments count, deleted ones do not, and a roster that
        /// holds nothing or cannot be read marks no day.
        public let isEarliestKeptFrom: Bool
    }

    /// The English letter this capability says for the day `mondayOffset` days after a Monday,
    /// "M" through "S" — fixed regardless of the device's language, region or calendar, and the
    /// same at every position of every week: `openspec/specs/day-screen/spec.md` § *A day screen
    /// says the seven days of the week its day lies in as its week strip*.
    private static let weekStripLetters = ["M", "T", "W", "T", "F", "S", "S"]

    /// How many days `weekday` falls after the Monday of its own week, Monday itself being `0`.
    /// Shared by `weekStrip` to place `shownDay` at its own position among the strip's seven,
    /// without walking a day at a time the way `WeekQuota.monday(of:)` does — which stops rather
    /// than stepping below the calendar's own earliest supported date, `design.md` § *Context*.
    private static func mondayOffset(of weekday: Weekday) -> Int {
        switch weekday {
        case .monday: return 0
        case .tuesday: return 1
        case .wednesday: return 2
        case .thursday: return 3
        case .friday: return 4
        case .saturday: return 5
        case .sunday: return 6
        }
    }

    /// This screen's week strip: the seven days of the week `shownDay` lies in, Monday first,
    /// each carrying its own marks and its own offer. Computed fresh at every read, from
    /// `shownDay`, `today` and the roster alone, and never stored — `design.md` § *Seven
    /// values, each saying everything the shell draws*: it follows every move, every
    /// `shown(asOf:)` and every roster read without a line of its own in any of them, and reads
    /// neither the record nor the roster's rows. A day past either end of the calendar keeps its
    /// letter, holds no date, is marked neither shown nor today, and is not offered — `design.md`
    /// § *Past either end of the calendar: the letter, and no date*.
    public var weekStrip: [WeekStripDay] {
        weekStrip(asIfShown: shownDay, markShown: true)
    }

    /// The week strip of the week `day` lies in, read as though `day` were the day being shown —
    /// shared by `weekStrip` (`day == shownDay`, `markShown: true`) and by `previousWeekStrip` and
    /// `nextWeekStrip` (`markShown: false`), each of which hands this the day its own page would
    /// land the screen on. `design.md` § *One landing rule, read by the page and by the strip
    /// beside it*. `markShown` is `false` for a neighbour strip because it marks no day as shown
    /// at all — `openspec/specs/day-screen/spec.md` § *A day screen says the week strip a page
    /// either way would give, of the week that page would land in*: two capsules filled at once,
    /// the shown day's own and the day a page would land on, read as two days chosen (`grill.md`
    /// 15). The landing day still comes out offered: every day holding a date is offered but the
    /// one shown.
    private func weekStrip(asIfShown day: CalendarDate, markShown: Bool) -> [WeekStripDay] {
        let offset = Self.mondayOffset(of: day.weekday)
        let earliestKeptFrom = roster.earliestKeptFrom
        return (0..<7).map { position in
            let date = day.adding(days: position - offset)
            let isShown = markShown && date == day
            let isToday = date == today
            let isOffered = date != nil && !isShown
            return WeekStripDay(
                letter: Self.weekStripLetters[position], date: date, isShown: isShown,
                isToday: isToday, isOffered: isOffered,
                isAway: date.map { day in
                    roster.daysAway.contains { daysAway in
                        daysAway.firstDay.days(until: day) >= 0 && day.days(until: daysAway.lastDay) >= 0
                    }
                } ?? false,
                isEarliestKeptFrom: date != nil && date == earliestKeptFrom)
        }
    }

    /// The week strip this screen would say once paged to the week before, or `nil` where that
    /// page would leave the screen exactly as it was. Computed fresh at every read from
    /// `weekPageLanding(_:)`, the same landing rule `showPreviousWeek()` applies — so the page and
    /// this can never disagree — and reads neither the record nor the roster's rows.
    /// `openspec/specs/day-screen/spec.md` § *A day screen says the week strip a page either way
    /// would give, of the week that page would land in*.
    public var previousWeekStrip: [WeekStripDay]? {
        weekPageLanding(.before).map { weekStrip(asIfShown: $0, markShown: false) }
    }

    /// The week strip this screen would say once paged to the week after, or `nil` where that
    /// page would leave the screen exactly as it was. The same as `previousWeekStrip`, the other
    /// direction.
    public var nextWeekStrip: [WeekStripDay]? {
        weekPageLanding(.after).map { weekStrip(asIfShown: $0, markShown: false) }
    }

    /// Anything but `.kept` means the day is drawn from no record at all and no tick is taken.
    public private(set) var recordState: RecordState

    /// Anything but `.kept` means this screen draws no rows and takes nothing on.
    public private(set) var rosterState: RosterState

    /// Anything but `.kept` means this screen holds no One-offs group on any day.
    public private(set) var oneOffState: OneOffState

    /// The happenings this screen lists, in the order they were made: those not stopped.
    public private(set) var happenings: [Happening] = []

    /// Whether this screen is keeping its happenings: anything but `.kept` lists none and offers
    /// no noting. Apart from `rosterState`, and read by `saysACopyCanBeRestored` only for `.notKept`.
    public private(set) var happeningState: RosterState = .kept

    /// Whether this screen offers noting an occurrence of a happening on the day it shows.
    public var offersNotingAHappening: Bool {
        !happenings.isEmpty && shownDay.days(until: today) >= 0
    }

    /// The time an occurrence noted now starts at: the hour and minute of `now` where the day
    /// shown is its date, none on any other day. Reads no place and changes nothing.
    public func startingTime(asOf now: Moment) -> TimeOfDay? {
        shownDay == now.day ? TimeOfDay(hour: now.hour, minute: now.minute) : nil
    }

    /// Why an occurrence was not noted.
    public enum OccurrenceRefusal: Equatable, Sendable {
        /// The day, or the time on today, has not come.
        case notYetCome
        /// It could not be kept: the happening place cannot be written, is not being kept, or the
        /// happening is not one this screen lists.
        case notKept
    }

    /// Notes an occurrence of `happening` on the day shown.
    @discardableResult
    public func note(
        _ happening: Happening, at time: TimeOfDay?, saying note: String, asOf now: Moment
    ) -> OccurrenceRefusal? {
        guard let happeningStore, happenings.contains(happening) else {
            return .notKept
        }
        let comesLater =
            shownDay.days(until: today) < 0 || shownDay.days(until: now.day) < 0
            || (shownDay == now.day && time.map { ($0.hour, $0.minute) > (now.hour, now.minute) } == true)
        guard !comesLater else {
            return .notYetCome
        }

        let occurrence = Occurrence(
            of: happening, on: shownDay, at: time, saying: Blank.trimmed(note))
        guard (try? happeningStore.note(occurrence)) == true else {
            return .notKept
        }

        notice = nil
        dayView = dayView.withHappenings(happeningStore.happenings)
        copyPlace?.keptAChange()
        return nil
    }

    /// The occurrences, on the day shown, of the happening `row` names, in the row's order.
    public func occurrences(of row: DayView.HappeningRow) -> [Occurrence] {
        guard let happening = heldHappenings.all.first(where: { $0.name == row.name }) else {
            return []
        }
        return heldHappenings.occurrences(of: happening, on: shownDay)
    }

    /// Changes `occurrence` to `time` and `note`.
    @discardableResult
    public func change(
        _ occurrence: Occurrence, to time: TimeOfDay?, saying note: String, asOf now: Moment
    ) -> OccurrenceRefusal? {
        guard let happeningStore, happeningStore.happenings.occurrences.contains(occurrence) else {
            return .notKept
        }
        let changed = Occurrence(
            ofIdentity: occurrence.happening, on: occurrence.day, at: time,
            saying: Blank.trimmed(note))
        guard changed != occurrence else {
            return nil
        }
        let comesLater =
            occurrence.day.days(until: today) < 0 || occurrence.day.days(until: now.day) < 0
            || (occurrence.day == now.day
                && time.map { ($0.hour, $0.minute) > (now.hour, now.minute) } == true)
        guard !comesLater else {
            return .notYetCome
        }
        guard (try? happeningStore.change(occurrence, to: time, saying: changed.note)) == true
        else {
            return .notKept
        }

        notice = nil
        dayView = dayView.withHappenings(happeningStore.happenings)
        copyPlace?.keptAChange()
        return nil
    }

    /// Takes `occurrence` back.
    @discardableResult
    public func takeBack(_ occurrence: Occurrence) -> OccurrenceRefusal? {
        guard let happeningStore, (try? happeningStore.takeBack(occurrence)) == true else {
            return .notKept
        }

        notice = nil
        dayView = dayView.withHappenings(happeningStore.happenings)
        copyPlace?.keptAChange()
        return nil
    }

    /// What this screen says about birthdays: `.off` draws no Birthdays group on any day and
    /// asks the calendar nothing; anything else draws one wherever a birthday falls, unticked
    /// throughout but for `.on`. `design.md` § *One state, the calendar first*.
    public private(set) var birthdayState: BirthdayState

    /// Whether this screen says a copy can be restored, and where (Settings): exactly while it could not
    /// read its record, could not read its one-offs, is not keeping its roster for a reason
    /// that is not a later version of DayByDay, its birthday ticks could not be read, or its
    /// happenings could not be read — `.notKept` already bundles a roster that could not be read
    /// with one that could not be written. `false` where every store it is not keeping was written
    /// by a later version, where birthdays are off or the calendar cannot be read, and where it is
    /// keeping all three and its birthday ticks and happenings read fine. Reads no clock and no place; changes nothing.
    /// `openspec/specs/restore/spec.md` § *A day screen that is not keeping a store says a copy
    /// can be restored and where*.
    public var saysACopyCanBeRestored: Bool {
        recordState == .unreadable || oneOffState == .unreadable || rosterState == .notKept
            || birthdayState == .ticksUnreadable || happeningState == .notKept
    }

    /// What a person is told on a row, and nothing else: which row, and the cause where there is
    /// one a person can act on. `cause` is `nil` for a refusal by the place, which names nothing,
    /// and for a refused tick, which carries no cause at all. Exactly one of `row`, `oneOffRow`
    /// and `birthdayRow` is set. `design.md` § *One notice carrying a row of either kind*.
    public struct Notice: Hashable, Sendable {
        public let row: DayView.Row?
        public let oneOffRow: DayView.OneOffRow?
        public let birthdayRow: DayView.BirthdayRow?
        public let cause: String?

        init(row: DayView.Row, cause: String? = nil) {
            self.row = row
            self.oneOffRow = nil
            self.birthdayRow = nil
            self.cause = cause
        }

        init(oneOffRow: DayView.OneOffRow) {
            self.row = nil
            self.oneOffRow = oneOffRow
            self.birthdayRow = nil
            self.cause = nil
        }

        init(birthdayRow: DayView.BirthdayRow) {
            self.row = nil
            self.oneOffRow = nil
            self.birthdayRow = birthdayRow
            self.cause = nil
        }
    }

    /// The notice a person is owed, or `nil` when there is nothing to tell. Set when a change is
    /// refused, whether by the place, which throws, or by the value — a number outside its
    /// commitment's range, or text that is not a number — which does not; cleared by
    /// `shown(asOf:)`, by a change that reaches the record's place, and by the day being shown
    /// changing.
    public private(set) var notice: Notice?

    /// What is told under the one-off entry, or under a one-off row's name field — never the
    /// screen's one `notice`, which a one-off add or rename never sets. `design.md` § *A refusal
    /// under a name field is its own value, and there is one at a time*.
    public struct NameRefusal: Hashable, Sendable {
        public let row: DayView.OneOffRow?
        public let text: String
        public let cause: String?
    }

    /// The refusal told under the one-off entry (`row == nil`) or under a row's name field, or
    /// `nil` when there is nothing to tell. `design.md` § *The seam*.
    public private(set) var nameRefusal: NameRefusal?

    /// Adds a one-off named `text`, blank space at both ends disregarded, dated the day this
    /// screen is showing — already done on that day where it is earlier than the today this
    /// screen was last handed, not done on that today or a later day. Does nothing when this
    /// screen is not keeping one-offs, or when `text` says nothing. Refused without an error,
    /// telling "Already on this day" under the one-off entry and keeping nothing, where a one-off
    /// with that name is already held on the day being shown. Throws when the add could not be
    /// kept at the one-off place, telling the failure under the one-off entry naming no cause.
    /// `design.md` § *A refusal under a name field is its own value, and there is one at a time*.
    public func addOneOff(named text: String) throws {
        guard let oneOffStore else {
            return
        }
        guard !Blank.saysNothing(text) else {
            return
        }
        guard let oneOff = OneOff(name: Blank.trimmed(text), date: shownDay) else {
            return
        }

        do {
            let kept: Bool
            if shownDay.days(until: today) > 0 {
                kept = try oneOffStore.add(oneOff, doneOn: shownDay)
            } else {
                kept = try oneOffStore.add(oneOff)
            }
            guard kept else {
                nameRefusal = NameRefusal(row: nil, text: text, cause: "Already on this day")
                return
            }
        } catch {
            nameRefusal = NameRefusal(row: nil, text: text, cause: nil)
            throw error
        }

        oneOffChangeKept(endingRefusalFor: nil)
    }

    /// Renames the one-off `row` holds to `text`, blank space at both ends disregarded, keeping
    /// its date, whether it is done and the day it was done. Does nothing when `row` is not one
    /// this screen's day view holds, or when this screen is not keeping one-offs. A rename
    /// committed saying nothing removes the one-off outright; one whose text, so disregarded, is
    /// `row`'s own name changes nothing and writes nothing. Refused without an error, telling
    /// "Already on this day" under `row`'s name field and keeping nothing, where a one-off with
    /// that name is already held on `row`'s date. Throws when the change could not be kept at the
    /// one-off place, telling the failure under `row`'s name field naming no cause. `design.md`
    /// § *A rename is one act in `one-off`, and keeps the one-off's place*.
    public func rename(_ row: DayView.OneOffRow, to text: String) throws {
        guard dayView.oneOffGroup?.rows.contains(row) ?? false else {
            return
        }
        guard let oneOffStore else {
            return
        }

        if Blank.saysNothing(text) {
            do {
                guard try oneOffStore.remove(row.oneOff) else {
                    return
                }
            } catch {
                nameRefusal = NameRefusal(row: row, text: text, cause: nil)
                throw error
            }

            oneOffChangeKept(endingRefusalFor: row)
            return
        }

        let trimmed = Blank.trimmed(text)
        guard trimmed != row.name else {
            // Changes, writes and tells nothing (shipped requirement): nothing reaches the
            // one-off place, so neither `notice` nor `nameRefusal` ends here — only a change
            // that is actually kept, or refused, ends what a name field is telling.
            return
        }

        do {
            guard try oneOffStore.rename(row.oneOff, to: trimmed) else {
                nameRefusal = NameRefusal(row: row, text: text, cause: "Already on this day")
                return
            }
        } catch {
            nameRefusal = NameRefusal(row: row, text: text, cause: nil)
            throw error
        }

        oneOffChangeKept(endingRefusalFor: row)
    }

    /// Removes the one-off `row` holds outright. Does nothing when `row` is not one this screen's
    /// day view holds, or when this screen is not keeping one-offs. Throws when the removal could
    /// not be kept at the one-off place, telling the failure on `row` — the same rule a refused
    /// tick tells by. `design.md` § *The words, and where a removal is told*.
    public func remove(_ row: DayView.OneOffRow) throws {
        guard dayView.oneOffGroup?.rows.contains(row) ?? false else {
            return
        }
        guard let oneOffStore else {
            return
        }

        do {
            guard try oneOffStore.remove(row.oneOff) else {
                return
            }
        } catch {
            notice = Notice(oneOffRow: row)
            throw error
        }
        notice = nil

        dayView = dayViewOfShownDay()
        endNameRefusalIfItsRowIsGone()
        copyPlace?.keptAChange()
    }

    /// The person has started editing a one-off name field — the entry or a row's. Ends whatever
    /// `nameRefusal` was telling — `openspec/specs/day-screen/spec.md` requirement *What a day
    /// screen tells under a one-off name field lasts until its text is edited, the day it is
    /// showing changes, or the app is shown again*.
    public func oneOffNameEdited() {
        nameRefusal = nil
    }

    /// Clears `nameRefusal` when it currently stands under `row`'s own field — the entry when
    /// `row` is `nil` — and leaves it as it is otherwise, since a change kept on a row or from
    /// another field must not end what a different field is telling. `design.md` § *A refusal
    /// under a name field is its own value, and there is one at a time*.
    private func endNameRefusal(forRow row: DayView.OneOffRow?) {
        if nameRefusal?.row == row {
            nameRefusal = nil
        }
    }

    /// Clears `nameRefusal` when the row it names is no longer one `dayView`'s One-offs group
    /// holds — a tick re-keys a row by value, so a refusal told under a row that was just ticked
    /// must end with it. Does nothing when `nameRefusal` is telling under the one-off entry, which
    /// names no row.
    private func endNameRefusalIfItsRowIsGone() {
        guard let row = nameRefusal?.row else {
            return
        }
        if dayView.oneOffGroup?.rows.contains(row) != true {
            nameRefusal = nil
        }
    }

    /// The four steps a kept one-off add, remove-by-blank-rename or rename all end with alike:
    /// nothing is owed any more, whatever `row`'s own field was telling (the entry when `nil`) is
    /// over, `dayView` reads the place fresh, and a refusal left standing under a row the change
    /// just removed does not outlive it.
    private func oneOffChangeKept(endingRefusalFor row: DayView.OneOffRow?) {
        notice = nil
        endNameRefusal(forRow: row)
        dayView = dayViewOfShownDay()
        endNameRefusalIfItsRowIsGone()
        copyPlace?.keptAChange()
    }

    /// The mark for `row`, or `nil`, answered for a row of the today this screen was last handed:
    /// "Waiting" where it waits, and "Needed today" where it is on a weekly quota, not kept, and
    /// its week owes exactly as many days as are left in it. No row has cause for both, a weekly
    /// quota having no day waiting. Changes nothing the screen holds.
    public func mark(on row: DayView.Row) -> String? {
        if row.date == today, row.isWaiting {
            return "Waiting"
        }
        return row.hasNoSlack(on: today) ? "Needed today" : nil
    }

    /// What this screen says in `row`'s rhythm's place: the row's own words where its rhythm
    /// switch is on or the words are news, and `nil` otherwise — a screen handed no switch
    /// included. The switch is read here, at the ask, and never when a day view is formed.
    public func wordsInRhythmsPlace(of row: DayView.Row) -> String? {
        rhythmSwitch?.isOn == true || row.saysNews ? row.rhythmInWords : nil
    }

    /// Makes the tick `row` offers, or takes it back where `row` says its commitment is kept, and
    /// keeps the change before `dayView` says so. Does nothing when `row` is not one this screen's
    /// day view holds, or when this screen is not keeping a record. Throws when the change could
    /// not be kept, leaving `dayView` as it was.
    public func tick(_ row: DayView.Row) throws {
        guard dayView.rows.contains(row) else {
            return
        }
        guard let recordStore else {
            return
        }
        guard let tick = row.tick(asOf: today) else {
            return
        }

        if row.isKept {
            try takeBack(on: row, in: recordStore) { try recordStore.remove(tick) }
        } else {
            guard try keep(on: row, in: recordStore, { try recordStore.add(tick) }) else {
                return
            }
        }
        notice = nil

        dayView = dayViewOfShownDay()
        copyPlace?.keptAChange()
    }

    /// Keeps at the record's place what `write` adds on `row`'s day, telling a refusal on the
    /// row. On a waiting row the due day is moved to that day at the roster place first, a record
    /// on a day that is not due being refused, and the roster is put back where the record is
    /// refused: both or neither, ADR-1070. Answers `false`, having written nothing, where the
    /// roster place no longer holds a day waiting.
    private func keep(
        on row: DayView.Row, in recordStore: RecordStore, _ write: () throws -> Void
    ) throws -> Bool {
        // A keeping is judged on the record the place holds, not on the one read earlier.
        _ = try? recordStore.caughtUp()
        do {
            guard row.isWaiting else {
                try write()
                return true
            }
            let store = try RosterStore(at: rosterPlace)
            let before = store.roster
            guard
                try store.keepWaitingDay(
                    of: row.commitment, on: row.date, recordedIn: recordStore.history)
            else {
                return false
            }
            do {
                try write()
            } catch {
                // Should this fail too, the next reading of the places takes the shift back.
                _ = try? store.replace(with: before)
                throw error
            }
            roster = store.roster
            return true
        } catch {
            notice = Notice(row: row)
            throw error
        }
    }

    /// Takes back at the record's place what `remove` removes from `row`'s day, telling a refusal
    /// on the row. Where that was the day's last record and a keeping put a due day there, the
    /// shift is taken back at the roster place after it, and the record is put back where the
    /// roster place cannot take that: both or neither, ADR-1070.
    private func takeBack(
        on row: DayView.Row, in recordStore: RecordStore, _ remove: () throws -> Void
    ) throws {
        // What is put back below is the record as the place holds it now: one read earlier would
        // bring back what has been deleted since.
        _ = try? recordStore.caughtUp()
        let before = recordStore.history
        do {
            try remove()

            guard before.holdsRecord(of: row.commitment, on: row.date) else {
                return
            }
            // Asked of the roster held first, so that the roster place is opened only where there
            // is a keeping to take back.
            var asked = roster
            guard
                asked.takeBackKeeping(
                    of: row.commitment, on: row.date, recordedIn: recordStore.history)
            else {
                return
            }
            do {
                let store = try RosterStore(at: rosterPlace)
                _ = try store.takeBackKeeping(
                    of: row.commitment, on: row.date, recordedIn: recordStore.history)
                roster = store.roster
            } catch {
                // Should this fail too, what is left is what a stop between the two writes leaves,
                // and the next reading of the places takes the shift back.
                _ = try? recordStore.replace(with: before)
                throw error
            }
        } catch {
            notice = Notice(row: row)
            throw error
        }
    }

    /// Makes the tick `row` offers, or takes it back where `row` says its one-off is done, and
    /// keeps the change at the one-off place before `dayView` says so. Does nothing when `row` is
    /// not one this screen's day view holds, or when `row` offers no tick as of today. Throws
    /// when the change could not be kept, leaving `dayView` as it was. `design.md` § *The seam*.
    public func tick(_ row: DayView.OneOffRow) throws {
        guard dayView.oneOffGroup?.rows.contains(row) ?? false else {
            return
        }
        guard let oneOffStore else {
            return
        }
        guard row.offersTick(asOf: today) else {
            return
        }

        do {
            if row.isDone {
                try oneOffStore.takeBack(row.oneOff)
            } else {
                try oneOffStore.tick(row.oneOff, on: today)
            }
        } catch {
            notice = Notice(oneOffRow: row)
            throw error
        }
        notice = nil

        dayView = dayViewOfShownDay()
        endNameRefusalIfItsRowIsGone()
        copyPlace?.keptAChange()
    }

    /// Makes the tick `row` offers, or takes it back where `row` says its birthday is ticked,
    /// and keeps the change at the birthday place before `dayView` says so. Does nothing when
    /// `row` is not one this screen's day view holds, when the birthday ticks could not be
    /// read, or when `row` offers no tick as of today. Throws when the change could not be
    /// kept, leaving `dayView` as it was. Writes a copy at the copy place after the change is
    /// kept, exactly as every other kept change does — `openspec/specs/restore/spec.md` § *A
    /// birthday tick kept on a day screen writes a copy at the copy place*: carried from #328's
    /// own Non-Goal to this Story.
    public func tick(_ row: DayView.BirthdayRow) throws {
        guard dayView.birthdayGroup?.rows.contains(row) ?? false else {
            return
        }
        guard let birthdayStore else {
            return
        }
        guard row.offersTick(asOf: today) else {
            return
        }

        do {
            if row.isTicked {
                try birthdayStore.takeBack(row.birthday)
            } else {
                try birthdayStore.tick(row.birthday)
            }
        } catch {
            notice = Notice(birthdayRow: row)
            throw error
        }
        notice = nil

        dayView = dayViewOfShownDay()
        copyPlace?.keptAChange()
    }

    /// Enters what `text` holds on `row`, or takes that day's number back where it holds
    /// nothing, and keeps the change before `dayView` says so. Does nothing when `row` is not one
    /// this screen's day view holds, when this screen is not keeping a record, when `row` offers
    /// no number entry as of `today`, or when the number entry `row` offers is chosen rather than
    /// typed — a short range is chosen through `choose(_:on:)` and never typed, `design.md`
    /// § *A choice is a member of its own, and a typed commit on a chosen row is inert*. Throws
    /// when the change could not be kept at the record's place, leaving `dayView` as it was; a
    /// value the commitment refuses or a value that is not a number keeps nothing and does not
    /// throw.
    public func enter(_ text: String, on row: DayView.Row) throws {
        guard dayView.rows.contains(row) else {
            return
        }
        guard let recordStore else {
            return
        }

        if let entry = row.numberEntry(asOf: today) {
            guard entry.values == nil else {
                return
            }

            switch TypedNumber.read(text) {
            case .takeBack:
                try takeBack(on: row, in: recordStore) { try recordStore.removeNumber(on: row.recordedDay) }
            case .number(let decimal):
                guard let number = row.numberRecord(decimal, asOf: today) else {
                    notice = Notice(row: row, cause: entry.refusalCause)
                    return
                }

                guard try keep(on: row, in: recordStore, { try recordStore.add(number) }) else {
                    return
                }
            case .notANumber:
                notice = Notice(row: row, cause: "Not a number")
                return
            }
        } else if row.noteEntry(asOf: today) != nil {
            if Blank.saysNothing(text) {
                try takeBack(on: row, in: recordStore) { try recordStore.removeNote(on: row.recordedDay) }
            } else {
                guard let note = row.noteRecord(Blank.trimmed(text), asOf: today) else {
                    return
                }

                guard try keep(on: row, in: recordStore, { try recordStore.add(note) }) else {
                    return
                }
            }
        } else if row.totalEntry(asOf: today) != nil {
            guard !Blank.saysNothing(text) else {
                return
            }

            switch TypedNumber.read(text) {
            case .takeBack:
                return
            case .notANumber:
                notice = Notice(row: row, cause: "Not a number")
                return
            case .number(let decimal):
                guard let record = row.totalRecord(decimal, asOf: today) else {
                    return
                }

                switch record {
                case .addition(let addition):
                    guard try keep(on: row, in: recordStore, { try recordStore.add(addition) }) else {
                        return
                    }
                case .notAboveZero:
                    notice = Notice(row: row, cause: "Must be more than 0")
                    return
                case .tooLargeToAdd:
                    notice = Notice(row: row, cause: "Too large to add")
                    return
                }
            }
        } else {
            return
        }
        notice = nil

        dayView = dayViewOfShownDay()
        copyPlace?.keptAChange()
    }

    /// Chooses `value` in `row`'s chosen entry, replacing any number the day holds, or takes the
    /// day's number back where `value` is `nil` — the clear. Keeps the change before `dayView`
    /// says so. Does nothing when `row` is not one this screen's day view holds, when this screen
    /// is not keeping a record, when `row` offers no chosen entry as of `today`, when `value` is
    /// not among that entry's values, when `value` is the number the day already holds, or when
    /// `value` is `nil` and the day holds no number — none of these is refused. Throws when the
    /// change could not be kept at the record's place, leaving `dayView` as it was and telling on
    /// `row` naming no cause. `design.md` § *A choice is a member of its own, and a typed commit
    /// on a chosen row is inert*.
    public func choose(_ value: Decimal?, on row: DayView.Row) throws {
        guard dayView.rows.contains(row) else {
            return
        }
        guard let recordStore else {
            return
        }
        guard let entry = row.numberEntry(asOf: today), let values = entry.values else {
            return
        }

        if let value {
            guard values.contains(value), value != entry.number else {
                return
            }
            guard let number = row.numberRecord(value, asOf: today) else {
                return
            }

            guard try keep(on: row, in: recordStore, { try recordStore.add(number) }) else {
                return
            }
        } else {
            guard entry.number != nil else {
                return
            }

            try takeBack(on: row, in: recordStore) { try recordStore.removeNumber(on: row.recordedDay) }
        }
        notice = nil

        dayView = dayViewOfShownDay()
        copyPlace?.keptAChange()
    }

    /// Adds `usualAmount`, one of the usual amounts `row`'s total entry says, as an addition of
    /// its amount on `row`'s day, and keeps the change before `dayView` says so; the day keeps the
    /// amount and never the name. Asks for no confirmation and adds once each time it is asked.
    /// Does nothing when `row` is not one this screen's day view holds, when this screen is not
    /// keeping a record, when `row` offers no total entry as of `today`, or when `usualAmount` is
    /// not one that entry says. Throws when the change could not be kept at the record's place,
    /// leaving `dayView` as it was and telling on `row` naming no cause; an amount that would
    /// take the day's sum past what can be kept exactly keeps nothing and is told on `row` as
    /// too large to add.
    public func add(_ usualAmount: DayView.UsualAmount, on row: DayView.Row) throws {
        guard dayView.rows.contains(row) else {
            return
        }
        guard let recordStore else {
            return
        }
        guard let entry = row.totalEntry(asOf: today), entry.usualAmounts.contains(usualAmount),
            let amount = Decimal(string: usualAmount.amount, locale: nil),
            let record = row.totalRecord(amount, asOf: today)
        else {
            return
        }

        switch record {
        case .addition(let addition):
            guard try keep(on: row, in: recordStore, { try recordStore.add(addition) }) else {
                return
            }
        case .notAboveZero:
            return
        case .tooLargeToAdd:
            notice = Notice(row: row, cause: "Too large to add")
            return
        }
        notice = nil

        dayView = dayViewOfShownDay()
        copyPlace?.keptAChange()
    }

    /// Takes back the last addition `row`'s day holds, and keeps the change before `dayView`
    /// says so. Does nothing when `row` is not one this screen's day view holds, when this screen
    /// is not keeping a record, or when `row` offers no take-back as of `today`. Throws when the
    /// change could not be kept at the record's place, leaving `dayView` as it was.
    public func takeBackLast(on row: DayView.Row) throws {
        guard dayView.rows.contains(row) else {
            return
        }
        guard let recordStore else {
            return
        }
        guard row.offersTakeBackLast(asOf: today) else {
            return
        }

        try takeBack(on: row, in: recordStore) { try recordStore.removeLastAddition(on: row.recordedDay) }
        notice = nil

        dayView = dayViewOfShownDay()
        copyPlace?.keptAChange()
    }

    /// A day a row's due day may be shifted to, and the words it is offered in.
    public struct ShiftDay: Hashable, Sendable {
        public let date: CalendarDate
        public let words: String
    }

    /// The due day `row`'s menu answers and acts for, and the commitment it is asked of: on a
    /// waiting row the day it waits since, with the commitment as the roster reads it on that day,
    /// days away laid over it, the row's own carrying the shift keeping it would make; the row's
    /// own of both otherwise.
    private func dueDay(of row: DayView.Row) -> (commitment: Commitment, date: CalendarDate) {
        guard let waitsSince = row.waitsSince,
            let newest = roster.entries.first(where: {
                $0.commitment.identity == row.commitment.identity
            }),
            let held = roster.read(newest, on: waitsSince, recordedIn: recordStore?.history)
        else {
            return (row.commitment, row.date)
        }
        return (held, waitsSince)
    }

    /// The days `row`'s due day may be shifted to, in date order, each said with its date: the days
    /// its roster would shift it onto. A waiting row's are those of the day it waits since, on every
    /// N days and on a day of the month alike. Where a shift had brought the due day there, they are
    /// judged from the day it first came from: a day of the month's are looked for around that one,
    /// every N days' within two intervals of the day it waits since. `design.md` § *The seam*.
    public func shiftDays(for row: DayView.Row) -> [ShiftDay] {
        guard dayView.rows.contains(row), !row.holdsARecord, recordStore != nil,
            rosterState == .kept
        else {
            return []
        }

        let (commitment, day) = dueDay(of: row)
        let candidates: [CalendarDate]
        switch commitment.schedule {
        case .everyNDays(let interval, from: _):
            // Every N days keeps the count running from a shift, so one made under a record of a
            // later day would move what that record stands on.
            guard
                !(recordStore?.history.datesRecorded(for: commitment) ?? []).contains(where: {
                    day.days(until: $0) > 0
                })
            else {
                return []
            }
            // A landing is shifted inside the bounds of the day it came from, so a candidate can
            // lie up to two intervals from the row's own day; the roster judges every one.
            candidates = (-2 * interval.days...2 * interval.days).compactMap {
                day.adding(days: $0)
            }
        case .dayOfMonth:
            candidates = Self.candidates(around: day, of: commitment, reach: 30)
        case .weekdays:
            candidates = Self.candidates(around: day, of: commitment, reach: 6)
        case .weeklyQuota:
            candidates = []
        }
        return candidates.compactMap { other -> ShiftDay? in
            guard other != day else {
                return nil
            }
            var asked = roster
            guard asked.shift(commitment, from: day, to: other) else {
                return nil
            }
            return ShiftDay(date: other, words: DayTitle.shiftedDayInWords(other))
        }
    }

    /// The days a weekday-set or day-of-month due day on `day` can lie on: `reach` days either side
    /// of the day it came from, the widest a free day lies; the roster judges every one. A waiting
    /// row's `day` is the day it waits since, which a shift may have brought it to: its free days
    /// are about the day it left, not about the one it waits since.
    private static func candidates(
        around day: CalendarDate, of commitment: Commitment, reach: Int
    ) -> [CalendarDate] {
        let origin = commitment.shifts.first { $0.value == day }?.key ?? day
        return (-reach...reach).compactMap { origin.adding(days: $0) }
    }

    /// Whether `row`'s day may be declined, or a declined `row` given another reason or taken
    /// back: `row` is one this screen's day view holds, this screen is keeping a record, and
    /// `row` offers declining as of today. Changes nothing. `design.md` § *The seam*.
    public func offersDecline(for row: DayView.Row) -> Bool {
        dayView.rows.contains(row) && recordStore != nil && row.offersDecline(asOf: today)
    }

    /// Declines `row`'s day with the reason `text` holds, blank space at its start and end
    /// disregarded, or with none where `text` is blank, and keeps the change before `dayView`
    /// says so; asked of a declined row, gives the decline that reason in place of the one it
    /// had. Does nothing when `offersDecline(for: row)` is false. Throws when the change could
    /// not be kept at the record's place, leaving `dayView` as it was. `design.md` § *The seam*.
    public func decline(_ row: DayView.Row, reason text: String) throws {
        guard offersDecline(for: row), let recordStore else {
            return
        }
        let (commitment, day) = dueDay(of: row)
        guard
            let decline = Decline(
                for: commitment, on: day,
                reason: Blank.saysNothing(text) ? nil : Blank.trimmed(text))
        else {
            return
        }

        do {
            try recordStore.add(decline)
        } catch {
            notice = Notice(row: row)
            throw error
        }
        notice = nil

        dayView = dayViewOfShownDay()
        copyPlace?.keptAChange()
    }

    /// Takes `row`'s decline back, leaving its day holding nothing, and keeps the change before
    /// `dayView` says so. Does nothing when `offersDecline(for: row)` is false or `row` is not
    /// declined. Throws when the change could not be kept at the record's place, leaving
    /// `dayView` as it was. `design.md` § *The seam*.
    public func takeBackDecline(on row: DayView.Row) throws {
        guard offersDecline(for: row), row.isDeclined, let recordStore else {
            return
        }

        do {
            try recordStore.removeDecline(for: row.commitment, on: row.date)
        } catch {
            notice = Notice(row: row)
            throw error
        }
        notice = nil

        dayView = dayViewOfShownDay()
        copyPlace?.keptAChange()
    }

    /// Shifts `row`'s due day to `date`, a day `shiftDays(for:)` offers. `design.md` § *The seam*.
    public func shift(_ row: DayView.Row, to date: CalendarDate) throws {
        _ = try? recordStore?.caughtUp()
        guard shiftDays(for: row).contains(where: { $0.date == date }) else {
            return
        }

        let shifted: Bool
        let store: RosterStore
        do {
            store = try RosterStore(at: rosterPlace)
            let (commitment, day) = dueDay(of: row)
            shifted = try store.shift(commitment, from: day, to: date)
        } catch {
            notice = Notice(row: row)
            throw error
        }
        guard shifted else {
            return
        }

        roster = store.roster
        dayView = dayViewOfShownDay()
        copyPlace?.keptAChange()
    }

    /// The day view of `day`, drawn from `roster`, `recordStore`'s history and `oneOffStore`'s
    /// one-offs exactly as they stand now — asks none of the three again, and asks the one-offs
    /// which stand as of `today`, never as of `day`. Its Birthdays group is read off
    /// `lastBirthdayReading`, the calendar's own last answer — this never asks the calendar
    /// itself, so `previousDayView` and `nextDayView` reuse the same answer `dayViewOfShownDay()`
    /// last took rather than asking again — `design.md` § *Asked once per forming of the shown
    /// day, for three days*.
    private func dayView(on day: CalendarDate) -> DayView {
        Self.formDayView(
            of: roster.groups(on: day, recordedIn: recordStore?.history), roster: roster,
            oneOffs: oneOffStore, asOf: today, on: day,
            in: recordStore?.history,
            birthdayGroup: birthdayGroup(on: day)
        ).withHappenings(heldHappenings)
    }

    /// Reads the calendar again for the span around `day`, and sets `birthdayState` from that
    /// reading and from the birthday ticks already read — called at every forming of the day
    /// view of the day being shown, so a switch turned on or off, or a calendar that starts or
    /// stops answering, is followed at the next one. `design.md` § *The switch at every
    /// forming, the birthday place at opening and showing* and § *Asked once per forming of the
    /// shown day, for three days*.
    private func refreshBirthdays(for day: CalendarDate) {
        lastBirthdayReading = Self.readCalendar(
            for: day, calendar: calendar, isOn: birthdaySwitch?.isOn ?? false)
        birthdayState = Self.birthdayState(from: lastBirthdayReading, ticksState: birthdayTicksState)
    }

    /// `date`'s own Birthdays group, against this screen's own `lastBirthdayReading`, `calendar`
    /// and `birthdayStore`'s ticks — `Self.birthdayGroup(on:from:calendar:ticks:)` read off this
    /// instance, so every `formDayView` call site below hands it the same four values by naming
    /// this once rather than repeating the expression (G7 review finding 3). Not callable from
    /// `init`, which forms `dayView` before `self` is fully initialized and so calls the static
    /// function directly, off its own local `reading` and `calendar`.
    private func birthdayGroup(on date: CalendarDate) -> DayView.BirthdayGroup? {
        Self.birthdayGroup(
            on: date, from: lastBirthdayReading, calendar: calendar, ticks: birthdayStore?.ticks)
    }

    /// The day view of `shownDay`, drawn from `roster`, `recordStore`'s history and
    /// `oneOffStore`'s one-offs exactly as they stand now — asks none of the three again. Shared
    /// by every caller that re-forms `dayView` after changing what it is drawn from or which day
    /// it is drawn for: the writes `tick` and `enter(_:on:)` keep before re-forming it, and the
    /// moves `showPreviousDay`, `showNextDay` and `showToday` that only step the day already
    /// held. Refreshes the calendar reading for `shownDay` first, every time — every one of
    /// those callers is a forming of the day view of the day being shown, `design.md` § *Asked
    /// once per forming of the shown day, for three days*.
    private func dayViewOfShownDay() -> DayView {
        refreshBirthdays(for: shownDay)
        return dayView(on: shownDay)
    }

    /// The day view of the calendar date one day before `shownDay`, or `nil` where `shownDay` is
    /// 1 January 1583. Formed for that day's own roster answer, never from `dayView`'s groups or
    /// from `roster.groups(on: shownDay)` — `design.md` § *The neighbour is formed for its own
    /// day*. Reads neither the roster nor the record again, and changes nothing about the screen.
    public var previousDayView: DayView? {
        guard let previousDate = shownDay.adding(days: -1) else {
            return nil
        }
        return dayView(on: previousDate)
    }

    /// The day view of the calendar date one day after `shownDay`, or `nil` where `shownDay` is
    /// 31 December 9999. The same as `previousDayView`, one day the other way.
    public var nextDayView: DayView? {
        guard let nextDate = shownDay.adding(days: 1) else {
            return nil
        }
        return dayView(on: nextDate)
    }

    /// Shows the calendar day before the one being shown. Leaves the screen exactly as it is when
    /// it is showing 1 January 1583. Does not move the today, and does not read the roster or the
    /// record again — the commitments to hand over cannot be known until the date is, so the date
    /// is stepped first and the roster already held is asked about it.
    public func showPreviousDay() {
        guard let previousDate = shownDay.adding(days: -1) else {
            return
        }
        notice = nil
        nameRefusal = nil
        shownDay = previousDate
        dayView = dayViewOfShownDay()
    }

    /// Shows the calendar day after the one being shown. Leaves the screen exactly as it is when
    /// it is showing 31 December 9999. Does not move the today, and does not read the roster or
    /// the record again.
    public func showNextDay() {
        guard let nextDate = shownDay.adding(days: 1) else {
            return
        }
        notice = nil
        nameRefusal = nil
        shownDay = nextDate
        dayView = dayViewOfShownDay()
    }

    /// Shows the today this screen was last handed, from whatever day it is showing. Always has
    /// somewhere to go; does not read the roster or the record again.
    public func showToday() {
        if shownDay != today {
            notice = nil
            nameRefusal = nil
        }
        shownDay = today
        dayView = dayViewOfShownDay()
    }

    /// Shows `day`, the day picked on this screen's day picker. A pick is never refused: the
    /// picker reaches the calendar's first date, and a day it holds is a day this screen can
    /// show. Does not move the today, and does not read the roster or the record again.
    public func showDay(_ day: CalendarDate) {
        if shownDay != day {
            notice = nil
            nameRefusal = nil
        }
        shownDay = day
        dayView = dayViewOfShownDay()
    }

    /// Which way a week page goes: `.before` the week `shownDay` lies in, or `.after` it —
    /// `weekPageLanding(_:)`'s own parameter, private to this file per `design.md` § *The seam*.
    private enum WeekPageDirection {
        case before
        case after
    }

    /// The day a page in `direction` would land this screen's `shownDay` on, or `nil` where that
    /// page would leave the screen exactly as it was — `design.md` § *One landing rule, read by
    /// the page and by the strip beside it*: the one function `showPreviousWeek()`,
    /// `showNextWeek()`, `previousWeekStrip` and `nextWeekStrip` all read, so none of the four can
    /// disagree with another. `openspec/specs/day-screen/spec.md` § *A day screen pages to the
    /// week before and the week after, keeping the weekday it is showing*.
    ///
    /// The plain landing is `shownDay` itself, seven days either way — the same weekday, a week
    /// being seven days long. Two things move it off that day, one each way: paging after, past
    /// the calendar's last date, lands on that date instead where the target week holds a date
    /// of its own (`Self.lastSupportedDate`); paging before, past its first date, lands on that
    /// date instead (`Self.firstSupportedDate`) where the target week holds it. Neither reads
    /// `today` — the spec's own words are "SHALL read neither place again nor move the today",
    /// with no exception carved out for the week the today lies in (`grill.md` 13, replacing 7).
    ///
    /// Works entirely in day counts from `shownDay` rather than forming the target week's own
    /// `CalendarDate`s, because a week's Monday, or even its Sunday, can fall outside the
    /// calendar's supported range while a day later in that same week still falls inside it (the
    /// earliest supported date, 1 January 1583, is itself a Saturday);
    /// `CalendarDate.adding(days:)` answers `nil` for exactly that case, so a bound built from a
    /// Monday that may not exist would lose exactly the cases the spec's "or lies outside the
    /// calendar" clause draws. `mondayOffset` and `sundayOffset` are the target
    /// week's own Monday and Sunday, each as a count of days from `shownDay` — negative for a
    /// week before it, positive for one after — and `earliestOffset`'s own count follows the same
    /// reckoning.
    private func weekPageLanding(_ direction: WeekPageDirection) -> CalendarDate? {
        let offset = Self.mondayOffset(of: shownDay.weekday)
        let weekOffset = direction == .before ? -7 : 7
        let mondayOffset = weekOffset - offset
        let sundayOffset = mondayOffset + 6

        switch direction {
        case .after:
            if let landing = shownDay.adding(days: weekOffset) {
                return landing
            }
            // The same weekday lies past the calendar's last date. Where the target week's own
            // Monday does not exist either, it holds no date at all, and there is nowhere to
            // land.
            guard shownDay.adding(days: mondayOffset) != nil else {
                return nil
            }
            return Self.lastSupportedDate

        case .before:
            if let landing = shownDay.adding(days: weekOffset) {
                return landing
            }
            // The same weekday lies before the calendar's first date. Land on that date instead
            // where the target week holds it; otherwise this week has nowhere to land.
            let earliestOffset = shownDay.days(until: Self.firstSupportedDate)
            guard earliestOffset >= mondayOffset, earliestOffset <= sundayOffset else {
                return nil
            }
            return Self.firstSupportedDate
        }
    }

    /// The calendar's own first supported date, 1 January 1583: the earliest day the day picker
    /// reaches, whatever the roster holds.
    private static let firstSupportedDate = CalendarDate(year: 1583, month: 1, day: 1)!

    /// The calendar's own last supported date, 31 December 9999 (`CalendarDate.init?(year:month:
    /// day:)`'s own documented bound) — restated here as the day a page after lands on where the
    /// same weekday falls past it and the target week still holds a date of its own.
    private static let lastSupportedDate = CalendarDate(year: 9999, month: 12, day: 31)!

    /// Pages to the week before the one the day being shown lies in — to that week's day of the
    /// same weekday, or, where `weekPageLanding(_:)` lands there instead, the calendar's first date
    /// — leaving the screen exactly as it was where that week holds neither.
    /// Applies the landing `weekPageLanding(.before)` answers exactly as `showPreviousDay()`
    /// applies its own step: clears what is told, moves the day, forms the day view of the day
    /// landed on. Reads neither the roster nor the record again, and does not move the today.
    /// `openspec/specs/day-screen/spec.md` § *A day screen pages to the week before and the week
    /// after, keeping the weekday it is showing*.
    public func showPreviousWeek() {
        guard let landing = weekPageLanding(.before) else {
            return
        }
        notice = nil
        nameRefusal = nil
        shownDay = landing
        dayView = dayViewOfShownDay()
    }

    /// Pages to the week after the one the day being shown lies in — to that week's day of the
    /// same weekday, or, where that day falls past the calendar's last date, to that last date
    /// itself — leaving the screen exactly as it was where the calendar holds no date at all in
    /// that week. The same as `showPreviousWeek()`, the other direction.
    public func showNextWeek() {
        guard let landing = weekPageLanding(.after) else {
            return
        }
        notice = nil
        nameRefusal = nil
        shownDay = landing
        dayView = dayViewOfShownDay()
    }

    /// What stands open in front of the app, for a person to fill in or answer, when the app is
    /// shown: only the shell can see it.
    public enum Open: Hashable, Sendable {
        case nothing, overTheDay, overAnotherPage
    }

    /// The app has been shown on `today`, with `open` standing in front of it: the day view and
    /// the record are read again. With something open over the day, this screen goes on showing
    /// the day it shows, since what is entered there is kept on it. In every other case it
    /// follows onto the new today where that is later than the one it held, whatever day it was
    /// showing, or where it was showing that today, and otherwise stays. Answers whether the app
    /// is to stand on the day screen: exactly on a later day with nothing open. ADR-1026.
    ///
    /// Shows the birthday switch first, so access withdrawn in Settings is followed before the
    /// calendar is asked anything — `design.md` § *The switch at every forming, the birthday
    /// place at opening and showing*. The birthday place is opened again here, exactly as the
    /// record, the roster and the one-offs are.
    @discardableResult
    public func shown(asOf today: CalendarDate, with open: Open = .nothing) -> Bool {
        birthdaySwitch?.shown()

        notice = nil
        nameRefusal = nil

        let later = self.today.days(until: today) > 0
        let onAnotherDay = self.today != today
        if open != .overTheDay, later || shownDay == self.today {
            shownDay = today
        }
        self.today = today

        let read = Self.readRecordAndRoster(
            recordAt: recordPlace, rosterAt: rosterPlace, oneOffAt: oneOffPlace,
            birthdayTicksAt: birthdayPlace,
            happeningsAt: happeningPlace, takingOnIfEmpty: commitments)
        self.recordStore = read.recordStore
        self.recordState = read.recordState
        self.rosterState = read.rosterState
        self.roster = read.roster
        self.oneOffStore = read.oneOffStore
        self.oneOffState = read.oneOffState

        let openedBirthdays = Self.openBirthdays(at: birthdayPlace)
        self.birthdayStore = openedBirthdays.store
        self.birthdayTicksState = openedBirthdays.state
        readHappenings()
        refreshBirthdays(for: shownDay)

        self.dayView = Self.formDayView(
            of: read.roster.groups(on: shownDay, recordedIn: read.recordStore?.history), roster: read.roster,
            oneOffs: read.oneOffStore, asOf: self.today, on: shownDay, in: read.recordStore?.history,
            birthdayGroup: birthdayGroup(on: shownDay)
        ).withHappenings(heldHappenings)
        if onAnotherDay {
            // Nothing folded before is carried over. With something open nothing folds at all, so
            // that no group folds behind a sheet.
            foldedCategories = open == .nothing ? finishedCategories : []
        }
        return later && open == .nothing
    }

    /// The app has been left, with `open` standing in front of it: every finished group of the
    /// today folds, whichever day is showing, and every other stands open. With something open,
    /// over the day or over another page, every group is left as it is. Reads nothing.
    public func left(with open: Open = .nothing) {
        guard open == .nothing else {
            return
        }
        foldFinishedGroups()
    }

    /// The person has come back to this screen from somewhere else in the app: the roster, and
    /// where this screen is keeping a record, the record, are read again, and the day view is
    /// formed again for the day being shown. Takes no today, moves no day, and goes on telling
    /// what it was telling. Where `commitmentsScreen` has restored a copy since it was opened,
    /// this instead opens all four places afresh, whether or not each was already kept, takes
    /// on the commitments this screen was handed where the roster it reads holds nothing at
    /// all, and tells nothing on any row nor under any one-off name field —
    /// `openspec/changes/restore-from-a-copy/specs/restore/spec.md` § *A day screen returned to
    /// from a commitments screen that restored a copy draws what the copy holds*. Returned to
    /// from a commitments screen that has restored no copy, or from none at all, this is
    /// returned to exactly as being returned to always was.
    public func returnedTo(from commitmentsScreen: CommitmentsScreen? = nil) {
        if commitmentsScreen?.hasRestoredACopy == true {
            returnedToAfterARestore()
        } else {
            returnedToOrdinarily()
        }
        // Read after a torn restore has been undone, never before: what stood at the happening
        // place is then what the restore found there.
        readHappenings()
        dayView = dayView.withHappenings(heldHappenings)
        // A commitment is its identity alone, so a day view on which only a name or a rhythm
        // changed compares equal, and assigning it tells nobody.
        withMutation(keyPath: \.dayView) {}
    }

    /// Being returned to after a restore: opens the record, the roster, the one-off and the
    /// birthday-tick places afresh, whether or not each was already kept, taking on the
    /// commitments this screen was handed where the roster reads nothing at all. Where a restore
    /// in progress cannot itself be undone, the record, the roster and the one-offs answer as
    /// reading nothing, exactly as `readRecordAndRoster` answers the same condition at `init` and
    /// `shown(asOf:)` — but the birthday-tick place is still opened afresh even then, on its own
    /// footing, rather than answering as reading nothing alongside the other three (G7 review
    /// finding 4). Where only a save in progress stands and cannot be undone, the record answers
    /// as unreadable and the roster is opened read-only, exactly as `readRecordAndRoster` answers
    /// that condition too — but the one-offs and the birthday ticks are unaffected by a torn
    /// save, so they are still opened afresh here, same as everywhere else in this function.
    private func returnedToAfterARestore() {
        notice = nil
        nameRefusal = nil

        // A restore in progress that cannot be undone: nothing is read, exactly as
        // `readRecordAndRoster` answers the same condition at `init` and `shown(asOf:)` — a
        // stricter rule than a torn save's own read-only fallback just below.
        guard
            RestoreInProgress.undoTornRestore(
                recordAt: recordPlace, rosterAt: rosterPlace, oneOffsAt: oneOffPlace,
                birthdayTicksAt: birthdayPlace, happeningsAt: happeningPlace)
        else {
            self.rosterState = .notKept
            self.roster = Roster()
            self.recordStore = nil
            self.recordState = .unreadable
            self.oneOffStore = nil
            self.oneOffState = .unreadable
            // The birthday place is opened afresh here too, on the same footing as the record,
            // the roster and the one-offs just above: a torn restore this screen cannot undo
            // must not leave `birthdayStore` holding whatever it read before the restore
            // (G7 review finding 4).
            let openedBirthdays = Self.openBirthdays(at: birthdayPlace)
            self.birthdayStore = openedBirthdays.store
            self.birthdayTicksState = openedBirthdays.state
            refreshBirthdays(for: shownDay)
            self.dayView = Self.formDayView(
                of: [], roster: Roster(), oneOffs: nil, asOf: today, on: shownDay, in: nil,
                birthdayGroup: birthdayGroup(on: shownDay))
            return
        }

        // The birthday place is opened afresh here too, whether or not birthdays are on —
        // `openspec/specs/day-screen/spec.md` § *A day screen keeps its birthday ticks at its
        // own place, beside its other places*: "and when returned to from a commitments screen
        // that restored a copy" — so a day screen returned to after a restore draws the ticks
        // the copy holds rather than a stale reading from before the restore.
        let openedBirthdays = Self.openBirthdays(at: birthdayPlace)
        self.birthdayStore = openedBirthdays.store
        self.birthdayTicksState = openedBirthdays.state

        guard SaveInProgress.undoTornSave(recordAt: recordPlace, rosterAt: rosterPlace) else {
            let readOnly = Self.openRoster(at: rosterPlace, takingOnIfEmpty: [])
            self.rosterState = readOnly.state
            self.roster = readOnly.roster
            self.recordStore = nil
            self.recordState = .unreadable
            let openedOneOffs = Self.openOneOffs(at: oneOffPlace)
            self.oneOffStore = openedOneOffs.store
            self.oneOffState = openedOneOffs.state
            refreshBirthdays(for: shownDay)
            self.dayView = Self.formDayView(
                of: readOnly.roster.groups(on: shownDay, recordedIn: nil), roster: readOnly.roster,
                oneOffs: openedOneOffs.store, asOf: today, on: shownDay, in: nil,
                birthdayGroup: birthdayGroup(on: shownDay))
            return
        }

        let openedRoster = Self.openRoster(at: rosterPlace, takingOnIfEmpty: commitments)
        self.rosterState = openedRoster.state
        self.roster = openedRoster.roster

        var openedRecord = Self.open(at: recordPlace)
        if let store = openedRecord.store, openedRoster.state == .kept {
            openedRecord = Self.settleAndErase(
                store, fold: openedRoster.fold, erased: openedRoster.erased,
                against: openedRoster.roster)
            if let kept = openedRecord.store {
                self.roster = Self.undoingUnkeptKeepings(
                    in: openedRoster.roster, at: rosterPlace, recordedIn: kept.history)
            }
        }
        self.recordStore = openedRecord.store
        self.recordState = openedRecord.state

        let openedOneOffs = Self.openOneOffs(at: oneOffPlace)
        self.oneOffStore = openedOneOffs.store
        self.oneOffState = openedOneOffs.state

        refreshBirthdays(for: shownDay)
        self.dayView = Self.formDayView(
            of: roster.groups(on: shownDay, recordedIn: recordStore?.history),
            roster: roster, oneOffs: openedOneOffs.store, asOf: today, on: shownDay,
            in: recordStore?.history,
            birthdayGroup: birthdayGroup(on: shownDay))
    }

    /// Being returned to where no copy has been restored: a restore in progress is undone first,
    /// exactly as `returnedToAfterARestore()` undoes one before its own read — one of five readers
    /// of the three places in all: `readRecordAndRoster` (shared by `init` and `shown(asOf:)`),
    /// `returnedToAfterARestore()`, this one, and `CommitmentsScreen`'s own `readPlaces` (shared
    /// by its `init`, `shown(asOf:)` and `confirmRestoring`) and `readStoresForCopy`. None of the
    /// five is carved out by `openspec/changes/restore-from-a-copy/specs/restore/spec.md`'s own
    /// wording, "a commitments screen or a day screen next opens those places".
    /// Then the roster is read again and the day view is formed again for the day being shown.
    /// Takes no today, moves no day. Where this screen is keeping a record, that is read again
    /// too — a rename or a rhythm change made elsewhere reaches every row this screen draws. A
    /// screen not keeping a record does not start keeping one by being returned to:
    /// `openspec/specs/day-screen/spec.md` § *A day screen reads its roster again whenever it is
    /// returned to*. The one-offs are not read again — the spec requirement "A day screen draws
    /// the one-offs at its one-off place as of the today it was handed" says "at no other moment"
    /// than being opened and the app being shown again.
    private func returnedToOrdinarily() {
        // A restore in progress that cannot be undone: `readRecordAndRoster` and
        // `returnedToAfterARestore()` both answer as reading nothing here, each bound to a
        // requirement that opens the three places afresh — the former by `init` and
        // `shown(asOf:)`'s own read, the latter by
        // `openspec/changes/restore-from-a-copy/specs/restore/spec.md` § *A day screen returned
        // to from a commitments screen that restored a copy draws what the copy holds*'s "SHALL
        // open its record place, its roster place and its one-off place afresh". This call is
        // bound instead to `openspec/specs/day-screen/spec.md` § *A day screen reads its roster
        // again whenever it is returned to*: "that state, with anything else that lasts until
        // the app is shown again, SHALL stand across being returned to." So the screen is left
        // exactly as it already was.
        guard
            RestoreInProgress.undoTornRestore(
                recordAt: recordPlace, rosterAt: rosterPlace, oneOffsAt: oneOffPlace,
                birthdayTicksAt: birthdayPlace, happeningsAt: happeningPlace)
        else {
            return
        }

        let openedRoster: (
            state: RosterState, roster: Roster, fold: [CommitmentRecord: Commitment.Identity?],
            erased: Set<Commitment.Identity>
        )

        if recordState == .kept {
            // The save in progress is read here, before the roster is ever handed day one to
            // take on — `openspec/specs/commitment/spec.md` § *Reading the places undoes a torn
            // save as it was* — and only on this path: a screen not keeping a record does not
            // start reading its places for one by being returned to, exactly as it does not
            // start keeping one. Where the undo cannot be completed, the roster is opened
            // read-only, exactly as `readRecordAndRoster` opens it for the same condition at
            // `init` and `shown(asOf:)` — `openspec/specs/commitment/spec.md` § *A torn save
            // that cannot be undone keeps nothing from the record place*: "a screen reading its
            // places SHALL write nothing at either place". Taking on day one unconditionally,
            // before this check, would write it to an empty roster place while the torn save
            // still stood.
            if SaveInProgress.undoTornSave(recordAt: recordPlace, rosterAt: rosterPlace) {
                openedRoster = Self.openRoster(at: rosterPlace, takingOnIfEmpty: commitments)

                var opened = Self.open(at: recordPlace)
                if let store = opened.store, openedRoster.state == .kept {
                    opened = Self.settleAndErase(
                        store, fold: openedRoster.fold, erased: openedRoster.erased,
                        against: openedRoster.roster)
                }
                self.recordStore = opened.store
                self.recordState = opened.state
            } else {
                openedRoster = Self.openRoster(at: rosterPlace, takingOnIfEmpty: [])
                self.recordStore = nil
                self.recordState = .unreadable
            }
        } else {
            openedRoster = Self.openRoster(at: rosterPlace, takingOnIfEmpty: commitments)
        }

        self.rosterState = openedRoster.state
        self.roster = openedRoster.roster
        if let recordStore, openedRoster.state == .kept {
            self.roster = Self.undoingUnkeptKeepings(
                in: openedRoster.roster, at: rosterPlace, recordedIn: recordStore.history)
        }

        refreshBirthdays(for: shownDay)
        self.dayView = Self.formDayView(
            of: roster.groups(on: shownDay, recordedIn: recordStore?.history),
            roster: roster, oneOffs: oneOffStore, asOf: today, on: shownDay, in: recordStore?.history,
            birthdayGroup: birthdayGroup(on: shownDay))
    }
}

// `record` spells a take-back with a commitment and a date, and a day screen holds neither —
// only the `RecordedDay` its row already is. Private to this capability's own file, per
// `design.md` § *The seam*.
private extension RecordStore {
    func removeNumber(on day: RecordedDay) throws {
        try removeNumber(for: day.commitment, on: day.date)
    }

    func removeNote(on day: RecordedDay) throws {
        try removeNote(for: day.commitment, on: day.date)
    }

    func removeLastAddition(on day: RecordedDay) throws {
        try removeLastAddition(for: day.commitment, on: day.date)
    }
}
