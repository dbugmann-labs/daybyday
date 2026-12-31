import Foundation
import SwiftUI
import DayByDayKit

/// Which rhythm shape the form is currently offering. A UI-only selector: the rule each shape
/// names lives behind the seam, in `Rhythm` and the screen that refuses what it cannot form.
private enum RhythmKind: String, CaseIterable, Identifiable, Hashable {
    case weekdays = "Weekdays"
    case dayOfMonth = "Day of month"
    case everyNDays = "Every N days"
    case weeklyQuota = "Times a week"

    var id: String { rawValue }

    /// The word a segment draws: four of them share one row, so the longer names shorten. What
    /// the segment selects is still the case.
    var segmentName: String {
        switch self {
        case .weekdays: "Weekdays"
        case .dayOfMonth: "Monthly"
        case .everyNDays: "Every N"
        case .weeklyQuota: "Per week"
        }
    }
}

/// Segments where the text has room, the menu today's sheet draws where it does not: at an
/// accessibility text size four words no longer fit one row. A drawing rule only.
private struct SegmentedUnlessLarge: ViewModifier {
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize

    func body(content: Content) -> some View {
        if dynamicTypeSize.isAccessibilitySize {
            content.pickerStyle(.menu)
        } else {
            content.pickerStyle(.segmented)
        }
    }
}

private let allWeekdays: [Weekday] = [
    .monday, .tuesday, .wednesday, .thursday, .friday, .saturday, .sunday,
]

/// The short label the single-row weekday toggles draw — `chore/reshape-commitment-sheet`,
/// ADR-1019. The value each toggle carries is still the same `Weekday`; this names only what it
/// draws.
private func weekdayShortName(_ weekday: Weekday) -> String {
    switch weekday {
    case .monday: "Mon"
    case .tuesday: "Tue"
    case .wednesday: "Wed"
    case .thursday: "Thu"
    case .friday: "Fri"
    case .saturday: "Sat"
    case .sunday: "Sun"
    }
}

private func kindChoiceName(_ kind: CommitmentsScreen.KindChoice) -> String {
    switch kind {
    case .tick: "Tick"
    case .number: "Number"
    case .note: "Note"
    case .total: "Total"
    }
}

/// Turns the calendar date `screen` hands back into the instant a SwiftUI `DatePicker` needs —
/// the reverse of `ContentView.today()`, and, like it, edge code per ADR-1004: both read
/// `Calendar.current`, the device's own calendar, so the two conversions agree.
private func date(from calendarDate: CalendarDate) -> Date {
    var components = DateComponents()
    components.year = calendarDate.year
    components.month = calendarDate.month
    components.day = calendarDate.day
    return Calendar.current.date(from: components)!
}

/// The words a person reads for a refused change, in the shell's own vocabulary — the same shape
/// `RosterState`'s three cases already map to. One case, `.namesNothing` through
/// `.wouldLeaveARecordedDayNotDue`, one sentence; nothing here decides whether a refusal
/// happened, only what it is called. File-scope rather than a method, so both `CommitmentsView`
/// and `CommitmentSheet` read off the same words.
@ViewBuilder
func refusalText(_ refusal: CommitmentsScreen.Refusal) -> some View {
    // One appearance for every refusal this file draws, matching the day screen's row notice —
    // `chore/reshape-commitment-sheet`, ADR-1019. The words above decide what a refusal says;
    // this decides only how it looks, which is why it wraps rather than repeats per case.
    Group {
        switch refusal {
        case .namesNothing:
            Text("Give it a name.")
        case .dueOnNoDay:
            Text("Choose at least one weekday.")
        case .rhythmOutOfRange:
            Text("That number isn't one this rhythm accepts.")
        case .notKept:
            Text("The roster could not be read or could not be written.")
        case .stoppedCommitmentDoesNotTakeThisChange:
            Text("Take it up again first to change anything but its name, category or usual amounts.")
        case .wouldLeaveARecordedDayNotDue:
            Text("Choose a day that leaves every recorded day due.")
        case .rangeIsNotARange:
            Text("That's not a range.")
        case .targetIsNotATarget:
            Text("That's not a target.")
        case .storeCouldNotBeRead:
            // Never drawn on its own: a refused copy is always drawn through
            // `copySectionRefusalText` below, which reads the store off the `RefusedChange`
            // itself rather than off this case. Names no store, so it stays honest whichever one
            // this case ever names.
            Text("That could not be read.")
        case .storeWrittenByALaterVersion:
            // Never drawn on its own, for the same reason `.storeCouldNotBeRead` above is not —
            // a refused copy is always drawn through `copySectionRefusalText`, which reads the
            // store off the `RefusedChange` itself.
            Text("That was written by a newer version of DayByDay.")
        case .notACopy:
            Text("That's not a copy.")
        case .damagedCopy:
            Text("That copy is damaged.")
        case .copyFromALaterVersion:
            Text("That copy is from a newer version of DayByDay.")
        case .usualAmountIsNotAnAmount:
            Text("That's not an amount.")
        case .usualAmountAlike:
            Text("You already have that one.")
        case .moreThanFiveUsualAmounts:
            Text("Five usual amounts at most.")
        case .shiftedDayAhead:
            Text("Shift its day back first.")
        case .recordOnDaysAway(let commitment, let day),
            .recordedDayLeftNotDue(let commitment, let day):
            Text("\(commitment.name) has a record on \(DaysAway.dayInWords(day)).")
        case .lastDayBeforeFirstDay:
            Text("The last day is before the first.")
        case .overNoCommitment:
            Text("Pick a commitment.")
        case .shiftOnDaysAway(let name):
            Text("\(name) has a day shifted into these days.")
        case .overlapsDaysAway(let daysAway):
            Text("These days overlap \(daysAway.title), \(daysAway.daysInWords).")
        case .keptFromMovedIntoDaysAway(let daysAway):
            Text("That day falls in \(daysAway.title).")
        case .keptFromFirstDayOrLater(let name):
            Text("\(name) is kept from their first day or later.")
        case .nameAlreadyInUse(let name):
            // The sheet's own wording — a define and a rename alike, `grill.md` § *Settled* 6 —
            // naming the collision and the field to fix, unlike the old foot-of-sheet caption it
            // replaces. `name` is the collision exactly as the roster holds it.
            Text("A commitment called \"\(name)\" already exists.")
        }
    }
    .font(.caption)
    .foregroundStyle(.red)
}

/// The words a person reads for a stopped row's own resume refusal — `grill.md` § *Settled* 9:
/// the name a kept commitment already carries, said as "already kept" rather than the sheet's
/// "already exists", because nothing offered from a stopped row is being defined.
/// `CommitmentsScreen.keepAgain` sets `stoppedRefusal` to `.nameAlreadyInUse` for a name
/// collision and to `.notKept` where the roster place could not be read or could not be
/// written; the `else` branch below, reading through `refusalText`, is the live path for that
/// second case.
@ViewBuilder
private func stoppedRowRefusalText(_ refusal: CommitmentsScreen.Refusal) -> some View {
    if case .nameAlreadyInUse(let name) = refusal {
        Text("A commitment called \"\(name)\" is already kept.")
            .font(.caption)
            .foregroundStyle(.red)
    } else {
        refusalText(refusal)
    }
}

/// Turns reorder mode on and off, drawn as on while it is on.
struct ReorderToggle: View {
    let editMode: Binding<EditMode>?

    var body: some View {
        Toggle(
            isOn: Binding(
                get: { editMode?.wrappedValue.isEditing == true },
                set: { isReordering in
                    editMode?.wrappedValue = isReordering ? .active : .inactive
                }
            )
        ) {
            Image(systemName: "arrow.up.arrow.down")
        }
        .toggleStyle(.button)
        .accessibilityLabel(
            editMode?.wrappedValue.isEditing == true ? "Reorder, on" : "Reorder, off")
    }
}

/// In reorder mode, a row is one accessibility element of its own carrying the actions given.
/// The row's link is disabled there, and SwiftUI refuses every action on a disabled element
/// (measured on an iOS 27.0 simulator), so they cannot hang on the link.
struct ReorderingRowElement<Actions: View>: ViewModifier {
    let isReordering: Bool
    let label: Text
    @ViewBuilder let actions: () -> Actions

    func body(content: Content) -> some View {
        // The stack stays: with the `if` as a row's outermost view, iOS never hands a drop to
        // the list's reorder container, and the dragged order is drawn but not kept.
        ZStack {
            if isReordering {
                content
                    .accessibilityElement(children: .ignore)
                    .accessibilityLabel(label)
                    .accessibilityActions { actions() }
            } else {
                content
            }
        }
    }
}

/// What a drag can be let go on that the list's reorder container takes for no place, and a
/// commitment's own row, which tells where a drag was lifted.
private enum DragPlace: Equatable {
    case row(Commitment.Identity)
    case heading(String)
    case arrows(String)
}

private final class DragPlaceView: UIView {
    var place: DragPlace?
}

