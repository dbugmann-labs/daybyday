import DayByDayKit
import SwiftUI

/// Every commitment against one week, and the happenings that came in it: the week's words between
/// two arrows, standing still, and under them three pages side by side — the week before, the week
/// shown and the week after — each its letters and numbers over a scrolling table. Draws what
/// `WeekScreen` hands it and reckons no date and states no rule of its own —
/// `openspec/changes/add-week-screen/design.md` and
/// `openspec/changes/show-happenings-in-the-week/design.md`, § *The shell* and § *What the shell
/// draws* in each.
struct WeekView: View {
    let screen: WeekScreen
    /// Bumped by the tab bar where Week is tapped while it is chosen.
    let tappedAgain: Int
    /// A date in full, as the week strip says it.
    let inFull: (CalendarDate) -> String
    /// Opens a day of the week shown on the day screen.
    let open: (CalendarDate) -> Void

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
    // The column a finger is on, and the column shaded once it has rested there: see
    // `ColumnPress`. `pressGeneration` ends the wait for a finger that has left.
    @State private var pressed: Int?
    @State private var shaded: Int?
    @State private var pressGeneration = 0

    /// One day's column, the letters and numbers above and the marks below.
    private let columnWidth: CGFloat = 34
    private let trailingMargin: CGFloat = 8

