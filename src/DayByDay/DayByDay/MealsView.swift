import SwiftUI
import DayByDayKit

/// The meals a person cooks, pushed from the menu under Lists: those selected under "Selected",
/// then the others, each with a circle in front and its link under its name, a plus for a new one,
/// and on each row a swipe to change it (the pencil) or to delete it (the bin, which asks first).
/// The reorder toggle left of the plus turns reorder mode on: a handle on every row, a drag within
/// its group, and "Move up" and "Move down" for an assistive technology.
/// `add-meal`, `change-or-delete-meal` and `reorder-meals` `design.md` §§ *The shell* and *What
/// the shell draws*. Decides nothing (ADR-1019): the Kit hands the two groups, `mealState`,
/// `refusal` and the meal awaiting deletion, and judges every change.
struct MealsView: View {
    let screen: MealsScreen

    /// The two groups as drawn: a copy of the Kit's, taken afresh a moment after a tap so that the
    /// circle fills before its row moves, and at once after anything else.
    @State private var drawn: Groups
    /// The move waiting for its moment, while one is.
    @State private var moving: Task<Void, Never>?
    @State private var sheetTarget: MealSheetTarget?
    /// True from the plus or the pencil until the sheet's `onDismiss`, which runs after it has slid
    /// away: `sheetTarget` goes nil as the dismissal starts, so the foot of the page waits on this
    /// and never draws a refusal the sheet raised.
    @State private var sheetStillShown = false
    /// The widths of a row's label and of its circle, the same in every row, from which the point an
    /// activation taps is worked out.
    @State private var rowWidth: CGFloat = 0
    @State private var circleWidth: CGFloat = 0
    /// Counts the drops. The list reads it, so that it is drawn again after a drop that changed
    /// nothing it holds: a refused meal then goes back.
    @State private var drops = 0
    @Environment(\.editMode) private var editMode
    @Environment(\.openURL) private var openURL
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    init(screen: MealsScreen) {
        self.screen = screen
        _drawn = State(initialValue: Groups(screen))
    }

    private var isReordering: Bool {
        editMode?.wrappedValue.isEditing == true
    }