/// The marked views of the page, asked where they are only when a drag ends. `DragSession` tells
/// its location in the lifted row's own coordinates, which only UIKit turns into the window's.
@MainActor private final class DragPlaces {
    private let views = NSHashTable<DragPlaceView>.weakObjects()
    private weak var lifted: DragPlaceView?
    private var identity: Commitment.Identity?

    func add(_ view: DragPlaceView) { views.add(view) }

    func lift(_ identity: Commitment.Identity) {
        self.identity = identity
        lifted = views.allObjects.first { $0.place == .row(identity) && $0.window != nil }
    }

    /// The heading or arrows row the owner sees at `location`: one under a bar or off the
    /// screen is not seen, and so is not there. Over an arrows row the list draws the lifted
    /// row's gap below it, which pushes it up from under the finger: the gap stands for it.
    func seen(at location: CGPoint) -> DragPlace? {
        guard let identity, let lifted, let window = lifted.window,
            let list = enclosing(lifted, UIScrollView.self)
        else { return nil }
        let point = lifted.convert(location, to: nil)
        let shown = list.convert(list.bounds.inset(by: list.adjustedContentInset), to: nil)
        guard shown.contains(point) else { return nil }
        let marked = views.allObjects.compactMap { view -> (DragPlace, CGRect, Bool)? in
            guard view.window == window, let place = view.place,
                let cell = enclosing(view, UICollectionReusableView.self)
            else { return nil }
            return (place, cell.convert(cell.bounds, to: nil), cell.isHidden)
        }
        let under = marked.filter { $0.1.contains(point) }
        if let hit = under.first(where: { $0.0 != .row(identity) && !$0.2 }) {
            if case .row = hit.0 { return nil }
            return hit.0
        }
        guard let gap = under.first(where: { $0.0 == .row(identity) }) else { return nil }
        return marked.first {
            if case .arrows = $0.0 { abs($0.1.maxY - gap.1.minY) < 1 } else { false }
        }?.0
    }

    private func enclosing<View: UIView>(_ view: UIView, _: View.Type) -> View? {
        sequence(first: view, next: \.superview).lazy.compactMap { $0 as? View }.first
    }
}

/// Marks what is drawn over it as a `DragPlace`. It draws nothing and takes no touch.
private struct DragPlaceMark: UIViewRepresentable {
    let place: DragPlace
    let places: DragPlaces

    func makeUIView(context: Context) -> DragPlaceView {
        let view = DragPlaceView()
        view.isUserInteractionEnabled = false
        view.place = place
        places.add(view)
        return view
    }

    func updateUIView(_ view: DragPlaceView, context: Context) {
        view.place = place
    }
}

/// The days away the change sheet is opened on.
private struct DaysAwayTarget: Identifiable {
    let daysAway: DaysAway
    var id: Int { daysAway.hashValue }
}

/// Which commitment `CommitmentSheet` is open for — nothing, for a sheet that defines a new one,
/// or the one it is open to change. `Identifiable` so `.sheet(item:)` can drive it directly, and
/// so opening a second commitment while one sheet is already open (unreachable from this view
/// today) still gets a sheet of its own identity rather than the first one's state reused under
/// it.
private enum SheetTarget: Identifiable {
    case defining
    case changing(Commitment)

    var id: Int {
        switch self {
        case .defining: 0
        case .changing(let commitment): commitment.hashValue
        }
    }

    var commitment: Commitment? {
        if case .changing(let commitment) = self { commitment } else { nil }
    }
}

/// Which happening `HappeningSheet` is open for — a new one, or the one it renames.
private enum HappeningSheetTarget: Identifiable {
    case making
    case renaming(Happening)

    enum ID: Hashable {
        case making
        case renaming(Happening.Identity)
    }

    var id: ID {
        switch self {
        case .making: .making
        case .renaming(let happening): .renaming(happening.identity)
        }
    }

    var happening: Happening? {
        if case .renaming(let happening) = self { happening } else { nil }
    }
}

/// The pages reached from the Lists menu, one view drawing whichever of the three it is told:
/// Commitments — what the roster keeps, what it has stopped, and the sheet (B-037) that defines a
/// new commitment on one of the four rhythms `CommitmentsScreen` offers or changes one already on
/// either list — Happenings, and Days away. Each page has a plus at the top and its own alerts,
/// sheets and refusals.
struct CommitmentsView: View {
    /// Which of the three lists this page draws.
    enum Page {
        case commitments
        case happenings
        case daysAway
    }

    let screen: CommitmentsScreen
    let page: Page

    @State private var sheetTarget: SheetTarget?
    @State private var happeningSheetTarget: HappeningSheetTarget?
    @State private var sayingDaysAway = false
    @State private var changingDaysAway: DaysAwayTarget?
    /// True from the tap that opens the days away sheet until `onDismiss`, which runs after the
    /// dismissal animation ends. `sayingDaysAway` goes false the instant a dismissal starts, so
    /// it cannot say whether the sheet is still on screen; this does, and the footer under the
    /// list waits on it so a refusal the sheet raised is never drawn there while it slides away.
    @State private var daysAwaySheetStillShown = false
    @Environment(\.editMode) private var editMode
    @State private var dragPlaces = DragPlaces()
    /// The groups as they stood when the drag under way was lifted.
    @State private var groupsAtLift: [Roster.Group]?
    /// Counts the drags the page ends itself: each draws the groups anew, whatever the list
    /// still draws where the finger left it.
    @State private var putBacks = 0

    /// Which of the four refusals against something already kept — a stop, a kept-side deletion,
    /// a single commitment's move or a whole group's move — belongs in `group`'s own section
    /// footer: the group holding what was refused, or the roster's last kept group where none is
    /// known. `chore/commitments-layout`, #261: every refusal still sits with the thing it names.
    private func keptGroupRefusal(for group: Roster.Group) -> CommitmentsScreen.Refusal? {
        let owningGroup: Roster.Group?
        let refusal: CommitmentsScreen.Refusal?

        switch screen.refusedChange {
        case .stopping(let commitment, let stopRefusal):
            owningGroup = screen.keptGroups.first { $0.commitments.contains(commitment) }
            refusal = stopRefusal
        case .deleting(let deleted, let deletingRefusal) where screen.kept.contains(deleted):
            owningGroup = screen.keptGroups.first { $0.commitments.contains(deleted) }
            refusal = deletingRefusal
        case .moving(let commitment, let movingRefusal):
            owningGroup = screen.keptGroups.first { $0.commitments.contains(commitment) }
            refusal = movingRefusal
        case .movingGroup(let category, let movingGroupRefusal):
            owningGroup = screen.keptGroups.first { $0.category == category }
            refusal = movingGroupRefusal
        default:
            owningGroup = nil
            refusal = nil
        }

        guard let refusal else { return nil }
        return (owningGroup ?? screen.keptGroups.last) == group ? refusal : nil
    }

    /// The list's sections, apart from `list` so the compiler checks them on their own: one
    /// `body` holding every section, modifier, alert and sheet took 500ms to type-check, and a
    /// slower machine gave up on it.
    @ViewBuilder private var rows: some View {
        switch page {
        case .commitments:
            keptRows
            stoppedSection
            rosterLine
            recordsLine
        case .happenings:
            happeningsSection
        case .daysAway:
            daysAwaySection
            pastDaysAwaySection
            rosterLine
        }
    }