    var body: some View {
        VStack(spacing: 0) {
            head
            if screen.recordState != .kept || screen.rosterState != .kept
                || screen.happeningState != .kept || screen.saysACopyCanBeRestored
            {
                StoreLines(
                    recordState: screen.recordState, rosterState: screen.rosterState,
                    saysACopyCanBeRestored: screen.saysACopyCanBeRestored
                ) {
                    HappeningStoreLine(state: screen.happeningState)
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
        .onDisappear {
            release()
            finishSettleNow()
        }
        .onChange(of: screen.week.inWords) { _, _ in release() }
        .onChange(of: scenePhase) { _, phase in
            if phase != .active {
                release()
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
                page(of: screen.previousWeek, shown: false)
                    .frame(width: width)
                    .accessibilityHidden(true)
                    .id("previous-\(shown)")
                page(of: screen.week, shown: true)
                    .frame(width: width)
                    .id("shown-\(shown)")
                page(of: screen.nextWeek, shown: false)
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
    /// resists there and never reveals it. Only the page `shown` takes a finger.
    @ViewBuilder
    private func page(of week: WeekScreen.Week?, shown: Bool) -> some View {
        if let week {
            VStack(spacing: 0) {
                letters(of: week.days, shown: shown)
                Divider()
                ScrollViewReader { reader in
                    ScrollView {
                        table(of: week, shown: shown)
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

    /// The letters over the day numbers. To VoiceOver each day of the page shown is a button
    /// that says its date and opens it; the pages beside say nothing.
    @ViewBuilder
    private func letters(of days: [WeekScreen.Day], shown: Bool) -> some View {
        let drawn = HStack(spacing: 0) {
            Spacer(minLength: 0)
            HStack(spacing: 0) {
                ForEach(Array(days.enumerated()), id: \.offset) { _, day in
                    let head = VStack(spacing: 2) {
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

                    if shown, let date = day.date {
                        head
                            // The whole column is the button, not the digits alone.
                            .contentShape(Rectangle())
                            .accessibilityElement(children: .ignore)
                            .accessibilityLabel(
                                day.isToday ? "\(inFull(date)), today" : inFull(date))
                            .accessibilityAddTraits(.isButton)
                            .accessibilityAction { open(date) }
                    } else {
                        head.accessibilityHidden(true)
                    }
                }
            }
            .padding(.vertical, 4)
            .modifier(TakesAPress(taken: shown, press: press))
        }
        .padding(.trailing, trailingMargin)
        .background { band(under: days, shaded: shown ? shaded : nil) }
        // Seven columns still stand at this size.
        .dynamicTypeSize(...DynamicTypeSize.xxLarge)

        if shown {
            drawn
        } else {
            drawn.accessibilityRepresentation { EmptyView() }
        }
    }

    /// Today's light band, down the column of the day that is today, and over the column under a
    /// resting finger the same, fainter.
    private func band(under days: [WeekScreen.Day], shaded: Int?) -> some View {
        HStack(spacing: 0) {
            Spacer(minLength: 0)
            ForEach(Array(days.enumerated()), id: \.offset) { index, day in
                Rectangle()
                    .fill(day.isToday ? Color.accentColor.opacity(0.12) : Color.clear)
                    .overlay(index == shaded ? Color.accentColor.opacity(0.08) : Color.clear)
                    .frame(width: columnWidth)
            }
        }
        .padding(.trailing, trailingMargin)
        .accessibilityHidden(true)
    }

    // MARK: - A finger on a column

    /// The press on the heads and on each row's marks.
    private var press: ColumnPress {
        ColumnPress(
            columnWidth: columnWidth,
            down: down,
            lifted: { column, opens in
                let date = opens ? column.flatMap(date(of:)) : nil
                release()
                if let date, !sliding {
                    open(date)
                }
            })
    }

    private var sliding: Bool { settling || dragTranslation != 0 }

    private func date(of column: Int) -> CalendarDate? {
        screen.week.days.indices.contains(column) ? screen.week.days[column].date : nil
    }

    /// Takes the finger that came down on `column`, unless a page slides or the day holds no
    /// date; `ColumnPress` has already turned away one that came down while the list moved. The
    /// column is shaded a moment later, so that a swipe or a scroll shows nothing.
    private func down(_ column: Int) -> Bool {
        guard !sliding, date(of: column) != nil else {
            return false
        }
        pressed = column
        pressGeneration += 1
        let generation = pressGeneration
        Task { @MainActor in
            try? await Task.sleep(for: .milliseconds(100))
            if generation == pressGeneration {
                shaded = pressed
            }
        }
        return true
    }

    private func release() {
        pressGeneration += 1
        pressed = nil
        shaded = nil
    }

    // MARK: - The table

    private func table(of week: WeekScreen.Week, shown: Bool) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            // The lines above say why there is no row where a place could not be read.
            if week.groups.isEmpty && week.happenings == nil && screen.recordState == .kept
                && screen.rosterState == .kept
            {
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
                    line(row, of: shown ? week.days : nil)
                }
            }
            if let happenings = week.happenings {
                if !week.groups.isEmpty {
                    Divider()
                }
                heading(happenings.heading)
                    .accessibilityAddTraits(.isHeader)
                // By position, as the rows: a line holds no state a key would carry along.
                ForEach(Array(happenings.lines.enumerated()), id: \.offset) { index, happening in
                    if index > 0 {
                        Divider()
                            .padding(.leading)
                    }
                    line(happening, of: shown ? week.days : nil)
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        // Down the lines alone: a week with none has no column to run down.
        .background {
            if !week.groups.isEmpty || week.happenings != nil {
                band(under: week.days, shaded: shown ? shaded : nil)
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

    /// One commitment's line. `days` are the week's where its marks take a finger, on the page
    /// shown.
    private func line(_ row: WeekScreen.Row, of days: [WeekScreen.Day]?) -> some View {
        line(taking: days != nil) {
            name(of: row)
        } cells: {
            ForEach(Array(row.marks.enumerated()), id: \.offset) { index, mark in
                cell(mark, under: days?[index].date)
            }
        }
    }

    /// One happening's line, as a commitment's.
    private func line(_ happening: WeekScreen.HappeningLine, of days: [WeekScreen.Day]?)
        -> some View
    {
        line(taking: days != nil) {
            name(of: happening)
        } cells: {
            ForEach(Array(happening.marks.enumerated()), id: \.offset) { index, mark in
                cell(mark, under: days?[index].date)
            }
        }
    }

    /// A line: its name, and its seven days beside it — under it where the text is so large that
    /// the two no longer fit on a line.
    private func line(
        taking: Bool, @ViewBuilder name: () -> some View, @ViewBuilder cells: () -> some View
    ) -> some View {
        let layout =
            dynamicTypeSize.isAccessibilitySize
            ? AnyLayout(VStackLayout(alignment: .trailing, spacing: 4))
            : AnyLayout(HStackLayout(spacing: 0))

        return layout {
            name()
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.leading)
                .padding(.trailing, 4)
            HStack(spacing: 0) {
                cells()
            }
            // The row's whole height, where a name of two lines makes it taller than a mark.
            .frame(maxHeight: .infinity)
            .contentShape(Rectangle())
            .modifier(TakesAPress(taken: taking, press: press))
        }
        .padding(.trailing, trailingMargin)
        .padding(.vertical, dynamicTypeSize.isAccessibilitySize ? 6 : 0)
        .frame(minHeight: 38)
    }

    /// The name with a weekly quota's figure small after it.
    private func name(of row: WeekScreen.Row) -> some View {
        name(
            row.name, figure: row.quotaInWords,
            saying: [row.name, row.quotaInWords].compactMap { $0 }.joined(separator: ", "))
    }

    /// A happening's name with how often it came small after it, read aloud in words.
    private func name(of happening: WeekScreen.HappeningLine) -> some View {
        name(
            happening.name, figure: happening.timesInWords,
            saying: "\(happening.name), \(happening.timesReadAloud)")
    }

    /// A name with its figure small after it. No limit of lines: a limit would cut the figure off
    /// a long name.
    private func name(_ name: String, figure: String?, saying label: String) -> some View {
        var text = AttributedString(name)
        if let figure {
            var after = AttributedString(" \(figure)")
            after.font = .footnote
            after.foregroundColor = .secondary
            text.append(after)
        }
        return Text(text)
            .padding(.vertical, 2)
            .accessibilityLabel(label)
    }

    /// One day of a commitment's line, its place kept whether or not anything stands on it.
    private func cell(_ mark: WeekScreen.Mark, under date: CalendarDate?) -> some View {
        let drawn = Group {
            if let dueDayWent = mark.dueDayWent {
                // No outcome is a day still to come.
                OutcomeMark(outcome: mark.outcome, dueDayWent: dueDayWent, size: 14)
                    .opacity(mark.outcome == nil ? 0.5 : 1)
            } else if mark.outcome == .notDue {
                Circle()
                    .fill(Color.secondary.opacity(0.5))
                    .frame(width: 4, height: 4)
            } else {
                OutcomeMark(outcome: mark.outcome, size: 14)
            }
        }
        return day(drawn, saying: mark.inWords, under: date)
    }

    /// One day of a happening's line: nothing where it did not come, its number in the colour of
    /// the page the week stands on.
    private func cell(_ mark: WeekScreen.HappeningMark, under date: CalendarDate?) -> some View {
        day(
            TimesMark(times: mark.times, size: 14, numberColor: Color(.systemBackground)),
            saying: mark.inWords, under: date)
    }

    /// A mark in its day's place. To VoiceOver it says `inWords`, and an action on it opens
    /// `date`, the day it stands under.
    @ViewBuilder
    private func day(_ mark: some View, saying inWords: String?, under date: CalendarDate?)
        -> some View
    {
        let drawn =
            mark
            .frame(width: columnWidth, height: 38)
            .contentShape(Rectangle())

        if let inWords, let date {
            drawn
                .accessibilityElement(children: .ignore)
                .accessibilityLabel(inWords)
                .accessibilityAction { open(date) }
                // Its words stay as they were: it is not called a button.
                .accessibilityRemoveTraits(.isButton)
        } else if let inWords {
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

/// Puts `press` on a view of the page shown, and nothing on the pages beside it. The press is
/// told the view's size: SwiftUI also hands it a finger that came down some way past the edges.
private struct TakesAPress: ViewModifier {
    let taken: Bool
    let press: ColumnPress

    @State private var size = CGSize.zero

    func body(content: Content) -> some View {
        if taken {
            content
                .onGeometryChange(for: CGSize.self, of: \.size) { size = $0 }
                .gesture(press.within(size))
        } else {
            content
        }
    }
}

/// A finger on seven columns side by side: where it came down says the column, and lifting it
/// opens that one. Taken only inside the view it lies on, and not while a list moves under or
/// below it; given up once it has moved 10 pt. UIKit's press recognizer of no duration,
/// beside every other gesture and cancelling none: a button, a tap gesture or a drag of
/// SwiftUI's own either opens a day under a swipe or takes the list's scroll away.
private struct ColumnPress: UIGestureRecognizerRepresentable {
    let columnWidth: CGFloat
    /// The size of the view the press lies on.
    var size = CGSize.zero
    /// The finger came down on this column; answers whether it is taken.
    let down: (Int) -> Bool
    /// The finger left the column it was taken on, `opens` where it was lifted on it.
    let lifted: (_ column: Int?, _ opens: Bool) -> Void

    func within(_ size: CGSize) -> ColumnPress {
        var press = self
        press.size = size
        return press
    }

    final class Coordinator: NSObject, UIGestureRecognizerDelegate {
        /// Where the finger came down, in the window.
        var start = CGPoint.zero
        /// Whether it came down while a list had not come to rest.
        var onAMovingList = false
        var column: Int?

        func gestureRecognizer(
            _ recognizer: UIGestureRecognizer, shouldReceive touch: UITouch
        ) -> Bool {
            start = touch.location(in: nil)
            onAMovingList = touch.window.map { listMoves(in: $0, at: start.x) } ?? false
            return true
        }

        /// Whether a list standing across `x` coasts or scrolls by itself. Asked of the whole
        /// window, for the heads lie outside the list they stand over, and asked afresh of every
        /// finger: nothing is remembered that a missed event could leave standing.
        private func listMoves(in view: UIView, at x: CGFloat) -> Bool {
            if let list = view as? UIScrollView, list.isDecelerating || list.isScrollAnimating {
                let frame = list.convert(list.bounds, to: nil)
                if frame.minX <= x, x < frame.maxX {
                    return true
                }
            }
            return view.subviews.contains { listMoves(in: $0, at: x) }
        }

        func gestureRecognizer(
            _ recognizer: UIGestureRecognizer,
            shouldRecognizeSimultaneouslyWith other: UIGestureRecognizer
        ) -> Bool { true }
    }

    func makeCoordinator(converter: CoordinateSpaceConverter) -> Coordinator { Coordinator() }

    func makeUIGestureRecognizer(context: Context) -> UILongPressGestureRecognizer {
        let recognizer = UILongPressGestureRecognizer()
        recognizer.minimumPressDuration = 0
        recognizer.cancelsTouchesInView = false
        recognizer.delegate = context.coordinator
        return recognizer
    }

    func handleUIGestureRecognizerAction(
        _ recognizer: UILongPressGestureRecognizer, context: Context
    ) {
        let finger = context.coordinator
        let now = recognizer.location(in: nil)
        let moved = hypot(now.x - finger.start.x, now.y - finger.start.y) >= 10
        switch recognizer.state {
        case .began:
            let local = context.converter.localLocation
            let cameDown = CGPoint(
                x: local.x - (now.x - finger.start.x), y: local.y - (now.y - finger.start.y))
            let column = min(Int(cameDown.x / columnWidth), 6)
            if !moved, !finger.onAMovingList,
                CGRect(origin: .zero, size: size).contains(cameDown), down(column)
            {
                finger.column = column
            }
        case .changed:
            if moved, finger.column != nil {
                finger.column = nil
                lifted(nil, false)
            }
        case .ended:
            if let column = finger.column {
                finger.column = nil
                lifted(column, !moved)
            }
        case .cancelled, .failed:
            if finger.column != nil {
                finger.column = nil
                lifted(nil, false)
            }
        default:
            break
        }
    }
}
