import SwiftUI
import DayByDayKit

/// The meals a person cooks, pushed from the menu under Lists: those selected under "Selected",
/// then the others, each with a circle in front and its link under its name, and a plus for a new
/// one. `add-meal` `design.md` §§ *The shell* and *What the shell draws*. Decides nothing
/// (ADR-1019): the Kit hands the two groups, `mealState` and `refusal`.
struct MealsView: View {
    let screen: MealsScreen

    /// The two groups as drawn: a copy of the Kit's, taken afresh a moment after a tap so that the
    /// circle fills before its row moves, and at once after anything else.
    @State private var drawn: Groups
    /// The move waiting for its moment, while one is.
    @State private var moving: Task<Void, Never>?
    @State private var addingMeal = false
    /// True from the plus until the sheet's `onDismiss`, which runs after it has slid away:
    /// `addingMeal` goes false as the dismissal starts, so the foot of the page waits on this
    /// and never draws a refusal the sheet raised.
    @State private var sheetStillShown = false
    /// The widths of a row's label and of its circle, the same in every row, from which the point an
    /// activation taps is worked out.
    @State private var rowWidth: CGFloat = 0
    @State private var circleWidth: CGFloat = 0
    @Environment(\.openURL) private var openURL
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    init(screen: MealsScreen) {
        self.screen = screen
        _drawn = State(initialValue: Groups(screen))
    }

    var body: some View {
        List {
            switch screen.mealState {
            case .kept:
                meals
            case .notKept:
                Section {
                    Text(notKeptSentence)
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
                    Button {
                        screen.fieldEdited()
                        sheetStillShown = true
                        addingMeal = true
                    } label: {
                        Image(systemName: "plus")
                    }
                    .accessibilityLabel("New meal")
                }
            }
        }
        .sheet(
            isPresented: $addingMeal,
            onDismiss: {
                // The sheet's own refusal ends with it, before the footer may draw again.
                screen.sheetClosed()
                sheetStillShown = false
            }
        ) {
            NewMealSheet(screen: screen)
        }
        .onChange(of: Groups(screen)) { _, groups in
            if moving == nil {
                drawn = groups
            }
        }
    }

    @ViewBuilder private var meals: some View {
        if drawn.selected.isEmpty && drawn.others.isEmpty {
            Section {
                Text("No meals yet.")
            }
        }
        if !drawn.selected.isEmpty {
            Section {
                ForEach(drawn.selected, id: \.identity) { meal in
                    row(meal)
                }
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
                ForEach(drawn.others, id: \.identity) { meal in
                    row(meal)
                }
            } footer: {
                refusalFooter
            }
        }
    }

    /// What a refused tap is told, under the last card of the page; the sheet tells its own.
    @ViewBuilder private var refusalFooter: some View {
        if !sheetStillShown, let refusal = screen.refusal {
            refusalText(refusal)
        }
    }

    /// One button for the whole row, so that only the characters of the link open it and every
    /// other point selects. To VoiceOver it is one element named for the meal.
    private func row(_ meal: Meal) -> some View {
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
        .accessibilityAddTraits(isSelected ? .isSelected : [])
        .accessibilityActions {
            if let opens = meal.opens {
                Button("Open link") {
                    openURL(opens)
                }
            }
        }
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

private struct NewMealSheet: View {
    let screen: MealsScreen

    @State private var name = ""
    @State private var link = ""
    @Environment(\.dismiss) private var dismiss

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
            .navigationTitle("New meal")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Add") {
                        if screen.add(name: name, link: link) == nil {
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