    @ViewBuilder private var keptRows: some View {
        if screen.keptGroups.isEmpty {
            Section("Kept") {
                Text("Nothing is being kept.")
            }
        }
        // A `Section` per group, not one flat list: the category is the section's own
        // header, and the group with none draws no header. Each section's `ForEach` is one
        // collection of the list's reorder container, named by its category, so a drag can
        // carry a row from one group into another; `move(_:)` below hands the drop to the
        // screen.
        //
        // `.sectionActions` draws two icon buttons below a categorised section's content, the
        // one documented per-section action surface — `design.md` § *The shell rides this
        // Story*. Gated on `editMode` below: `grill.md` § *Settled* 6 decided the actions
        // appear in Edit mode only, and both the appearance and the row re-evaluating on that
        // transition are confirmed — on the phone (2026-09-09) and by
        // `zzzScratchVerifyEditGateAndRowHeight`, a throwaway XCUITest run during this fix and
        // not kept: no `Move up`/`Move down` button exists before `EditButton()` is tapped,
        // both exist right after. Both sit in one `HStack`, itself the single view the content
        // closure returns, so the row reads as one item with two separately tappable buttons
        // rather than two stacked rows — confirmed on the phone: Apple's own documented example
        // draws a single `Button` and says nothing about two, so this was open until walked.
        // Each carries the accessibility label the prose in `proposal.md` and `design.md`
        // names, `Move up` and `Move down`, unchanged by drawing an icon instead of the words.
        // `groupIndex` is the group's own position in
        // `screen.keptGroups`, which is `screen.categoriesInUse`'s position too: the group
        // under no category, where there is one, is always last, so every categorised group
        // sits at the same index in both. Up is `groupIndex - 1`, down is `groupIndex + 2`,
        // and each is drawn only where that offset is one `screen.categoriesInUse` has, so no
        // tap can reach a refusal; nothing here counts rows or asks where a finger is.
        ForEach(Array(screen.keptGroups.enumerated()), id: \.element.category) { groupIndex, group in
            Section {
                // Keyed on the commitment's identity, not its position — the same id the
                // reorder container names in a drop. Redrawing a row whose
                // commitment changed in value but not in identity — `tasks.md` § 14.4 — does
                // not turn on this key: see the sheet states read at the top of `CommitmentsView.body`.
                let groupRows = ForEach(group.commitments, id: \.identity) { commitment in
                    // `LookBackView(screen:commitment:)` is cheap to construct — two
                    // references — so building it here, in the trailing closure this
                    // initializer resolves to, costs nothing on every redraw of every row on
                    // both lists; `screen.lookBack(at:)`, the day-by-day walk, sits behind
                    // `LookBackView`'s own `body` and only runs once this row is tapped.
                    // `design.md:117-119` accepted that walk only because nothing on the
                    // daily path calls it — this screen redrawing every row's destination was
                    // the path it missed. G7 finding 2 on #272.
                    HStack(spacing: 6.5) {
                        NavigationLink {
                            LookBackView(screen: screen, commitment: commitment)
                        } label: {
                            commitmentLine(
                                Text(commitment.name), rhythmInWords: commitment.rhythmInWords
                            )
                        }
                        if editMode?.wrappedValue.isEditing == true {
                            reorderHandle
                        }
                    }
                    .background {
                        if editMode?.wrappedValue.isEditing == true {
                            DragPlaceMark(place: .row(commitment.identity), places: dragPlaces)
                                .accessibilityHidden(true)
                        }
                    }
                    .modifier(
                        ReorderingRowElement(
                            isReordering: editMode?.wrappedValue.isEditing == true,
                            label: commitmentLine(
                                Text(commitment.name), rhythmInWords: commitment.rhythmInWords)
                        ) {
                            moveActions(for: commitment, in: group)
                        })
                    .swipeActions(edge: .leading) {
                        Button {
                            sheetTarget = .changing(commitment)
                        } label: {
                            Image(systemName: "pencil")
                        }
                        .tint(.accentColor)
                        .accessibilityLabel("Edit")
                    }
                    .swipeActions(edge: .trailing) {
                        Button {
                            screen.askToStopKeeping(commitment)
                        } label: {
                            Image(systemName: "stop.circle")
                                .accessibilityLabel("Stop")
                        }
                        .tint(.orange)
                        // No destructive role on a bin that asks: the role takes the row away at once.
                        Button {
                            screen.askToDelete(commitment)
                        } label: {
                            Image(systemName: "trash")
                                .accessibilityLabel("Delete")
                        }
                        .tint(.red)
                    }
                }
                // The rows are reorderable in reorder mode only. The container's `isEnabled:`
                // and a row's `moveDisabled` both still let a press and hold move a row in a
                // `List` (measured on an iOS 27.0 simulator), so outside it the modifier is
                // left off.
                if editMode?.wrappedValue.isEditing == true {
                    groupRows.reorderable(collectionID: group.category)
                } else {
                    groupRows
                }
            } header: {
                if let category = group.category {
                    // Same insets as the day screen's category heading, for the same reason
                    // and off the same measurement — see the comment there. The `Kept` and
                    // `Stopped` headings below keep the platform's own padding: they divide
                    // this screen rather than name a group, and the owner's ask was about the
                    // gap above a category.
                    Text(category)
                        // The mark behind it takes the heading trait away in reorder mode.
                        .accessibilityAddTraits(.isHeader)
                        .background {
                            if editMode?.wrappedValue.isEditing == true {
                                DragPlaceMark(place: .heading(category), places: dragPlaces)
                                    .accessibilityHidden(true)
                            }
                        }
                        .listRowInsets(EdgeInsets(top: 0, leading: 16, bottom: 6, trailing: 16))
                }
            } footer: {
                if let refusal = keptGroupRefusal(for: group) {
                    refusalText(refusal)
                }
            }
            .sectionActions {
                if editMode?.wrappedValue.isEditing == true, let category = group.category {
                    // One `HStack`, so this is one item to `sectionActions` rather than two —
                    // see the comment above `ForEach(Array(screen.keptGroups.enumerated())…`.
                    //
                    // **This row cannot be made thinner than a commitment row from here.**
                    // Measured 2026-09-09 with `zzzScratchVerifyEditGateAndRowHeight`: a
                    // `sectionActions` row's own frame reads exactly 52.0pt — identical, to the
                    // decimal, to a plain commitment row's (`Creatine - Every day`, also
                    // 52.0pt) — and stays exactly 52.0pt across three separate builds tried in
                    // turn: `.listRowInsets` alone (below), `.listRowInsets` plus
                    // `.frame(height: 32)`, and both plus
                    // `.environment(\.defaultMinListRowHeight, 32)` on the row's own content.
                    // None moved it by a point. `sectionActions` appears to impose a fixed,
                    // platform-drawn row height on this SDK (iOS 26.5) that no content-level
                    // sizing modifier reaches — consistent with the header text above shrinking
                    // to 28pt off the same `.listRowInsets` this row ignores, so the modifier
                    // itself works in this file, just not on a `sectionActions` row. Left as
                    // `.listRowInsets` alone, since the other two measured no different from
                    // one another and from having neither; not shrinking the icons instead,
                    // since that would not change what reads as thick — the row.
                    HStack(spacing: 32) {
                        if groupIndex > 0 {
                            Button {
                                screen.move(group: category, toOffset: groupIndex - 1)
                            } label: {
                                Image(systemName: "arrow.up")
                            }
                            .accessibilityLabel("Move up")
                        }
                        if groupIndex + 2 <= screen.categoriesInUse.count {
                            Button {
                                screen.move(group: category, toOffset: groupIndex + 2)
                            } label: {
                                Image(systemName: "arrow.down")
                            }
                            .accessibilityLabel("Move down")
                        }
                    }
                    .buttonStyle(.borderless)
                    .background {
                        DragPlaceMark(place: .arrows(category), places: dragPlaces)
                            .accessibilityHidden(true)
                    }
                    .listRowInsets(EdgeInsets(top: 2, leading: 16, bottom: 2, trailing: 16))
                }
            }
            .id(putBacks)
        }
    }

    /// The three lines the platform drew on a row while it could be moved. A sign and nothing
    /// more: the drag starts on a press and hold anywhere on the row. Its size and colour are
    /// the platform handle's own.
    private var reorderHandle: some View {
        Image(systemName: "line.3.horizontal")
            .resizable()
            .frame(width: 22, height: 11)
            .frame(width: 27)
            .padding(.trailing, -1.5)
            .foregroundStyle(Color(uiColor: .tertiaryLabel))
            .accessibilityHidden(true)
    }

    /// What an assistive technology moves a row with in reorder mode, in place of a drag: one
    /// place up or down within its group, the offset counted as `move(_:)` counts it.
    @ViewBuilder private func moveActions(for commitment: Commitment, in group: Roster.Group)
        -> some View
    {
        if let index = group.commitments.firstIndex(of: commitment) {
            if index > 0 {
                Button("Move up") {
                    screen.move(commitment, toOffset: index - 1, under: group.category)
                }
            }
            if index + 1 < group.commitments.count {
                Button("Move down") {
                    screen.move(commitment, toOffset: index + 2, under: group.category)
                }
            }
        }
    }

    /// Follows a drag from its lift to its end. The list hands over no drop on a heading or an
    /// arrows row, so one let go there is carried out here.
    private func follow(_ session: DragSession) {
        let identity = session.draggedItemIDs(for: Commitment.Identity.self).first
        switch session.phase {
        case .initial:
            groupsAtLift = screen.keptGroups
            if let identity { dragPlaces.lift(identity) }
        case .ended:
            // Some drags report their end twice.
            guard let lifted = groupsAtLift else { return }
            groupsAtLift = nil
            // A drag ends here too when the app is sent away or the page is left, and then
            // moves nothing.
            let place =
                editMode?.wrappedValue.isEditing == true
                    && UIApplication.shared.applicationState == .active
                ? dragPlaces.seen(at: session.location) : nil
            // After a quick drag the list can count the row in the section it was held over, and
            // UIKit then traps, "invalid number of items in section", on a change made row by
            // row. Drawing the groups anew in the same update replaces the sections whole,
            // whatever they count. The Task only leaves the list's callback first.
            Task {
                guard screen.keptGroups == lifted, let identity else { return }
                putBacks += 1
                drop(identity, on: place)
            }
        default:
            break
        }
    }