    var body: some View {
        // Read here for the reason `drops` gives.
        let _ = drops
        return List {
            switch screen.mealState {
            case .kept:
                meals
            case .notKept:
                Section {
                    VStack(alignment: .leading, spacing: 2) {
                        Text(notKeptSentence)
                        if screen.saysACopyCanBeRestored {
                            Text("A copy can be restored from Settings")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                    }
                }
            case .writtenByALaterVersion:
                Section {
                    Text(
                        "The meals were written by a newer version of DayByDay and must not be deleted."
                    )
                }
            }
        }
        .navigationTitle("Meals")
        .toolbar {
            // Absent while the meals are not kept: nothing could be added.
            if screen.mealState == .kept {
                ToolbarItem(placement: .primaryAction) {
                    ReorderToggle(editMode: editMode)
                }
                ToolbarItem(placement: .primaryAction) {
                    Button {
                        open(.adding)
                    } label: {
                        Image(systemName: "plus")
                    }
                    .accessibilityLabel("New meal")
                }
            }
        }
        .sheet(
            item: $sheetTarget,
            onDismiss: {
                // The sheet's own refusal ends with it, before the footer may draw again.
                screen.sheetClosed()
                sheetStillShown = false
            }
        ) { target in
            MealSheet(screen: screen, changing: target.meal)
        }
        .alert(
            Text(verbatim: "Delete \"\(screen.mealAwaitingDeletion?.name ?? "")\"?"),
            isPresented: Binding(
                get: { screen.mealAwaitingDeletion != nil },
                set: { if !$0 { screen.cancelDeleting() } })
        ) {
            Button("Delete", role: .destructive) {
                screen.confirmDeleting()
            }
            Button("Cancel", role: .cancel) {
                screen.cancelDeleting()
            }
        }
        .onChange(of: Groups(screen)) { _, groups in
            if moving == nil {
                drawn = groups
            }
        }
        // Reorder mode ends as the page is left, by another tab as by the way back.
        .onDisappear { editMode?.wrappedValue = .inactive }
    }

    @ViewBuilder private var meals: some View {
        if drawn.selected.isEmpty && drawn.others.isEmpty {
            Section {
                Text("No meals yet.")
            }
        }
        if !drawn.selected.isEmpty {
            Section {
                rows(of: \.selected)
            } header: {
                Text("Selected")
            } footer: {
                if drawn.others.isEmpty {
                    refusalFooter
                }
            }
        }
        if !drawn.others.isEmpty {
            Section {
                rows(of: \.others)
            } footer: {
                refusalFooter
            }
        }
    }

    /// The rows of one group. They can be dragged in reorder mode only, and only among themselves.
    private func rows(of group: KeyPath<Groups, [Meal]>) -> some View {
        ForEach(drawn[keyPath: group], id: \.identity) { meal in
            row(meal, in: group)
        }
        .onMove(
            perform: isReordering
                ? { sources, offset in
                    // The meal that stood at the drop place as drawn, or the end of the group.
                    let meals = drawn[keyPath: group]
                    guard let source = sources.first, meals.indices.contains(source) else { return }
                    move(meals[source], before: meals.indices.contains(offset) ? meals[offset] : nil)
                } : nil)
    }

    /// What a refused tap is told, under the last card of the page; the sheet tells its own.
    @ViewBuilder private var refusalFooter: some View {
        if !sheetStillShown, let refusal = screen.refusal {
            refusalText(refusal)
        }
    }

    /// One button for the whole row, so that only the characters of the link open it and every
    /// other point selects. To VoiceOver it is one element named for the meal.
    private func row(_ meal: Meal, in group: KeyPath<Groups, [Meal]>) -> some View {
        let isSelected = screen.selected.contains { $0.identity == meal.identity }
        return Button {
            tap(meal)
        } label: {
            HStack {
                Image(systemName: isSelected ? "checkmark.circle.fill" : "circle")
                    .onGeometryChange(for: CGFloat.self, of: \.size.width) { circleWidth = $0 }
                VStack(alignment: .leading, spacing: 2) {
                    Text(meal.name)
                    if let link = meal.link {
                        linkLabel(link, opens: meal.opens)
                    }
                }
                Spacer(minLength: 0)
            }
            .contentShape(Rectangle())
            .foregroundStyle(.primary)
            .onGeometryChange(for: CGFloat.self, of: \.size.width) { rowWidth = $0 }
        }
        .buttonStyle(.plain)
        .accessibilityLabel(meal.name)
        // On the circle, which leads the row and stands at its middle: the point the row would
        // otherwise be activated at can lie on its link.
        .accessibilityActivationPoint(
            UnitPoint(x: rowWidth > 0 ? circleWidth / 2 / rowWidth : 0, y: 0.5))
        .accessibilityActions {
            if let opens = meal.opens {
                Button("Open link") {
                    openURL(opens)
                }
            }
        }
        // No touch of its own in reorder mode: a tap selects nothing and the link stays shut.
        .allowsHitTesting(!isReordering)
        .modifier(
            ReorderingRowElement(isReordering: isReordering, label: Text(meal.name)) {
                moveActions(for: meal, in: group)
            }
        )
        .accessibilityAddTraits(isSelected ? .isSelected : [])
        // The labels stand on the images, which is what VoiceOver's two actions are named by.
        .swipeActions(edge: .leading) {
            Button {
                open(.changing(meal))
            } label: {
                Image(systemName: "pencil")
                    .accessibilityLabel("Edit")
            }
            .tint(.accentColor)
        }
        // Red by its tint and without the destructive role, which would close the list up behind
        // the question before it is answered.
        .swipeActions(edge: .trailing) {
            Button {
                screen.askToDelete(meal)
            } label: {
                Image(systemName: "trash")
                    .accessibilityLabel("Delete")
            }
            .tint(.red)
        }
    }

    /// What an assistive technology moves a row with in reorder mode, in place of a drag: one
    /// place up or down within its group, each only where there is a place to go.
    @ViewBuilder private func moveActions(for meal: Meal, in group: KeyPath<Groups, [Meal]>)
        -> some View
    {
        let meals = drawn[keyPath: group]
        if let index = meals.firstIndex(where: { $0.identity == meal.identity }) {
            if index > 0 {
                Button("Move up") {
                    move(meal, before: meals[index - 1])
                }
            }
            if index + 1 < meals.count {
                Button("Move down") {
                    move(meal, before: index + 2 < meals.count ? meals[index + 2] : nil)
                }
            }
        }
    }

    /// Asks the Kit for the move, then draws the groups at once, over any tap still waiting.
    private func move(_ meal: Meal, before next: Meal?) {
        screen.move(meal, before: next)
        moving?.cancel()
        moving = nil
        drawn = Groups(screen)
        drops += 1
    }

    private func open(_ target: MealSheetTarget) {
        screen.fieldEdited()
        sheetStillShown = true
        sheetTarget = target
    }

    /// The link as one run of text carrying its address, so only its characters open it; plain
    /// words where there is no address to open.
    private func linkLabel(_ link: String, opens: URL?) -> some View {
        var words = AttributedString(link)
        words.link = opens
        return Text(words)
            .font(.subheadline)
            .foregroundStyle(opens == nil ? AnyShapeStyle(.primary) : AnyShapeStyle(.tint))
            .lineLimit(1)
            .truncationMode(.tail)
    }

    /// Asks the Kit at once, by the group the row is drawn in, and moves the row a moment later.
    /// The group is looked up at the tap: a row moved while the page was out of sight may still
    /// hold the action of its old group.
    private func tap(_ meal: Meal) {
        let inSelected = drawn.selected.contains { $0.identity == meal.identity }
        moving?.cancel()
        moving = Task {
            try? await Task.sleep(for: .milliseconds(250))
            guard !Task.isCancelled else { return }
            moving = nil
            if reduceMotion {
                drawn = Groups(screen)
            } else {
                withAnimation(.snappy) {
                    drawn = Groups(screen)
                }
            }
        }
        if inSelected {
            screen.takeBack(meal)
        } else {
            screen.select(meal)
        }
    }
}

/// The Kit's two groups at one moment.
private struct Groups: Equatable {
    let selected: [Meal]
    let others: [Meal]

