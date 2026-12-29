import DayByDayKit
import SwiftUI

/// Every commitment against one week: the week's words between two arrows, standing still, and
/// under them three pages side by side — the week before, the week shown and the week after —
/// each its letters and numbers over a scrolling table. Draws what `WeekScreen` hands it and
/// reckons no date and states no rule of its own — `openspec/changes/add-week-screen/design.md`
/// § *The shell* and § *What the shell draws*.
struct WeekView: View {
    let screen: WeekScreen
    /// Bumped by the tab bar where Week is tapped while it is chosen.
    let tappedAgain: Int

    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize
    @Environment(\.scenePhase) private var scenePhase

    // The paging, as the day screen's: the pages track the finger, the axis is decided from the
    // first sample and held, and a released page slides the rest of the way before the screen is
    // told to move. `settleGeneration` is bumped by every cancel, so that a slide's completion
    // acts only where nothing has happened to it since.
    @State private var pageWidth: CGFloat = 0
    @State private var dragTranslation: CGFloat = 0
    @State private var lockedDragAxis: Axis?
    @GestureState private var isDragging = false
    @State private var settling = false
    @State private var settleMove: (() -> Void)?
    @State private var settleGeneration = 0
    @State private var scrollsToTop = 0

    /// One day's column, the letters and numbers above and the marks below.
    private let columnWidth: CGFloat = 34
    private let trailingMargin: CGFloat = 8

    var body: some View {
        VStack(spacing: 0) {
            head
            if screen.recordState != .kept || screen.rosterState != .kept
                || screen.saysACopyCanBeRestored
            {
                StoreLines(
                    recordState: screen.recordState, rosterState: screen.rosterState,
                    saysACopyCanBeRestored: screen.saysACopyCanBeRestored
                ) {
                    EmptyView()
                }
                .padding(.horizontal)
                .padding(.bottom, 8)
            }
            pages
        }
        .background(Color(.systemBackground))
        .onChange(of: tappedAgain) { _, _ in
            if screen.nextWeek != nil {
                cancelSettle()
                screen.showPresentWeek()
            } else {
                scrollsToTop += 1
            }
        }
        // A slide's completion is not promised to arrive from a tab or an app left behind.
        .onDisappear { finishSettleNow() }
        .onChange(of: scenePhase) { _, phase in
            if phase != .active {
                finishSettleNow()
                snapBackIfNotSettling()
            }
        }
    }

    // MARK: - The head

    private var head: some View {
        HStack(spacing: 4) {
            arrow(.before)
            Text(screen.week.inWords)
                .font(.headline)
                // One line at every size, shrunk where the words are wider than the room between
                // the arrows: a second line would move the table as a week is paged.
                .lineLimit(1)
                .minimumScaleFactor(0.7)
                .frame(maxWidth: .infinity)
                .accessibilityAddTraits(.isHeader)
            arrow(.after)
        }
        .padding(.horizontal, 4)
        // The words and the arrows beside them stop growing at the first of the large sizes.
        .dynamicTypeSize(...DynamicTypeSize.accessibility1)
    }

    private enum Direction {
        case before
        case after
    }

    private func arrow(_ direction: Direction) -> some View {
        let offered = direction == .before ? screen.previousWeek != nil : screen.nextWeek != nil
        return Button {
            page(direction)
        } label: {
            Image(systemName: direction == .before ? "chevron.left" : "chevron.right")
                .frame(width: 32, height: 44)
                .contentShape(Rectangle())
        }
        .buttonStyle(.borderless)
        .disabled(!offered)
        .opacity(offered ? 1 : 0.5)
        .accessibilityLabel(direction == .before ? "Week before" : "Week after")
    }

    // MARK: - The pages

    private var pages: some View {
        GeometryReader { proxy in
            let width = proxy.size.width
            let shown = screen.week.inWords
            // Each page is keyed by its role and the week shown, so that a move draws all three
            // afresh at the top, while a week returned to keeps its place.
            HStack(spacing: 0) {
                page(of: screen.previousWeek)
                    .frame(width: width)
                    .accessibilityHidden(true)
                    .id("previous-\(shown)")
                page(of: screen.week)
                    .frame(width: width)
                    .id("shown-\(shown)")
                page(of: screen.nextWeek)
                    .frame(width: width)
                    .accessibilityHidden(true)
                    .id("next-\(shown)")
            }
            .offset(x: -width)
            .modifier(PageSlide(x: dragTranslation))
            // Clips the neighbours at the sides and leaves a table free to draw under the tab bar.
            .clipShape(Rectangle().path(in: CGRect(x: 0, y: 0, width: width, height: 8000)))
            .scrollDisabled(lockedDragAxis == .horizontal)
            .simultaneousGesture(swipe)
            .onAppear { pageWidth = width }
            .onChange(of: width) { _, newWidth in pageWidth = newWidth }
            // Also reached by a drag the system cancelled, which never reaches `onEnded`.
            .onChange(of: isDragging) { _, dragging in
                if !dragging {
                    lockedDragAxis = nil
                    snapBackIfNotSettling()
                }
            }
        }
    }