    /// First in the group under a heading, last in the group above an arrows row.
    private func drop(_ identity: Commitment.Identity, on place: DragPlace?) {
        guard let commitment = screen.kept.first(where: { $0.identity == identity }) else {
            return
        }
        switch place {
        case .heading(let category):
            screen.move(commitment, toOffset: 0, under: category)
        case .arrows(let category):
            guard let group = screen.keptGroups.first(where: { $0.category == category }) else {
                return
            }
            screen.move(commitment, toOffset: group.commitments.count, under: category)
        case .row, nil:
            break
        }
    }

    /// Hands a drop to the screen in its own terms: the commitment, the group it landed in, and
    /// the offset counted over that group's entries as they stand before the move.
    private func move(_ difference: ReorderDifference<Commitment.Identity, String?>) {
        let category = difference.destination.collectionID
        guard let identity = difference.sources.first,
            let commitment = screen.kept.first(where: { $0.identity == identity }),
            let group = screen.keptGroups.first(where: { $0.category == category })
        else { return }

        let offset: Int? =
            switch difference.destination.position {
            case .before(let next): group.commitments.firstIndex { $0.identity == next }
            case .end: group.commitments.count
            }
        guard let offset else { return }
        screen.move(commitment, toOffset: offset, under: category)
    }

    @ViewBuilder private var stoppedSection: some View {
        Section {
            if screen.stopped.isEmpty {
                Text("Nothing has been stopped.")
            }
            ForEach(screen.stopped, id: \.self) { commitment in
                NavigationLink {
                    LookBackView(screen: screen, commitment: commitment)
                } label: {
                    commitmentLine(
                        Text(commitment.name), rhythmInWords: commitment.rhythmInWords
                    )
                }
                .swipeActions(edge: .leading) {
                    Button {
                        sheetTarget = .changing(commitment)
                    } label: {
                        Image(systemName: "pencil")
                    }
                    .tint(.accentColor)
                    .accessibilityLabel("Edit")
                }
                .swipeActions(edge: .trailing) {
                    Button {
                        screen.keepAgain(commitment)
                    } label: {
                        Image(systemName: "play.circle")
                            .accessibilityLabel("Resume")
                    }
                    .tint(.accentColor)
                    Button {
                        screen.askToDelete(commitment)
                    } label: {
                        Image(systemName: "trash")
                            .accessibilityLabel("Delete")
                    }
                    .tint(.red)
                }
            }
        } header: {
            Text("Stopped")
        } footer: {
            if let stoppedRefusal = screen.stoppedRefusal {
                stoppedRowRefusalText(stoppedRefusal.refusal)
            }

            if case .deleting(let deleted, let deletingRefusal) = screen.refusedChange,
                screen.stopped.contains(deleted)
            {
                refusalText(deletingRefusal)
            }
        }
    }