    @MainActor
    init(_ screen: MealsScreen) {
        selected = screen.selected
        others = screen.others
    }
}

/// What the meal sheet is open for: a new meal, or the one it changes.
private enum MealSheetTarget: Identifiable {
    case adding
    case changing(Meal)

    enum ID: Hashable {
        case adding
        case changing(Meal.Identity)
    }

    var id: ID {
        switch self {
        case .adding: .adding
        case .changing(let meal): .changing(meal.identity)
        }
    }

    var meal: Meal? {
        if case .changing(let meal) = self { meal } else { nil }
    }
}

private struct MealSheet: View {
    let screen: MealsScreen
    /// The meal this sheet changes; nil to add one.
    let changing: Meal?

    @State private var name: String
    @State private var link: String
    @Environment(\.dismiss) private var dismiss

    init(screen: MealsScreen, changing: Meal?) {
        self.screen = screen
        self.changing = changing
        _name = State(initialValue: changing?.name ?? "")
        _link = State(initialValue: changing?.link ?? "")
    }

    private var title: String {
        if let changing { "Change \(changing.name)" } else { "New meal" }
    }

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("Name", text: $name)
                        .onChange(of: name) { _, _ in screen.fieldEdited() }
                    TextField("Link (optional)", text: $link)
                        .keyboardType(.URL)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .onChange(of: link) { _, _ in screen.fieldEdited() }
                    if let refusal = screen.refusal {
                        refusalText(refusal)
                    }
                }
            }
            .navigationTitle(title)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button(changing == nil ? "Add" : "Save") {
                        let refusal =
                            if let changing {
                                screen.change(changing, name: name, link: link)
                            } else {
                                screen.add(name: name, link: link)
                            }
                        if refusal == nil {
                            dismiss()
                        }
                    }
                }
            }
        }
    }
}

private let notKeptSentence = "The meals could not be read or could not be written."

private func refusalText(_ refusal: MealRefusal) -> some View {
    let sentence =
        switch refusal {
        case .namesNothing: "Give it a name."
        case .nameAlreadyInUse(let name): "A meal called \"\(name)\" already exists."
        case .linkIsNotAWebAddress: "That link is not a web address."
        case .notKept: notKeptSentence
        }
    return Text(sentence)
        .font(.caption)
        .foregroundStyle(.red)
}