    /// One week's page. `nil` — past where the screen offers a week — draws nothing; the drag
    /// resists there and never reveals it.
    @ViewBuilder
    private func page(of week: WeekScreen.Week?) -> some View {
        if let week {
            VStack(spacing: 0) {
                letters(of: week.days)
                Divider()
                ScrollViewReader { reader in
                    ScrollView {
                        table(of: week)
                            .id("table")
                    }
                    .scrollBounceBehavior(.basedOnSize)
                    .scrollEdgeEffectStyle(.soft, for: .bottom)
                    .onChange(of: scrollsToTop) { _, _ in
                        withAnimation { reader.scrollTo("table", anchor: .top) }
                    }
                }
            }
        } else {
            Color.clear
        }
    }

    /// The letters over the day numbers. Hidden from VoiceOver: each day of a row says its date.
    private func letters(of days: [WeekScreen.Day]) -> some View {
        HStack(spacing: 0) {
            Spacer(minLength: 0)
            ForEach(Array(days.enumerated()), id: \.offset) { _, day in
                VStack(spacing: 2) {
                    Text(day.letter)
                        .font(.caption2)
                        .foregroundStyle(day.isToday ? Color.accentColor : Color.secondary)
                    Text(day.date.map { String($0.day) } ?? " ")
                        .font(.body)
                        .monospacedDigit()
                        .foregroundStyle(day.isToday ? Color.accentColor : Color.primary)
                }
                .lineLimit(1)
                .frame(width: columnWidth)
            }
        }
        .padding(.trailing, trailingMargin)
        .padding(.vertical, 4)
        .background { band(under: days) }
        // Seven columns still stand at this size.
        .dynamicTypeSize(...DynamicTypeSize.xxLarge)
        .accessibilityRepresentation { EmptyView() }
    }

    /// Today's light band, down the column of the day that is today.
    private func band(under days: [WeekScreen.Day]) -> some View {
        HStack(spacing: 0) {
            Spacer(minLength: 0)
            ForEach(Array(days.enumerated()), id: \.offset) { _, day in
                Rectangle()
                    .fill(day.isToday ? Color.accentColor.opacity(0.12) : Color.clear)
                    .frame(width: columnWidth)
            }
        }
        .padding(.trailing, trailingMargin)
        .accessibilityHidden(true)
    }

    // MARK: - The table

    private func table(of week: WeekScreen.Week) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            // The lines above say why there is no row where a place could not be read.
            if week.groups.isEmpty && screen.recordState == .kept && screen.rosterState == .kept {
                Text("No commitments this week.")
                    .foregroundStyle(.secondary)
                    .frame(maxWidth: .infinity)
                    .padding()
            }
            // By position: a row has no identity, and two commitments can share a name.
            ForEach(Array(week.groups.enumerated()), id: \.offset) { index, group in
                if index > 0 {
                    Divider()
                }
                if let category = group.category {
                    heading(category)
                        .accessibilityAddTraits(.isHeader)
                } else if index > 0 {
                    // The room of a heading's line, so that the rows under no category do not
                    // read as part of the group before them.
                    heading(" ")
                        .hidden()
                }
                ForEach(Array(group.rows.enumerated()), id: \.offset) { index, row in
                    if index > 0 {
                        Divider()
                            .padding(.leading)
                    }
                    line(row)
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        // Down the rows alone: a week with none has no column to run down.
        .background {
            if !week.groups.isEmpty {
                band(under: week.days)
            }
        }
    }

    private func heading(_ words: String) -> some View {
        Text(words)
            .font(.footnote.weight(.semibold))
            .foregroundStyle(.secondary)
            .padding(.horizontal)
            .padding(.top, 8)
    }

    /// One commitment's line: its name, and its seven days beside it — under it where the text is
    /// so large that the two no longer fit on a line.
    private func line(_ row: WeekScreen.Row) -> some View {
        let layout =
            dynamicTypeSize.isAccessibilitySize
            ? AnyLayout(VStackLayout(alignment: .trailing, spacing: 4))
            : AnyLayout(HStackLayout(spacing: 0))

        return layout {
            name(of: row)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.leading)
                .padding(.trailing, 4)
            HStack(spacing: 0) {
                ForEach(Array(row.marks.enumerated()), id: \.offset) { _, mark in
                    cell(mark)
                }
            }
        }
        .padding(.trailing, trailingMargin)
        .padding(.vertical, dynamicTypeSize.isAccessibilitySize ? 6 : 0)
        .frame(minHeight: 38)
    }