    /// One days away as a row: its name, days and commitments, swiped from the leading edge to change
    /// it and from the trailing to remove it. Decides nothing — the screen offers and judges.
    private func daysAwayRow(_ daysAway: DaysAway) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            commitmentLine(Text(daysAway.title), rhythmInWords: daysAway.daysInWords)
            Text(daysAway.commitments.map(\.name).joined(separator: ", "))
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .swipeActions(edge: .leading) {
            Button {
                screen.daysAwaySheetEdited()
                daysAwaySheetStillShown = true
                changingDaysAway = DaysAwayTarget(daysAway: daysAway)
            } label: {
                Image(systemName: "pencil")
            }
            .tint(.accentColor)
            .accessibilityLabel("Edit")
        }
        .swipeActions(edge: .trailing) {
            if screen.offersRemoving(daysAway) {
                Button {
                    screen.askToRemove(daysAway)
                } label: {
                    Image(systemName: "trash")
                        .accessibilityLabel("Remove")
                }
                .tint(.red)
            }
        }
    }

    /// The days away whose last day has passed, apart from the rest and with no header of their own.
    @ViewBuilder private var pastDaysAwaySection: some View {
        if !screen.pastDaysAway.isEmpty {
            Section {
                ForEach(screen.pastDaysAway, id: \.self) { daysAway in
                    daysAwayRow(daysAway)
                }
            }
        }
    }

    /// The days away still running or to come, with no header: the page's title says what they
    /// are. "No days away yet." only where the roster is kept and nothing at all is listed.
    @ViewBuilder private var daysAwaySection: some View {
        // The screen's own refusal, a removal that could not be saved, drawn here while
        // the sheet is not up; the sheet draws its own at its foot. One source, so
        // showing the app again, which clears it on the screen, clears it here.
        let refusal = daysAwaySheetStillShown ? nil : screen.daysAwayRefusal
        let noneListed = screen.daysAway.isEmpty && screen.pastDaysAway.isEmpty
        let saysNone = screen.rosterState == .kept && noneListed
        if saysNone || !screen.daysAway.isEmpty || refusal != nil {
            Section {
                if saysNone {
                    Text("No days away yet.")
                }
                ForEach(screen.daysAway, id: \.self) { daysAway in
                    daysAwayRow(daysAway)
                }
            } footer: {
                if let refusal {
                    refusalText(refusal)
                }
            }
        }
    }

    /// What the page says of a roster it is not keeping.
    @ViewBuilder private var rosterLine: some View {
        switch screen.rosterState {
        case .kept:
            EmptyView()
        case .notKept:
            Text("The roster could not be read or could not be written.")
        case .writtenByALaterVersion:
            Text("The roster was written by a newer version of DayByDay and must not be deleted.")
        }
    }

    @ViewBuilder private var recordsLine: some View {
        // Decides nothing — `screen.recordsBelongToNoCommitment` already carried back every
        // record it could and is the one place this is judged, per ADR-1019. `design.md` §
        // *The shell rides this Story*.
        if screen.recordsBelongToNoCommitment {
            Text("Some records belong to no commitment.")
        }
    }

    /// The happenings in the order made, with no header: the page's title says what they are. What
    /// the page says of a happening place it is not keeping stands in their place.
    @ViewBuilder private var happeningsSection: some View {
        Section {
            switch screen.happeningState {
            case .kept:
                if screen.happenings.isEmpty {
                    Text("No happenings yet.")
                }
                ForEach(screen.happenings, id: \.identity) { happening in
                    NavigationLink {
                        HappeningLookBackView(screen: screen, happening: happening)
                    } label: {
                        if screen.isStopped(happening) {
                            commitmentLine(Text(happening.name), rhythmInWords: "Stopped")
                        } else {
                            Text(happening.name)
                        }
                    }
                    .swipeActions(edge: .leading) {
                        Button {
                            happeningSheetTarget = .renaming(happening)
                        } label: {
                            Image(systemName: "pencil")
                        }
                        .tint(.accentColor)
                        .accessibilityLabel("Edit")
                    }
                    .swipeActions(edge: .trailing) {
                        if screen.isStopped(happening) {
                            Button {
                                screen.resume(happening)
                            } label: {
                                Image(systemName: "play.circle")
                                    .accessibilityLabel("Resume")
                            }
                            .tint(.accentColor)
                        } else {
                            Button {
                                screen.askToStop(happening)
                            } label: {
                                Image(systemName: "stop.circle")
                                    .accessibilityLabel("Stop")
                            }
                            .tint(.orange)
                        }
                        Button {
                            screen.askToDelete(happening)
                        } label: {
                            Image(systemName: "trash")
                                .accessibilityLabel("Delete")
                        }
                        .tint(.red)
                    }
                }
            case .notKept:
                Text("The happenings could not be read or could not be written.")
            case .writtenByALaterVersion:
                Text(
                    "The happenings were written by a newer version of DayByDay and must not be deleted."
                )
            }
        } footer: {
            if happeningSheetTarget == nil, let refusal = screen.happeningRefusal {
                happeningRefusalText(refusal)
            }
        }
    }

    private var list: some View {
        List {
            rows
        }
        .reorderContainer(for: Commitment.self, itemID: \.identity, in: String?.self) { difference in
            move(difference)
        }
        .onDragSessionUpdated { follow($0) }
        // Apple documents `.default` and `.compact` but publishes no point value for either.
        // Measured directly on device (iPhone 17 simulator, iOS 26.5, this SDK): the platform
        // default renders as ~17.7pt between two adjacent sections, confirmed by a calibration
        // read-back — setting this same modifier to 0 and to 20 moved the on-screen gap to
        // exactly 0 and exactly 20, so the measurement has no hidden offset to account for. 12 is
        // about two thirds of that, per the owner's ask.
        .listSectionSpacing(12)
        .navigationTitle(title)
        .toolbar { toolbarButtons }
        // Reorder mode ends as the page is left, by the bar as by the way back.
        .onDisappear { editMode?.wrappedValue = .inactive }
    }

    private var title: String {
        switch page {
        case .commitments: "Commitments"
        case .happenings: "Happenings"
        case .daysAway: "Days away"
        }
    }

    @ToolbarContentBuilder private var toolbarButtons: some ToolbarContent {
        switch page {
        case .commitments:
            ToolbarItem(placement: .primaryAction) {
                ReorderToggle(editMode: editMode)
            }
            ToolbarItem(placement: .primaryAction) {
                plusButton("Define a commitment") {
                    sheetTarget = .defining
                }
            }
        case .happenings:
            // Absent while the happenings are not being kept: nothing could be made.
            if screen.happeningState == .kept {
                ToolbarItem(placement: .primaryAction) {
                    plusButton("New happening") {
                        happeningSheetTarget = .making
                    }
                }
            }
        case .daysAway:
            ToolbarItem(placement: .primaryAction) {
                plusButton("New days away") {
                    // Whatever the screen said about days away ends as the sheet opens.
                    screen.daysAwaySheetEdited()
                    daysAwaySheetStillShown = true
                    sayingDaysAway = true
                }
            }
        }
    }

    private func plusButton(_ label: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Image(systemName: "plus")
        }
        .accessibilityLabel(label)
    }

    /// Each page's own alerts and sheets, on the page whose act they answer. Apart from one
    /// another so the compiler checks each on its own.
    private var commitmentsPresentations: some View {
        list
        .alert(
            "Stop keeping this commitment?",
            isPresented: Binding(
                get: { screen.awaitingConfirmation != nil },
                set: { isPresented in
                    if !isPresented && screen.awaitingConfirmation != nil {
                        screen.cancelStopKeeping()
                    }
                }
            ),
            presenting: screen.awaitingConfirmation
        ) { commitment in
            Button("Stop keeping \(commitment.name)", role: .destructive) {
                screen.confirmStopKeeping()
            }
            Button("Cancel", role: .cancel) {
                screen.cancelStopKeeping()
            }
        }
        .sheet(
            isPresented: Binding(
                get: { screen.awaitingDeletion != nil },
                set: { isPresented in
                    if !isPresented {
                        screen.cancelDeleting()
                    }
                }
            )
        ) {
            if let commitment = screen.awaitingDeletion {
                NavigationStack {
                    Form {
                        Section {
                            TextField(
                                "Name",
                                text: Binding(
                                    get: { screen.nameTypedBack },
                                    set: { screen.nameTypedBack = $0 }
                                ))
                        } header: {
                            Text("Type \"\(commitment.name)\" to delete it for good.")
                        } footer: {
                            if screen.copyPlace?.folderName != nil {
                                Text(
                                    "The copy in Files follows, so it will not hold \(commitment.name) either."
                                )
                            }
                        }
                    }
                    .navigationTitle("Delete \(commitment.name)")
                    .toolbar {
                        ToolbarItem(placement: .cancellationAction) {
                            Button("Cancel") {
                                screen.cancelDeleting()
                            }
                        }
                        ToolbarItem(placement: .confirmationAction) {
                            Button("Delete", role: .destructive) {
                                screen.confirmDeleting()
                            }
                            .disabled(!screen.nameTypedBackMatches)
                        }
                    }
                }
            }
        }
        .sheet(item: $sheetTarget) { target in
            CommitmentSheet(screen: screen, changing: target.commitment)
        }
    }

    private var happeningsPresentations: some View {
        list
        .alert(
            "Stop noting this happening?",
            isPresented: Binding(
                get: { screen.happeningAwaitingStop != nil },
                set: { isPresented in
                    if !isPresented && screen.happeningAwaitingStop != nil {
                        screen.cancelStoppingHappening()
                    }
                }
            ),
            presenting: screen.happeningAwaitingStop
        ) { happening in
            Button("Stop noting \(happening.name)", role: .destructive) {
                screen.confirmStoppingHappening()
            }
            Button("Cancel", role: .cancel) {
                screen.cancelStoppingHappening()
            }
        }
        .sheet(
            isPresented: Binding(
                get: { screen.happeningAwaitingDeletion != nil },
                set: { isPresented in
                    if !isPresented {
                        screen.cancelDeletingHappening()
                    }
                }
            )
        ) {
            if let happening = screen.happeningAwaitingDeletion {
                NavigationStack {
                    Form {
                        Section {
                            TextField(
                                "Name",
                                text: Binding(
                                    get: { screen.happeningNameTypedBack },
                                    set: { screen.happeningNameTypedBack = $0 }
                                ))
                        } header: {
                            Text("Type \"\(happening.name)\" to delete it for good.")
                        } footer: {
                            if let inWords = screen.happeningDeletionInWords {
                                Text(inWords)
                            }
                        }
                    }
                    .navigationTitle("Delete \(happening.name)")
                    .toolbar {
                        ToolbarItem(placement: .cancellationAction) {
                            Button("Cancel") {
                                screen.cancelDeletingHappening()
                            }
                        }
                        ToolbarItem(placement: .confirmationAction) {
                            Button("Delete", role: .destructive) {
                                screen.confirmDeletingHappening()
                            }
                            .disabled(!screen.happeningNameTypedBackMatches)
                        }
                    }
                }
            }
        }
        .sheet(item: $happeningSheetTarget) { target in
            HappeningSheet(screen: screen, renaming: target.happening)
        }
    }

    private var daysAwayPresentations: some View {
        list
        .alert(
            "Remove days away?",
            isPresented: Binding(
                get: { screen.daysAwayAwaitingRemoval != nil },
                set: { isPresented in
                    if !isPresented && screen.daysAwayAwaitingRemoval != nil {
                        screen.cancelRemovingDaysAway()
                    }
                }
            ),
            presenting: screen.daysAwayAwaitingRemoval
        ) { _ in
            Button("Remove", role: .destructive) {
                screen.confirmRemovingDaysAway()
            }
            Button("Cancel", role: .cancel) {
                screen.cancelRemovingDaysAway()
            }
        } message: { daysAway in
            Text("\(daysAway.title), \(daysAway.daysInWords)")
        }
        .sheet(
            isPresented: $sayingDaysAway,
            onDismiss: {
                // The sheet's own refusal ends with it, before the footer may draw again.
                screen.daysAwaySheetClosed()
                daysAwaySheetStillShown = false
            }
        ) {
            DaysAwaySheet(screen: screen, changing: nil)
        }
        .sheet(
            item: $changingDaysAway,
            onDismiss: {
                screen.daysAwaySheetClosed()
                daysAwaySheetStillShown = false
            }
        ) { target in
            DaysAwaySheet(screen: screen, changing: target.daysAway)
        }
    }

    @ViewBuilder private var presented: some View {
        switch page {
        case .commitments: commitmentsPresentations
        case .happenings: happeningsPresentations
        case .daysAway: daysAwayPresentations
        }
    }

    var body: some View {
        // A sheet that goes away does not draw this view again by itself. Closing
        // `CommitmentSheet` needs no read here: a kept change is told to whoever read the lists,
        // by the Kit. The other three stay, not measured without it: `happeningSheetTarget` and
        // `daysAwaySheetStillShown` are what the two footers wait on, and `sayingDaysAway` and
        // `changingDaysAway` complete the list of days away sheets.
        let _ = (happeningSheetTarget, sayingDaysAway, changingDaysAway)
        presented
    }
}

/// The sheet that says days away, and changes days away already said: an optional name, two days,
/// and the commitments to pick from — the kept ones, and, changing, the stopped ones the days away
/// are over under a "Stopped" header. A kept ask dismisses; a refused one stays open over its red
/// caption, everything as typed, a refusal for a record under the row of the commitment it names.
/// Decides nothing — `screen.sayDaysAway` and `screen.changeDaysAway` judge, this draws (ADR-1019).
private struct DaysAwaySheet: View {
    let screen: CommitmentsScreen
    let changing: DaysAway?

    @State private var name: String
    @State private var firstDay: Date
    @State private var lastDay: Date
    @State private var picked: [Commitment]
    @State private var isEdited = false
    @State private var confirmingDiscard = false
    @Environment(\.dismiss) private var dismiss

    init(screen: CommitmentsScreen, changing: DaysAway?) {
        self.screen = screen
        self.changing = changing
        _name = State(initialValue: changing?.name ?? "")
        _firstDay = State(initialValue: date(from: changing?.firstDay ?? screen.dayToKeepFrom))
        _lastDay = State(initialValue: date(from: changing?.lastDay ?? screen.dayToKeepFrom))
        _picked = State(initialValue: changing?.commitments ?? [])
    }

    /// The stopped commitments the days away being changed are over, drawn until Save even when
    /// unticked.
    private var stoppedHere: [Commitment] {
        (changing?.commitments ?? []).filter { screen.stopped.contains($0) }
    }

    private func edited() {
        isEdited = true
        screen.daysAwaySheetEdited()
    }

    private func pickRow(_ commitment: Commitment) -> some View {
        Group {
            Button {
                if let at = picked.firstIndex(of: commitment) {
                    picked.remove(at: at)
                } else {
                    picked.append(commitment)
                }
                edited()
            } label: {
                HStack {
                    Image(
                        systemName: picked.contains(commitment)
                            ? "checkmark.circle.fill" : "circle")
                    commitmentLine(
                        Text(commitment.name), rhythmInWords: commitment.rhythmInWords)
                    Spacer(minLength: 0)
                }
                .contentShape(Rectangle())
                .foregroundStyle(.primary)
            }
            .buttonStyle(.plain)
            if let refusal = screen.daysAwayRefusal, let named = recordRefusalNaming(refusal),
                named == commitment
            {
                refusalText(refusal)
            }
        }
    }

    /// The commitment a record refusal names, whose row it sits under; `nil` for any other refusal.
    private func recordRefusalNaming(_ refusal: CommitmentsScreen.Refusal) -> Commitment? {
        switch refusal {
        case .recordOnDaysAway(let commitment, _), .recordedDayLeftNotDue(let commitment, _):
            return commitment
        default:
            return nil
        }
    }

    /// The refusal that belongs at the foot: every one but a record, which sits under its row.
    private var footRefusal: CommitmentsScreen.Refusal? {
        guard let refusal = screen.daysAwayRefusal else { return nil }
        return recordRefusalNaming(refusal) == nil ? refusal : nil
    }

    var body: some View {
        NavigationStack {
            ScrollViewReader { scroll in
            Form {
                Section {
                    TextField("Name (optional)", text: $name)
                        .onChange(of: name) { _, _ in edited() }
                    DatePicker("First day", selection: $firstDay, displayedComponents: [.date])
                        .onChange(of: firstDay) { _, _ in edited() }
                    DatePicker("Last day", selection: $lastDay, displayedComponents: [.date])
                        .onChange(of: lastDay) { _, _ in edited() }
                }
                Section {
                    ForEach(screen.kept, id: \.self) { commitment in
                        pickRow(commitment)
                    }
                } header: {
                    Text("Commitments to pause")
                }
                if !stoppedHere.isEmpty {
                    Section {
                        ForEach(stoppedHere, id: \.self) { commitment in
                            pickRow(commitment)
                        }
                    } header: {
                        Text("Stopped")
                    }
                }
                // The refusal at the foot, a row of its own with no card so a scroll can
                // reach it: a section footer is not something `scrollTo` can name.
                if let refusal = footRefusal {
                    Section {
                        refusalText(refusal)
                            .id("daysAwayRefusal")
                            .listRowBackground(Color.clear)
                            .listRowInsets(EdgeInsets(top: 0, leading: 16, bottom: 0, trailing: 16))
                    }
                }
            }
            .onChange(of: screen.daysAwayRefusal != nil) { _, shown in
                if shown, footRefusal != nil {
                    withAnimation { scroll.scrollTo("daysAwayRefusal", anchor: .bottom) }
                }
            }
            }
            .interactiveDismissDisabled(changing != nil && isEdited)
            .navigationTitle(changing.map { "Change \($0.title)" } ?? "Days away")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        if changing != nil && isEdited {
                            confirmingDiscard = true
                        } else {
                            dismiss()
                        }
                    }
                    .confirmationDialog("Discard changes?", isPresented: $confirmingDiscard) {
                        Button("Discard", role: .destructive) { dismiss() }
                        Button("Keep editing", role: .cancel) {}
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button(changing == nil ? "Add" : "Save") { save() }
                        .disabled(picked.isEmpty)
                }
            }
        }
        .onDisappear {
            screen.daysAwaySheetClosed()
        }
    }

    private func save() {
        guard let first = calendarDate(from: firstDay), let last = calendarDate(from: lastDay) else {
            return
        }
        // Kept order, as the roster holds them, whatever order they were picked in.
        let over = (screen.kept + stoppedHere).filter { picked.contains($0) }
        let refusal =
            changing.map { screen.changeDaysAway($0, named: name, from: first, through: last, over: over) }
            ?? screen.sayDaysAway(named: name, from: first, through: last, over: over)
        if refusal == nil {
            dismiss()
        }
    }
}

private func calendarDate(from date: Date) -> CalendarDate? {
    let components = Calendar.current.dateComponents([.year, .month, .day], from: date)
    return CalendarDate(year: components.year!, month: components.month!, day: components.day!)
}

/// The one sheet that makes a happening and renames one: a single name field with *Cancel* and
/// *Add* or *Save*. A kept ask dismisses; a refused one stays open over its red caption, the field
/// as typed. Decides nothing — `screen.makeHappening` and `screen.rename` judge, this draws
/// (ADR-1019).
private struct HappeningSheet: View {
    let screen: CommitmentsScreen
    let renaming: Happening?

    @State private var name: String
    @Environment(\.dismiss) private var dismiss

    init(screen: CommitmentsScreen, renaming: Happening?) {
        self.screen = screen
        self.renaming = renaming
        _name = State(initialValue: renaming?.name ?? "")
    }

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("Name", text: $name)
                        .onChange(of: name) { _, _ in screen.happeningNameEdited() }

                    if let refusal = screen.happeningRefusal {
                        happeningRefusalText(refusal)
                    }
                }
            }
            .navigationTitle(renaming.map { "Rename \($0.name)" } ?? "New happening")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button(renaming == nil ? "Add" : "Save") {
                        save()
                    }
                }
            }
        }
        .onDisappear {
            screen.happeningSheetClosed()
        }
    }

    private func save() {
        let refusal =
            if let renaming {
                screen.rename(renaming, to: name)
            } else {
                screen.makeHappening(named: name)
            }

        if refusal == nil {
            dismiss()
        }
    }
}

/// The words a person reads under the happening sheet's name field.
@ViewBuilder
private func happeningRefusalText(_ refusal: CommitmentsScreen.Refusal) -> some View {
    Group {
        switch refusal {
        case .nameAlreadyInUse(let name):
            Text("A happening called \"\(name)\" already exists.")
        case .namesNothing:
            Text("Give it a name.")
        default:
            Text("The happenings could not be read or could not be written.")
        }
    }
    .font(.caption)
    .foregroundStyle(.red)
}

/// One row of the usual amounts card, both fields as typed.
private struct UsualAmountRow: Identifiable {
    let id = UUID()
    var amount: String
    var name: String
}

/// The one sheet that both defines a new commitment and changes one already on either of
/// `screen`'s lists — B-037. Reached by a `+` in `CommitmentsView`'s toolbar for defining, and for
/// changing by the pencil a row's swipe shows there or the pencil on a commitment's page. Its fields start from `screen.whatItIsMadeOf(commitment)` when it
/// is open to change one, and from `screen.dayToKeepFrom` when it is open to define; either way, a
/// refusal leaves every field exactly as it was typed rather than closing the sheet, because a
/// rhythm built control by control is most of the work a refusal would otherwise throw away.
struct CommitmentSheet: View {
    let screen: CommitmentsScreen
    let changing: Commitment?
    let canChangeMoreThanNameAndCategory: Bool
    /// The name the field started from, which the title says: the commitment handed in may have
    /// been read before a rename.
    @State private var startingName: String
    @State private var name: String
    @State private var category: String
    /// Whether the category control is showing the *New…* text field rather than the menu of
    /// categories in use — `chore/reshape-commitment-sheet`. Starts `true` only when the
    /// category this sheet opened with is not one the menu would offer, so its word is still
    /// visible rather than silently dropped.
    @State private var enteringNewCategory: Bool
    @State private var rhythmKind: RhythmKind
    @State private var selectedWeekdays: Set<Weekday>
    @State private var dayOfMonth: Int
    @State private var intervalDays: Int
    @State private var timesPerWeek: Int
    @State private var keptFromDate: Date
    @State private var kindChoice: CommitmentsScreen.KindChoice
    @State private var lowest: String
    @State private var highest: String
    @State private var target: String
    /// The usual amounts card's rows, as typed: an amount and a name, each with an identity of its
    /// own so a row taken away does not move the text of the ones after it.
    @State private var usualAmountRows: [UsualAmountRow]
    /// Whether a person has changed anything since the sheet opened. Set only by the `onChange`
    /// handlers below, which do not fire on the initial population, so an untouched sheet is
    /// never "edited". It guards a stray swipe and makes *Cancel* ask.
    @State private var isEdited = false
    @State private var confirmingDiscard = false
    @Environment(\.dismiss) private var dismiss