    /// The name with a weekly quota's figure small after it. No limit of lines: a limit would cut
    /// the figure off a long name.
    private func name(of row: WeekScreen.Row) -> some View {
        var text = AttributedString(row.name)
        if let quota = row.quotaInWords {
            var figure = AttributedString(" \(quota)")
            figure.font = .footnote
            figure.foregroundColor = .secondary
            text.append(figure)
        }
        return Text(text)
            .padding(.vertical, 2)
            .accessibilityLabel([row.name, row.quotaInWords].compactMap { $0 }.joined(separator: ", "))
    }

    /// One day of a line, its place kept whether or not anything stands on it.
    @ViewBuilder
    private func cell(_ mark: WeekScreen.Mark) -> some View {
        let drawn = Group {
            if mark.outcome == .notDue {
                Circle()
                    .fill(Color.secondary.opacity(0.5))
                    .frame(width: 4, height: 4)
            } else {
                OutcomeMark(outcome: mark.outcome, size: 14)
            }
        }
        .frame(width: columnWidth, height: 38)
        .contentShape(Rectangle())

        if let inWords = mark.inWords {
            drawn
                .accessibilityElement(children: .ignore)
                .accessibilityLabel(inWords)
        } else {
            drawn.accessibilityHidden(true)
        }
    }

    // MARK: - Paging

    private var swipe: some Gesture {
        DragGesture(minimumDistance: 10)
            .updating($isDragging) { _, isDragging, _ in
                isDragging = true
            }
            .onChanged { value in
                if lockedDragAxis == nil {
                    // A new drag begins from pages at rest.
                    finishSettleNow()
                    lockedDragAxis =
                        abs(value.translation.width) > abs(value.translation.height)
                        ? .horizontal : .vertical
                }
                guard lockedDragAxis == .horizontal else {
                    return
                }
                if value.translation.width < 0 {
                    dragTranslation = screen.nextWeek == nil ? 0 : value.translation.width
                } else {
                    dragTranslation = screen.previousWeek == nil ? 0 : value.translation.width
                }
            }
            .onEnded { value in
                defer { lockedDragAxis = nil }
                guard lockedDragAxis == .horizontal else {
                    settle(to: 0, then: nil)
                    return
                }

                let width = value.translation.width
                let carries = abs(width) > pageWidth / 3
                if width < 0, screen.nextWeek != nil, carries {
                    settle(to: -pageWidth) { screen.showNextWeek() }
                } else if width > 0, screen.previousWeek != nil, carries {
                    settle(to: pageWidth) { screen.showPreviousWeek() }
                } else {
                    settle(to: 0, then: nil)
                }
            }
    }

    /// An arrow pages as a carried swipe does. A slide still running is landed first, so that two
    /// taps are two weeks.
    private func page(_ direction: Direction) {
        finishSettleNow()
        switch direction {
        case .before:
            guard screen.previousWeek != nil else { return }
            settle(to: pageWidth) { screen.showPreviousWeek() }
        case .after:
            guard screen.nextWeek != nil else { return }
            settle(to: -pageWidth) { screen.showNextWeek() }
        }
    }

    /// Slides to `target` and then makes `move`; at once where motion is reduced.
    private func settle(to target: CGFloat, then move: (() -> Void)?) {
        guard !reduceMotion else {
            dragTranslation = 0
            move?()
            return
        }
        let generation = settleGeneration
        settling = true
        settleMove = move
        withAnimation(.easeOut, completionCriteria: .logicallyComplete) {
            dragTranslation = target
        } completion: {
            guard generation == settleGeneration else {
                return
            }
            settling = false
            settleMove = nil
            dragTranslation = 0
            move?()
        }
    }

    /// Drops the slide in flight without making its move.
    private func cancelSettle() {
        settleGeneration += 1
        settling = false
        settleMove = nil
        var transaction = Transaction()
        transaction.disablesAnimations = true
        withTransaction(transaction) {
            dragTranslation = 0
        }
    }

    /// Lands the slide in flight at once, making its move.
    private func finishSettleNow() {
        guard settling else {
            return
        }
        let move = settleMove
        cancelSettle()
        move?()
    }

    private func snapBackIfNotSettling() {
        guard !settling, dragTranslation != 0 else {
            return
        }
        settle(to: 0, then: nil)
    }
}