    /// `commitment` is `nil` to define a new commitment, and the one to change otherwise. Every
    /// field starts from `screen.whatItIsMadeOf(commitment)` in the second case — the rhythm and
    /// the day kept from included, whether or not `canChangeMoreThanNameAndCategory` then lets a thumb
    /// into them — and from an empty form kept from `screen.dayToKeepFrom` in the first.
    init(screen: CommitmentsScreen, changing commitment: Commitment?) {
        self.screen = screen
        self.changing = commitment

        let madeOf = commitment.flatMap { screen.whatItIsMadeOf($0) }
        canChangeMoreThanNameAndCategory = madeOf?.canChangeMoreThanNameAndCategory ?? true

        _startingName = State(initialValue: madeOf?.name ?? "")
        _name = State(initialValue: madeOf?.name ?? "")
        let initialCategory = madeOf?.category ?? ""
        _category = State(initialValue: initialCategory)
        _enteringNewCategory = State(
            initialValue: !initialCategory.isEmpty
                && !screen.categoriesInUse.contains(initialCategory))
        _keptFromDate = State(initialValue: date(from: madeOf?.keptFrom ?? screen.dayToKeepFrom))
        _usualAmountRows = State(
            initialValue: (madeOf?.usualAmounts ?? []).map {
                UsualAmountRow(amount: "\($0.amount)", name: $0.name ?? "")
            })

        switch madeOf?.rhythm {
        case .weekdays(let weekdays):
            _rhythmKind = State(initialValue: .weekdays)
            _selectedWeekdays = State(initialValue: weekdays)
            _dayOfMonth = State(initialValue: 1)
            _intervalDays = State(initialValue: 1)
            _timesPerWeek = State(initialValue: 1)
        case .dayOfMonth(let day):
            _rhythmKind = State(initialValue: .dayOfMonth)
            _selectedWeekdays = State(initialValue: [])
            _dayOfMonth = State(initialValue: day)
            _intervalDays = State(initialValue: 1)
            _timesPerWeek = State(initialValue: 1)
        case .everyNDays(let days):
            _rhythmKind = State(initialValue: .everyNDays)
            _selectedWeekdays = State(initialValue: [])
            _dayOfMonth = State(initialValue: 1)
            _intervalDays = State(initialValue: days)
            _timesPerWeek = State(initialValue: 1)
        case .weeklyQuota(let timesPerWeek):
            _rhythmKind = State(initialValue: .weeklyQuota)
            _selectedWeekdays = State(initialValue: [])
            _dayOfMonth = State(initialValue: 1)
            _intervalDays = State(initialValue: 1)
            _timesPerWeek = State(initialValue: timesPerWeek)
        case nil:
            _rhythmKind = State(initialValue: .weekdays)
            _selectedWeekdays = State(initialValue: screen.weekdaysToOffer)
            _dayOfMonth = State(initialValue: 1)
            _intervalDays = State(initialValue: 1)
            _timesPerWeek = State(initialValue: 1)
        }

        if let kind = madeOf?.kind {
            // Changing: the picker and the three fields are shown, filled from the kind
            // `whatItIsMadeOf(_:)` says, and never let a thumb in — a kind is set when a
            // commitment is defined and never changes. `design.md` § *The seam*.
            switch kind {
            case .tick:
                _kindChoice = State(initialValue: .tick)
                _lowest = State(initialValue: "")
                _highest = State(initialValue: "")
                _target = State(initialValue: "")
            case .number(let range):
                _kindChoice = State(initialValue: .number)
                _lowest = State(initialValue: range.map { "\($0.lowest)" } ?? "")
                _highest = State(initialValue: range.map { "\($0.highest)" } ?? "")
                _target = State(initialValue: "")
            case .note:
                _kindChoice = State(initialValue: .note)
                _lowest = State(initialValue: "")
                _highest = State(initialValue: "")
                _target = State(initialValue: "")
            case .total(let target):
                _kindChoice = State(initialValue: .total)
                _lowest = State(initialValue: "")
                _highest = State(initialValue: "")
                _target = State(initialValue: "\(target.amount)")
            }
        } else {
            // Defining: the kind offered for a new commitment is always the tick, and the three
            // fields start empty — nothing has been typed into them yet.
            _kindChoice = State(initialValue: screen.kindToOffer)
            _lowest = State(initialValue: "")
            _highest = State(initialValue: "")
            _target = State(initialValue: "")
        }
    }

    /// The refusal `screen.sheetRefusal` is telling under `field`, or `nil` where it is telling
    /// under a different field, telling nothing at all, or `field` names the foot (`nil`) and
    /// `sheetRefusal` is about a named field instead. `design.md` § *The seam*: the sheet draws,
    /// the kit decides.
    private func sheetRefusal(under field: CommitmentsScreen.SheetField?) -> CommitmentsScreen.Refusal?
    {
        guard let sheetRefusal = screen.sheetRefusal, sheetRefusal.field == field else {
            return nil
        }
        return sheetRefusal.refusal
    }

    private func amountBinding(_ id: UUID) -> Binding<String> {
        Binding(
            get: { usualAmountRows.first { $0.id == id }?.amount ?? "" },
            set: { newValue in
                guard let index = usualAmountRows.firstIndex(where: { $0.id == id }),
                    usualAmountRows[index].amount != newValue
                else { return }
                usualAmountRows[index].amount = newValue
                isEdited = true
                screen.sheetFieldEdited(.usualAmounts)
            })
    }

    private func nameBinding(_ id: UUID) -> Binding<String> {
        Binding(
            get: { usualAmountRows.first { $0.id == id }?.name ?? "" },
            set: { newValue in
                guard let index = usualAmountRows.firstIndex(where: { $0.id == id }),
                    usualAmountRows[index].name != newValue
                else { return }
                usualAmountRows[index].name = newValue
                isEdited = true
                screen.sheetFieldEdited(.usualAmounts)
            })
    }

    /// The refusal the screen tells under the usual amounts card that names row `index`, or `nil`.
    private func usualAmountRefusal(under index: Int) -> CommitmentsScreen.Refusal? {
        guard let refusal = sheetRefusal(under: .usualAmounts) else { return nil }
        switch refusal {
        case .usualAmountIsNotAnAmount(let place), .usualAmountAlike(let place),
            .moreThanFiveUsualAmounts(let place):
            return place == index ? refusal : nil
        default:
            return nil
        }
    }

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("Name", text: $name)
                        .onChange(of: name) { _, _ in isEdited = true; screen.sheetFieldEdited(.name) }

                    if let nameRefusal = sheetRefusal(under: .name) {
                        refusalText(nameRefusal)
                    }

                    Picker("Kind", selection: $kindChoice) {
                        ForEach(CommitmentsScreen.KindChoice.allCases, id: \.self) { kind in
                            Text(kindChoiceName(kind)).tag(kind)
                        }
                    }
                    .modifier(SegmentedUnlessLarge())
                    .disabled(changing != nil)
                    .onChange(of: kindChoice) { _, _ in isEdited = true }

                    // Plain `TextField`s bound to `String`: no formatter, and nothing that blocks a
                    // legal character — this screen says "that is not a number" out loud rather
                    // than the shell silently refusing the keystroke. `design.md` § *One reading
                    // of a typed number*. The keyboard is `.numbersAndPunctuation` and not
                    // `.decimalPad` because a range end may be negative and the decimal pad has
                    // no minus; this one has digits, minus, dot and comma, so no legal character
                    // is out of reach and the refusal stays reachable for what is typed anyway.
                    switch kindChoice {
                    case .tick, .note:
                        EmptyView()
                    case .number:
                        HStack {
                            TextField("Lowest", text: $lowest)
                                .keyboardType(.numbersAndPunctuation)
                                .onChange(of: lowest) { _, _ in isEdited = true; screen.sheetFieldEdited(.range) }
                            TextField("Highest", text: $highest)
                                .keyboardType(.numbersAndPunctuation)
                                .onChange(of: highest) { _, _ in isEdited = true; screen.sheetFieldEdited(.range) }
                        }
                        .disabled(!canChangeMoreThanNameAndCategory)
                        // `TextField`, unlike `Picker`/`Toggle`/`Stepper`/`DatePicker` above and
                        // below, does not grey its own text on `.disabled` — say so explicitly,
                        // matching the `Color.primary`/`Color.secondary` pair the category label
                        // already draws in.
                        .foregroundStyle(canChangeMoreThanNameAndCategory ? Color.primary : Color.secondary)

                        if let rangeRefusal = sheetRefusal(under: .range) {
                            refusalText(rangeRefusal)
                        }
                    case .total:
                        TextField("Target", text: $target)
                            .keyboardType(.numbersAndPunctuation)
                            .onChange(of: target) { _, _ in isEdited = true; screen.sheetFieldEdited(.target) }
                            .disabled(!canChangeMoreThanNameAndCategory)
                            .foregroundStyle(canChangeMoreThanNameAndCategory ? Color.primary : Color.secondary)

                        if let targetRefusal = sheetRefusal(under: .target) {
                            refusalText(targetRefusal)
                        }
                    }

                    // The category control, drawn as a row matching `Kind` above rather than the
                    // accent-blue link it used to render as below `Kept from` —
                    // `chore/commitments-layout`. Same `Menu`, same items, same "New…" swap into
                    // the text field; only where it sits and how its label reads changed.
                    if enteringNewCategory {
                        TextField("New category", text: $category)
                            .onChange(of: category) { _, _ in isEdited = true }
                    } else {
                        Menu {
                            ForEach(screen.categoriesInUse, id: \.self) { existing in
                                Button(existing) {
                                    category = existing
                                    isEdited = true
                                }
                            }
                            Button("New…") {
                                category = ""
                                enteringNewCategory = true
                                isEdited = true
                            }
                        } label: {
                            HStack {
                                // `Color.primary`/`Color.secondary`, not the hierarchical
                                // `.primary`/`.secondary` shape styles: a `Menu`'s label sits in
                                // an ambient tint (accentColor) context, so the hierarchical
                                // styles resolve relative to *that* — solid and faded blue,
                                // measured on device — rather than to the system's actual label
                                // colours. The absolute `Color` values are what `Kind` and
                                // `Rhythm` above draw in.
                                Text(category.isEmpty ? "Category (optional)" : category)
                                    .foregroundStyle(Color.primary)
                                Spacer()
                                Image(systemName: "chevron.up.chevron.down")
                                    .foregroundStyle(Color.secondary)
                            }
                        }
                    }
                }

                // The usual amounts, a card of their own under the first, on a total only. Each
                // refusal sits under the row its place names; the rows are sent as typed on Save.
                if kindChoice == .total {
                    Section {
                        ForEach(Array(usualAmountRows.enumerated()), id: \.element.id) { index, row in
                            VStack(alignment: .leading) {
                                HStack {
                                    TextField("Amount", text: amountBinding(row.id))
                                        .keyboardType(.numbersAndPunctuation)
                                        .frame(maxWidth: 90)
                                    TextField("Name", text: nameBinding(row.id))
                                }
                                if let refusal = usualAmountRefusal(under: index) {
                                    refusalText(refusal)
                                }
                            }
                            .swipeActions {
                                Button("Delete", role: .destructive) {
                                    usualAmountRows.removeAll { $0.id == row.id }
                                    isEdited = true
                                    screen.sheetFieldEdited(.usualAmounts)
                                }
                            }
                        }
                        if screen.offersAnotherUsualAmount(after: typedUsualAmounts) {
                            Button("Add usual amount") {
                                usualAmountRows.append(UsualAmountRow(amount: "", name: ""))
                                isEdited = true
                                screen.sheetFieldEdited(.usualAmounts)
                            }
                        }
                    }
                }

                // What a commitment runs on, together: the rhythm, the control it selects, and
                // the day it is kept from — `chore/commitments-layout`. A second `Section` says
                // so without a word; every refusal still sits directly under the field it names
                // (#261), and the foot refusal closes this card.
                Section {
                    Picker("Rhythm", selection: $rhythmKind) {
                        ForEach(RhythmKind.allCases) { kind in
                            Text(kind.segmentName).tag(kind)
                        }
                    }
                    .modifier(SegmentedUnlessLarge())
                    .disabled(!canChangeMoreThanNameAndCategory)
                    .onChange(of: rhythmKind) { _, newValue in
                        isEdited = true
                        screen.sheetFieldEdited(.rhythm)
                        // A rhythm switched onto weekdays with nothing behind its chips starts
                        // from every weekday offered — `design.md` § *The weekdays offered are
                        // their own requirement*. Switching away and back leaves a non-empty set
                        // exactly as it was.
                        if newValue == .weekdays, selectedWeekdays.isEmpty {
                            selectedWeekdays = screen.weekdaysToOffer
                        }
                    }

                    switch rhythmKind {
                    case .weekdays:
                        HStack(spacing: 4) {
                            ForEach(allWeekdays, id: \.self) { weekday in
                                Toggle(
                                    weekdayShortName(weekday),
                                    isOn: Binding(
                                        get: { selectedWeekdays.contains(weekday) },
                                        set: { isOn in
                                            if isOn {
                                                selectedWeekdays.insert(weekday)
                                            } else {
                                                selectedWeekdays.remove(weekday)
                                            }
                                        }
                                    )
                                )
                                .toggleStyle(.button)
                                .fixedSize()
                            }
                        }
                        .controlSize(.small)
                        .disabled(!canChangeMoreThanNameAndCategory)
                        .onChange(of: selectedWeekdays) { _, _ in isEdited = true; screen.sheetFieldEdited(.rhythm) }
                    case .dayOfMonth:
                        Picker("Day", selection: $dayOfMonth) {
                            ForEach(1...31, id: \.self) { day in
                                Text("\(day)").tag(day)
                            }
                        }
                        .pickerStyle(.wheel)
                        .frame(height: 150)
                        .disabled(!canChangeMoreThanNameAndCategory)
                        .onChange(of: dayOfMonth) { _, _ in isEdited = true; screen.sheetFieldEdited(.rhythm) }
                    case .everyNDays:
                        LabeledContent("Every") {
                            HStack {
                                TextField("Days", value: $intervalDays, format: .number)
                                    .keyboardType(.numberPad)
                                    .multilineTextAlignment(.trailing)
                                    .frame(width: 44)
                                    .onChange(of: intervalDays) { _, _ in
                                        isEdited = true
                                        screen.sheetFieldEdited(.rhythm)
                                    }
                                Text("day(s)")
                            }
                        }
                        .disabled(!canChangeMoreThanNameAndCategory)
                    case .weeklyQuota:
                        Stepper("\(timesPerWeek) time(s) a week", value: $timesPerWeek, in: 1...7)
                            .disabled(!canChangeMoreThanNameAndCategory)
                            .onChange(of: timesPerWeek) { _, _ in isEdited = true; screen.sheetFieldEdited(.rhythm) }
                    }

                    if let rhythmRefusal = sheetRefusal(under: .rhythm) {
                        refusalText(rhythmRefusal)
                    }

                    DatePicker("Kept from", selection: $keptFromDate, displayedComponents: [.date])
                        .disabled(!canChangeMoreThanNameAndCategory)
                        .onChange(of: keptFromDate) { _, _ in isEdited = true; screen.sheetFieldEdited(.keptFrom) }

                    if let keptFromRefusal = sheetRefusal(under: .keptFrom) {
                        refusalText(keptFromRefusal)
                    }

                    if let footRefusal = sheetRefusal(under: nil) {
                        refusalText(footRefusal)
                    }
                }
            }
            .interactiveDismissDisabled(isEdited)
            .navigationTitle(changing == nil ? "Define a commitment" : "Change \(startingName)")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        if isEdited {
                            confirmingDiscard = true
                        } else {
                            dismiss()
                        }
                    }
                    .confirmationDialog("Discard changes?", isPresented: $confirmingDiscard) {
                        Button("Discard", role: .destructive) { dismiss() }
                        Button("Keep editing", role: .cancel) {}
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button(changing == nil ? "Add" : "Save") {
                        save()
                    }
                }
            }
        }
        // Every dismiss path — Cancel, a swipe down, and the `dismiss()` a kept save
        // calls below — ends with this sheet disappearing exactly once, so this is the one place
        // that needs to tell the screen the sheet closed. `openspec/specs/commitment/spec.md` §
        // *What a commitments screen tells on its sheet lasts until…*.
        .onDisappear {
            screen.sheetClosed()
        }
    }

    /// The rows of the usual amounts card as typed, blank ones included.
    private var typedUsualAmounts: [CommitmentsScreen.TypedUsualAmount] {
        usualAmountRows.map { .init(amount: $0.amount, name: $0.name) }
    }

    /// The `Rhythm` the form is currently offering, from whichever fields `rhythmKind` selects.
    private var rhythmBeingBuilt: Rhythm {
        switch rhythmKind {
        case .weekdays:
            return .weekdays(selectedWeekdays)
        case .dayOfMonth:
            return .dayOfMonth(dayOfMonth)
        case .everyNDays:
            return .everyNDays(intervalDays)
        case .weeklyQuota:
            return .weeklyQuota(timesPerWeek)
        }
    }

    /// Hands `rhythmBeingBuilt` to `screen.change` where this sheet is open to change a
    /// commitment, and to `screen.define` otherwise, alongside the name typed and the day picked.
    /// A number the calendar will not take is not judged here — the screen refuses it as
    /// `.rhythmOutOfRange` — so the only guard left is the date picker's instant failing to
    /// convert, which a `DatePicker` cannot actually produce. Dismisses on a change kept; stays
    /// open with every field exactly as typed on a refusal, and says why.
    private func save() {
        let components = Calendar.current.dateComponents(
            [.year, .month, .day], from: keptFromDate)
        guard
            let keptFrom = CalendarDate(
                year: components.year!, month: components.month!, day: components.day!)
        else { return }

        let refusal: CommitmentsScreen.Refusal?
        if let commitment = changing {
            // A change never sends the kind picker — set when a commitment is defined, it never
            // changes — but does send the range or the target field beside it, exactly as they
            // are prefilled and, on a kept commitment, taken a thumb to.
            // `openspec/changes/change-range-and-target/design.md` § *The seam*.
            refusal = screen.change(
                commitment, toName: name, on: rhythmBeingBuilt, keptFrom: keptFrom,
                under: category.isEmpty ? nil : category, lowest: lowest, highest: highest,
                target: target, usualAmounts: typedUsualAmounts)
        } else {
            refusal = screen.define(
                name: name, on: rhythmBeingBuilt, keptFrom: keptFrom,
                under: category.isEmpty ? nil : category, kind: kindChoice, lowest: lowest,
                highest: highest, target: target, usualAmounts: typedUsualAmounts)
        }

        if refusal == nil {
            dismiss()
        }
    }
}
