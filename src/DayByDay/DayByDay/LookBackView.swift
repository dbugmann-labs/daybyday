import SwiftUI
import Charts
import UIKit
import DayByDayKit

/// One commitment seen on its own, over everything since the day it is kept from. Reached from a
/// kept or stopped row on `CommitmentsView`, and on the Day tab from a row's menu. Draws `lookBack`'s fields and
/// months in the order it says them and decides nothing — `design.md` § *The shell rides this
/// Story*: the kit already answered every rule a page shows.
///
/// **Layout is Option B of the G7 proposal** (PR #280), amended by the `look-back-layout` shell
/// chore, by `look-back-name-twice`, again by `look-back-at-a-quota`'s Option A (the same table,
/// with week rows added — `design.md` § *What the shell draws*), and now by `look-back-one-title`.
/// The name is drawn once, as the navigation bar's large title, and collapses into the bar on
/// scroll, replacing #290's name-twice — a `.largeTitle` in the body beneath the bar's own. The
/// rhythm is the body's first line, small and secondary under it: #289's arrangement, taken again
/// because a `navigationSubtitle` holds the bar's title inline and centred at rest on iOS 26, on
/// a page that fits and one that scrolls alike, and goes large only after a scroll and back. The
/// dates and the whole are one card of label-and-value rows — "Kept from", "Kept until" where
/// stopped, "The whole" where the look-back says one — wide enough that no date wraps (walk W.3 on
/// PR #280); a commitment still kept draws only the "Kept from" row rather than a "—" that would
/// say nothing. A tick's page has that card and nothing else above its months. The card's outer
/// vertical padding is 6pt, so the edge to a row's text is about the 12pt between two rows.
/// The months are `LookBackMonths`, under the heading "Months" on every page that has any
/// (`add-month-calendar`): below the graph and the average on a number's or a total's, above the
/// notes on a note's. The heading and the month lines carry the same horizontal inset as the
/// card's own inner padding, and so do the sentences an empty page says, so their left edges are
/// one and the fractions share the card's right edge. Still a hand-drawn `ScrollView` rather than
/// the platform `List` the rest of the shell is built from.
/// The whole draws at the dates' size, in monospaced digits. Every card and row draws exactly what `LookBack` hands it — nothing here composes
/// a string of its own, `say-nothing-where-the-rhythm-changed` (#300) having taken the one line
/// that did.
///
/// Holds `screen` and `commitment` rather than an already-formed `LookBack`, so the day-by-day
/// walk `screen.lookBack(at:)` sits behind `body` and runs once per body pass — read into a
/// local at the top of `body` rather than through the computed property at every use — never
/// while `CommitmentsView`'s row is merely constructed, eagerly, on every redraw of every row on
/// both its lists. G7 finding 2 on #272.
///
/// **A number's graph is Option A of the #274 grill** (`design.md` § *What the shell draws*): a
/// segmented picker of four spans above a graph card of the dates card's own fill and radius,
/// drawn with Swift Charts — `design.md` § *The shell rides this Story*. `span` is the shell's own
/// drawing state, crossing no seam: it decides which fixed length of days is in view and where the
/// plot opens, never what the graph says. A page whose look-back says no graph says "No number
/// yet." for a number commitment and "Nothing added yet." for a total, over its months.
///
/// **The values axis is fitted to the days shown** (`fit-the-number-graph`, `design.md` § *The
/// shell*). The graph card is a view of its own, `LookBackGraphCard`, holding everything the
/// scroll moves, so that a scroll never evaluates this view's `body` and walks no day.
struct LookBackView: View {
    let screen: CommitmentsScreen
    let commitment: Commitment
    /// Run once the sheet the pencil opens has closed, for the page's presenter to catch up.
    var sheetClosed: () -> Void = {}

    @State private var isChanging = false
    @State private var span: LookBack.Span = .month
    /// Whether a number's trend is drawn — off on every visit and untouched by a change of span,
    /// `design.md` § *The shell*. The only thing the shell decides about it.
    @State private var showsTrend = false
    /// The day tapped in a month calendar. Held here so that a tap on the page can put it away, and
    /// never read by this `body`, which a tap on a day must not evaluate.
    @State private var tappedDay = TappedDay()

    private var lookBack: LookBack? { screen.lookBack(at: commitment) }

    /// The picker's titles for the Kit's four spans — the only thing the shell keeps of them; the
    /// lengths are `LookBack.Span.lengthInDays`'s. Shell drawing state, not a rule.
    private func title(of span: LookBack.Span) -> String {
        switch span {
        case .month: "Month"
        case .threeMonths: "3 months"
        case .year: "Year"
        case .all: "All"
        }
    }

    var body: some View {
        let lookBack = lookBack
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                if let lookBack {
                    // The rhythm sits directly under the bar's large title, close over the head
                    // card so it reads as the title's subtitle rather than a block of its own — the page
                    // takes no top padding of its own, the bar's large title leaves room enough.
                    VStack(alignment: .leading, spacing: 10) {
                        Text(lookBack.rhythmInWords)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                        headCard(lookBack)
                    }
                    if case .note = commitment.kind {
                        monthsSection(lookBack)
                        noteSection(lookBack)
                    } else {
                        if let graph = lookBack.graph {
                            graphSection(graph)
                        } else if case .number = commitment.kind {
                            emptyWords("No number yet.")
                        } else if case .total = commitment.kind {
                            // No graph card and no picker — `design.md` § *The shell rides this
                            // Story*, grill decisions 7 and 8: the sentence names what a person
                            // does on the day screen, which is add.
                            emptyWords("Nothing added yet.")
                        } else if lookBack.months.isEmpty {
                            emptyWords("Nothing is counted here yet.")
                        }
                        monthsSection(lookBack)
                    }
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding([.horizontal, .bottom])
            .coordinateSpace(.named(LookBackMonths.pageSpace))
        }
        // Any place that takes no tap of its own, the page below its content among them, puts a
        // day's bubble away. What takes one, or keeps the bubble, has its own gesture, which wins.
        .contentShape(Rectangle())
        .onTapGesture { tappedDay.place = nil }
        .background(Color(.systemGroupedBackground))
        .navigationTitle(lookBack?.name ?? "")
        .navigationBarTitleDisplayMode(.large)
        .toolbar {
            if lookBack != nil {
                ToolbarItem(placement: .primaryAction) {
                    Button {
                        isChanging = true
                    } label: {
                        Image(systemName: "pencil")
                    }
                    .accessibilityLabel("Edit")
                }
            }
        }
        .sheet(isPresented: $isChanging, onDismiss: sheetClosed) {
            CommitmentSheet(screen: screen, changing: commitment)
        }
    }

    /// The one card at the head of the page: "Kept from", "Kept until" where the commitment is
    /// no longer kept, and "The whole" where the look-back says one — label left, value right,
    /// wide enough that a date like "15 September 2026" does not wrap. A tick's page has this
    /// card and nothing else above its months.
    @ViewBuilder
    private func headCard(_ lookBack: LookBack) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            dateRow(label: "Kept from", value: lookBack.keptFromInWords)
            if let keptUntilInWords = lookBack.keptUntilInWords {
                Divider()
                dateRow(label: "Kept until", value: keptUntilInWords)
            }
            if let whole = lookBack.whole {
                Divider()
                dateRow(label: "The whole", value: whole, valueFont: .body.monospacedDigit())
            }
            if let declinedInWords = lookBack.declinedInWords {
                Divider()
                dateRow(label: "Declined", value: declinedInWords, valueFont: .body.monospacedDigit())
            }
        }
        .lookBackCard()
    }

    @ViewBuilder
    private func dateRow(label: String, value: String, valueFont: Font = .body) -> some View {
        LookBackDateRow(label: label, value: value, valueFont: valueFont)
    }

    /// The months, drawn by a view of their own so that opening one evaluates this `body` not at
    /// all; nothing where the look-back says none.
    @ViewBuilder
    private func monthsSection(_ lookBack: LookBack) -> some View {
        if !lookBack.months.isEmpty {
            // Over what follows it, so that a day's bubble stands over the notes under the months.
            LookBackMonths(months: lookBack.months, tappedDay: tappedDay)
                .zIndex(1)
        }
    }

    /// A sentence an empty page says, at the left edge of the headings and the cards' text.
    private func emptyWords(_ words: String) -> some View {
        Text(words)
            .padding(.horizontal)
    }

    /// Under a note page's months: `noteCountInWords` as a `.headline`, then one card per note,
    /// newest first — `design.md` § *The shell rides this Story*. Where
    /// `notes` is empty the page says "No note yet." and draws no heading (grill decision 7). The
    /// heading alone is indented; the cards share the dates card's own edges. G7 fix round,
    /// finding 2: an extra `.padding(.horizontal)` on the `LazyVStack` used to indent the cards a
    /// second time, on top of the inset the outer `ScrollView`'s content already carries.
    @ViewBuilder
    private func noteSection(_ lookBack: LookBack) -> some View {
        if lookBack.notes.isEmpty {
            emptyWords("No note yet.")
        } else {
            if let noteCountInWords = lookBack.noteCountInWords {
                Text(noteCountInWords)
                    .font(.headline)
                    .padding(.horizontal)
            }
            LookBackNoteCards(notes: lookBack.notes)
        }
    }

    /// The section under the head card: the row above the graph card, then the graph card, then the
    /// average card where the Kit has an average for the span. The picker of spans shares the row
    /// with the "Trend" toggle (grill decisions 6 and 7 of `look-back-at-a-number`), in button style,
    /// about 80pt wide beside the narrowed picker; the toggle shows only where `graph.trend` is not
    /// empty, so a total's picker keeps the full row.
    /// "Month" is selected on opening (`span`'s default), and every span keeps the plot
    /// scrollable sideways. A change of span leaves the toggle as it was.
    @ViewBuilder
    private func graphSection(_ graph: LookBack.Graph) -> some View {
        HStack {
            Picker("Span", selection: $span) {
                ForEach(LookBack.Span.allCases, id: \.self) { span in
                    Text(title(of: span)).tag(span)
                }
            }
            .pickerStyle(.segmented)

            if !graph.trend.isEmpty {
                Toggle("Trend", isOn: $showsTrend)
                    .toggleStyle(.button)
                    .frame(width: 80)
            }
        }

        // A card of its own for each span, so a change of span shows that span's newest days,
        // fitted to them and with no point picked, wherever the graph was. Writing the new left
        // edge into the old chart does not do it: a chart still gliding drops the write.
        LookBackGraphCard(graph: graph, span: span, showsTrend: showsTrend)
            .id(span)
            // A tap anywhere on the graph's card is the graph's, and leaves a day's bubble.
            .contentShape(Rectangle())
            .onTapGesture {}

        // The average over the picked span, a card of its own under the graph's, drawn only where
        // the Kit says one — `design.md` § *What the shell draws*.
        if let average = graph.averageInWords(over: span) {
            LookBackDateRow(
                label: "Average", value: average, valueFont: .body.monospacedDigit()
            )
            .lookBackCard()
        }
    }
}

/// A note page's cards, newest first. A view of its own because it holds which notes are open and
/// which are cut: a card measured as it scrolls into view, or a tap that opens one, evaluates this
/// `body` and never `LookBackView`'s, which walks every day to form the look-back.
private struct LookBackNoteCards: View {
    let notes: [LookBack.DatedNote]

    // Which notes are open — a set of places in `notes`, empty on every visit (grill decision 10).
    // Shell drawing state, crossing no seam: `design.md` § *The fold is drawn, not said*.
    @State private var openNoteIndices: Set<Int> = []
    // Whether a note is cut, keyed by its place in `notes` — measured by `FoldMeasurer` below at
    // each card's own width and settled once its layout has run, so this starts empty and fills
    // in rather than being computed synchronously. G7 fix round, finding 3.
    @State private var isCutByIndex: [Int: Bool] = [:]

    var body: some View {
        LazyVStack(alignment: .leading, spacing: 12) {
            ForEach(Array(notes.enumerated()), id: \.offset) { index, note in
                noteCard(note, index: index)
            }
        }
    }

    /// One note's card, the dates card's own fill and radius — only a note the shell measures as
    /// cut at this card's own width is a `Button`, and the whole card toggles it (grill decisions
    /// 9 and 15); a note that fits draws the same content with no button behaviour at all, never
    /// merely a disabled one, so nothing reads as tappable that is not. The card's own padding is
    /// part of the label, with `.contentShape(Rectangle())` over it — `ContentView.swift`'s tick
    /// row is the repo's own precedent — so the whole card is the hit target rather than only
    /// where the text glyphs sit. G7 fix round, finding 1: the `Button` used to wrap
    /// `noteCardContent` alone, with the padding and the background applied outside it, so a tap
    /// on the card's own margin fell through to nothing.
    @ViewBuilder
    private func noteCard(_ note: LookBack.DatedNote, index: Int) -> some View {
        let isOpen = openNoteIndices.contains(index)
        let isCut = isCutByIndex[index] ?? false
        let content = noteCardContent(note, isOpen: isOpen)
            .background(
                FoldMeasurer(text: note.text) { measuredIsCut in
                    if isCutByIndex[index] != measuredIsCut {
                        isCutByIndex[index] = measuredIsCut
                    }
                }
            )

        Group {
            if isCut {
                Button {
                    withAnimation {
                        if isOpen {
                            openNoteIndices.remove(index)
                        } else {
                            openNoteIndices.insert(index)
                        }
                    }
                } label: {
                    content
                        .padding()
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
            } else {
                content
                    .padding()
                    // Nothing to open, and a tap on a note card leaves a day's bubble all the same.
                    .contentShape(Rectangle())
                    .onTapGesture {}
            }
        }
        .background(Color(.secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 12))
    }

    /// A note card's own content: the day in `.caption` semibold, not uppercased, and the text
    /// beneath it — folded to two lines with a tail ellipsis, or unlimited and open, line breaks
    /// as written either way. `design.md` § *The shell rides this Story*.
    @ViewBuilder
    private func noteCardContent(_ note: LookBack.DatedNote, isOpen: Bool) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(note.dayInWords)
                .font(.caption)
                .fontWeight(.semibold)
            Text(note.text)
                .multilineTextAlignment(.leading)
                .lineLimit(isOpen ? nil : 2)
                .truncationMode(.tail)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

/// The graph card of a number's or a total's page, a view of its own so that what changes under a
/// reader's hand is state here and not on the page: the days shown once the graph is still, a
/// tapped point, the places of the labels. A change to any of them evaluates this `body` and never
/// `LookBackView`'s, which walks every day to form the look-back. A scroll in motion evaluates
/// neither: its position is held unobserved, in `ScrollEdge`. `fit-the-number-graph`, `design.md`
/// § *The shell*.
///
/// **The days shown** are the scroll's left edge to the nearest whole day and as many as the
/// span's `lengthInDays`, or every day under All. They are taken on opening and when the scroll
/// phase returns to `idle`, and `LookBack.Graph.bounds(over:)` says the two ends of the values
/// axis for them. The page makes a new card for each span, so `span` never changes under one.
private struct LookBackGraphCard: View {
    let graph: LookBack.Graph
    let span: LookBack.Span
    let showsTrend: Bool

    /// Everything the lane could be asked to say at either end, on any days: the bounds of a run
    /// before the first day, which holds no point, and on a number's graph every point's value.
    private let valueWords: Set<String>

    /// Where the graph is scrolled to, written by the chart at each step of a scroll and read
    /// only when the graph is still.
    @State private var scrollEdge: ScrollEdge
    /// The first of the days shown, moved only when the graph is still.
    @State private var shownFrom: Int
    // Where the two values-axis labels, and each distinct target's own, sit in the lane beside
    // the chart — read once from the chart's own `ChartProxy` inside `body` and cached
    // here, since the lane is a sibling view of the `Chart` with no access to the proxy itself.
    // Third G7 round, finding 3; `targetLabels` joined them on the owner's later request that
    // every target's number sit in this lane the same way, in place of a label per stretch drawn
    // on the plot itself.
    @State private var lowestLabelY: CGFloat?
    @State private var highestLabelY: CGFloat?
    @State private var targetLabels: [TargetLabel] = []
    // The card's own rendered width, read once the same way — fourth G7 round, finding E: the
    // values-axis lane is clamped to a fraction of this rather than left free to swallow the
    // plot down to a sliver on an extreme value.
    @State private var cardWidth: CGFloat?
    // How far the plot's own bottom edge sits above the chart's fixed 220pt frame — 0 here,
    // architecturally: neither axis draws a value label that would reserve room below the plot,
    // so the chart's own frame and its plot area share one bottom edge. Read off the chart's own
    // geometry in `updateValueLabelPositions(...)` rather than assumed, in case that ever stops
    // holding, but — unlike the dates-axis label's own offset and rendered height, below — it
    // does not depend on text size, so it alone is what the card's bottom padding caches. G7
    // second fix round, finding 1a: caching the *whole* padding, offset and height included,
    // left it stale through a Dynamic Type change made while this view stayed on screen, since
    // neither of `updateValueLabelPositions`'s own triggers — the chart's geometry, and whether
    // its plot frame has resolved — moves on that change; the label's own font does, immediately,
    // because `.font(.caption2)` reads it inline on every redraw. The offset and the measured
    // height join this at the padding's own call site instead, read inline the same way, so nothing
    // needs a new trigger to keep them current.
    @State private var plotBottomInset: CGFloat = 0
    // The day of the point a tap picked, whose value draws in a callout above it — shell drawing
    // state, crossing no seam: the point already says its value in words, the graph only never
    // showed it. Cleared by a second tap on the same point or a tap away from every point; a
    // change of span makes a new card, with none picked.
    @State private var selectedDay: Int?
    @State private var labelWidths = LabelWidths()
    // Read so that a change of text size with the page open runs `body` again: nothing else here
    // moves on it, and the lane would keep its old width until the graph was next scrolled.
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize

    init(graph: LookBack.Graph, span: LookBack.Span, showsTrend: Bool) {
        self.graph = graph
        self.span = span
        self.showsTrend = showsTrend

        let noPoint = graph.bounds(over: -1 ... -1)
        var words: Set<String> = [noPoint.lowestInWords, noPoint.highestInWords]
        // A total's point says "150 of 120", which the lane never does.
        if graph.targetRule.isEmpty {
            words.formUnion(graph.points.map(\.inWords))
        }
        valueWords = words

        let opening = Window(dayCount: graph.days.count, span: span).openingPosition
        _scrollEdge = State(initialValue: ScrollEdge(opening))
        _shownFrom = State(initialValue: Int(opening.rounded()))
    }

    private var shownDays: ClosedRange<Int> {
        guard let length = span.lengthInDays else {
            return 0 ... max(graph.days.count - 1, 0)
        }
        return shownFrom ... shownFrom + length - 1
    }

    /// The dates axis under a span: how much of it is in view, where it begins and ends, and the
    /// left edge that puts the newest day at the plot's right.
    private struct Window {
        let visibleSpan: Double
        let domainStart: Double
        let domainEnd: Double
        let openingPosition: Double

        /// The days the dates axis labels under Month and 3 months: the three at the sixths of
        /// the opening window, a third of it apart, carried on at that distance back to the
        /// first day, oldest first. Only those on the graph — a history shorter than the window
        /// leaves the rest as blank space — and its newest day where none is, as a one-day
        /// history under Month has it. `design.md` § *The dates follow the graph*.
        var labelledDays: [Int] {
            let third = visibleSpan / 3
            var days: [Int] = []
            var step = 2.0
            while true {
                let day = Int((openingPosition + third * (step + 0.5)).rounded())
                guard day >= 0 else { break }
                if day <= Int(domainEnd) {
                    days.append(day)
                }
                step -= 1
            }
            return days.isEmpty ? [Int(domainEnd)] : days.reversed()
        }

        init(dayCount: Int, span: LookBack.Span) {
            let visibleDayCount = span.lengthInDays ?? dayCount
            // A day is a point, not a bar: showing `visibleDayCount` of them is a continuous
            // domain span one unit narrower than the count itself (day 0 through day 30 is 31
            // points over a span of 30). `chartXVisibleDomain(length:)` takes that span, not the
            // count — passing the count left the window one unit wider than its own content,
            // which is what the trailing gap after the newest day actually was. Floored at 1, not
            // 0: "All" derives `visibleDayCount` from the history itself, and a history of exactly
            // one real day would otherwise hand both `chartXVisibleDomain` and `chartXScale` a
            // zero-width span — the same defect the values axis has just been widened against, on
            // the other axis.
            visibleSpan = Double(max(visibleDayCount - 1, 1))
            // The last real day sits at `domainEnd`; for it to draw flush at the plot's own right
            // edge on opening, the visible window's own right edge must land exactly there too —
            // `openingPosition + visibleSpan == domainEnd`. A history shorter than the span's own
            // length has nowhere to scroll to, so the domain's start is widened to the span's own
            // length the same way, rather than leaving the trace anchored at the oldest day.
            domainEnd = Double(max(dayCount - 1, 0))
            openingPosition = domainEnd - visibleSpan
            domainStart = min(openingPosition, 0)
        }
    }

    /// The graph card: the trace through `graph.points` in the label colour (never the accent,
    /// ADR-1045), the two bounds on a values axis pinned in a lane at the left, and a dates axis
    /// off `graph.days` and `graph.months` — `design.md` § *What the shell draws*.
    /// `chartXVisibleDomain(length:)` holds `span`'s fixed length of days in the width, and the
    /// plot opens at the newest end, so the trace runs off the left edge and stops flush at the
    /// right (grill decision 8). The two bounds are the Kit's for the days shown.
    var body: some View {
        let bounds = graph.bounds(over: shownDays)
        let rawLowest = (bounds.lowest as NSDecimalNumber).doubleValue
        let rawHighest = (bounds.highest as NSDecimalNumber).doubleValue
        // Values all alike on the days shown, or a range with equal ends, answer the same
        // value for both bounds — a zero-width `chartYScale` domain, which draws nothing and
        // stacks the two axis labels on each other. Widened here only for the plotted scale and
        // the axis ticks' own positions; `bounds.lowestInWords`/`highestInWords`, what each
        // label says, are untouched.
        let isDegenerate = rawHighest == rawLowest
        let yPadding = isDegenerate ? max(abs(rawLowest), 1) * 0.1 : 0
        let lowest = rawLowest - yPadding
        let highest = rawHighest + yPadding
        let window = Window(dayCount: graph.days.count, span: span)
        let visibleSpan = window.visibleSpan
        let showsMonths = span == .year || span == .all
        let domainEnd = window.domainEnd
        let openingPosition = window.openingPosition
        let domainStart = window.domainStart
        // The labelled days of Month and 3 months, each with a gridline; Year and All label
        // their months instead.
        let dayTickValues = showsMonths ? [] : window.labelledDays
        // The values-axis lane's own width: wide enough for the widest value any day of the graph
        // could put at either end, so a scroll that changes what the two labels say moves neither
        // the plot nor the days under it — plus the same 16pt inset the dates card's own labels
        // sit at. A column beside the chart rather than an inset *inside* it, so the chart's own
        // plot begins only after this lane and nothing drawn on it — gridline, trace or a lone
        // point's own symbol — can pass beneath a value label (`design.md` § *What the shell
        // draws*: "pinned in a lane at the left; it does not scroll"). A `chartPlotStyle` leading
        // pad was tried first for this and reverted (finding 3, third G7 round): narrowing the
        // plot area from *inside* the chart, rather than giving the chart itself less width,
        // clipped a lone point's own symbol out entirely on a one-day history.
        //
        // Clamped to 30% of the card's own width, finding E, fourth round: the bounds' words
        // come from `TypedNumber.read`, which hands back a thirty-eight-digit
        // whole plainly (`design.md` § *Context*) — unclamped, that reads as roughly two thirds of
        // a phone-width card, leaving the plot a sliver. `cardWidth` is read the same way the
        // label positions are, below, and stands unclamped for the one frame before it is known.
        // `targetLabels`' own widths join the two bounds' here now that a target's number draws
        // in this lane too, rather than on the plot.
        let _ = dynamicTypeSize
        let unclampedLaneWidth =
            max(
                valueWords.map { labelWidths.width(of: $0) }.max() ?? 0,
                targetLabels.map { labelWidths.width(of: $0.inWords) }.max() ?? 0
            ) + 16
        let valueLabelLaneWidth =
            cardWidth.map { min(unclampedLaneWidth, max($0 * 0.3, 60)) } ?? unclampedLaneWidth
        // The space left for a label's own ink once the lane's fixed 16pt inset is spent — finding
        // A, fourth round: centring each label in the lane split that inset 8/8, reading short of
        // the dates card's own 16pt, and let the two bounds' ink land on different edges depending
        // on which read wider. Trailing-aligned in this width instead, both labels' ink now meets
        // the same edge — the axis, `design.md` § *What the shell draws* draws them against it —
        // with the inset never less than 16pt regardless of which bound is the narrower string.
        // `.lineLimit(1)` in place of `.fixedSize()` is what lets a label wider than the clamped
        // lane truncate rather than overflow it.
        let valueLabelContentWidth = max(valueLabelLaneWidth - 16, 0)

        HStack(alignment: .top, spacing: 8) {
            ZStack(alignment: .topLeading) {
                if let lowestLabelY {
                    Text(bounds.lowestInWords)
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
                        .frame(width: valueLabelContentWidth, alignment: .trailing)
                        .position(x: 16 + valueLabelContentWidth / 2, y: lowestLabelY)
                }
                if let highestLabelY {
                    Text(bounds.highestInWords)
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
                        .frame(width: valueLabelContentWidth, alignment: .trailing)
                        .position(x: 16 + valueLabelContentWidth / 2, y: highestLabelY)
                }
                // A total's target rule used to say each stretch's own number on the plot itself,
                // at its `through`; the owner asked for it to read like the two bounds instead
                // — one label per distinct target, in this lane, at the target's own y rather
                // than the stretch's x. `resolvedTargetLabels(...)` has already dropped a target
                // equal to a bound or too close to another kept label, so every one of these draws.
                ForEach(targetLabels) { label in
                    Text(label.inWords)
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
                        .frame(width: valueLabelContentWidth, alignment: .trailing)
                        .position(x: 16 + valueLabelContentWidth / 2, y: label.y)
                }
            }
            .frame(width: valueLabelLaneWidth, height: 220)

            Chart {
                ForEach(graph.points, id: \.day) { point in
                    // `.symbol(.circle)` marks every point along the trace — without it a
                    // `LineMark` draws only the segments between points, so a graph of exactly
                    // one point, with no segment to stroke, drew nothing at all. A number's point
                    // draws exactly as it did — `design.md` § *The shell rides this Story*.
                    LineMark(
                        x: .value("Day", point.day),
                        y: .value("Value", (point.value as NSDecimalNumber).doubleValue),
                        series: .value("Series", "trace")
                    )
                    .foregroundStyle(Color.secondary)
                    .symbol(.circle)
                    .symbolSize(20)
                }

                // The trend, over the trace and never joined to it: its own `series:`, the label
                // colour, no dots — `design.md` § *The shell*. Drawn from `graph.trend` as it
                // comes; the tap below still reads `graph.points` alone.
                if showsTrend {
                    ForEach(graph.trend, id: \.day) { point in
                        LineMark(
                            x: .value("Day", point.day),
                            y: .value("Trend", (point.value as NSDecimalNumber).doubleValue),
                            series: .value("Series", "trend")
                        )
                        .foregroundStyle(Color.primary)
                        .lineStyle(StrokeStyle(lineWidth: 2.5))
                    }
                }

                // A total's kept point is ringed, its dot in the label colour rather than the
                // secondary colour every other dot draws in — a solid fill laid over the shipped
                // dot to recolour it, plus the ring around it, both in `Color.primary`, so a
                // not-kept point stays exactly the secondary dot above with no ring.
                // `design.md` § *What the shell draws*.
                ForEach(graph.points.filter { $0.isKept == true }, id: \.day) { point in
                    PointMark(
                        x: .value("Day", point.day),
                        y: .value("Value", (point.value as NSDecimalNumber).doubleValue)
                    )
                    .symbol {
                        ZStack {
                            Circle()
                                .fill(Color.primary)
                                .frame(width: 6, height: 6)
                            Circle()
                                .strokeBorder(Color.primary, lineWidth: 1.5)
                                .frame(width: 10, height: 10)
                        }
                    }
                }

                // The target rule: one dashed secondary segment per stretch, from half a day
                // before `from` through half a day past `through` at its own `target`, with no
                // riser between two — each stretch its own `series`, so Swift Charts never joins
                // one stretch's end to the next one's start. The half-day extension on both ends
                // is what gives a one-day stretch (`from == through`, a target changed today
                // through the edit sheet) a segment with real width to draw rather than the
                // zero-length line two marks at the same point make; it also meets the next
                // stretch's own half-day extension exactly at their shared boundary, so every day
                // of the graph carries its target's rule with nothing left between two stretches.
                // `design.md` § *The rule is stretches, not a target per day*. The oldest
                // stretch's own start is widened further still, to `domainStart` where that
                // reaches further left than its own half-day mark — a history shorter than the
                // visible window otherwise left the rule starting only at the first real day,
                // with the empty part of the plot before it bare, on the owner's request that the
                // dashed rule reach the plot's own left edge the way the trace already does.
                // The tapped point's marker: a thin vertical rule through its day, under the
                // callout the overlay draws above the point.
                if let selectedDay, graph.points.contains(where: { $0.day == selectedDay }) {
                    RuleMark(x: .value("Day", selectedDay))
                        .foregroundStyle(Color.secondary.opacity(0.5))
                        .lineStyle(StrokeStyle(lineWidth: 1))
                }

                ForEach(Array(graph.targetRule.enumerated()), id: \.offset) { index, stretch in
                    let target = (stretch.target as NSDecimalNumber).doubleValue
                    let startX =
                        index == 0
                        ? min(Double(stretch.from) - 0.5, domainStart)
                        : Double(stretch.from) - 0.5
                    LineMark(
                        x: .value("Day", startX), y: .value("Target", target),
                        series: .value("Stretch", index)
                    )
                    .foregroundStyle(Color.secondary)
                    .lineStyle(StrokeStyle(lineWidth: 1, dash: [4, 3]))
                    LineMark(
                        x: .value("Day", Double(stretch.through) + 0.5),
                        y: .value("Target", target),
                        series: .value("Stretch", index)
                    )
                    .foregroundStyle(Color.secondary)
                    .lineStyle(StrokeStyle(lineWidth: 1, dash: [4, 3]))
                }
            }
            // 6pt of padding holds a dot, or a total's ring, drawn at either end of the axis
            // whole.
            .chartYScale(domain: lowest...highest, range: .plotDimension(padding: 6))
            // A Chart does not clip to its values axis, and a number's trace and trend run to
            // values off screen, outside the bounds of the days shown. A total's graph holds
            // every value it draws and is left as it was.
            .chartPlotStyle { plot in
                if graph.targetRule.isEmpty {
                    plot.clipped()
                } else {
                    plot
                }
            }
            .chartYAxis {
                // Gridlines only — the values themselves draw in the lane beside the chart.
                AxisMarks(position: .leading, values: [lowest, highest]) { _ in
                    AxisGridLine()
                }
            }
            .chartXAxis {
                AxisMarks(values: showsMonths ? graph.months.map(\.day) : dayTickValues) { _ in
                    AxisGridLine()
                }
            }
            // `range: .plotDimension(padding:)` — Swift Charts otherwise reserves a percentage of
            // the plot's own width as padding around whatever domain is given, on both ends,
            // which is what kept the newest real day short of the plot's own right edge. Zero
            // padding in turn clips a point's own symbol in half where it sits exactly on the
            // domain's edge, which the newest real day always does — 4pt is enough to hold the
            // whole symbol (`.symbolSize(20)`'s own diameter is about 5pt) clear of that edge
            // without reading as a gap the way the default percentage-based padding did.
            .chartXScale(domain: domainStart...domainEnd, range: .plotDimension(padding: 4))
            .chartScrollableAxes(.horizontal)
            .chartXVisibleDomain(length: visibleSpan)
            .chartScrollPosition(
                x: Binding(get: { scrollEdge.x }, set: { scrollEdge.x = $0 })
            )
            // The days shown are taken once the graph is still, and never from the position as it
            // moves: the bounds stay put under the finger and through a fling, then animate to
            // the new ones.
            .onScrollPhaseChange { _, phase in
                guard phase == .idle else { return }
                withAnimation {
                    shownFrom = Int(scrollEdge.x.rounded())
                }
            }
            // A tap picks the point nearest it across the dates axis, within a fingertip's
            // reach; a tap on the picked point again, or away from every point, clears it. A tap
            // rather than `chartXSelection`'s own gesture, which on a horizontally scrollable
            // chart waits for a long press.
            //
            // The location a `chartGesture` hands over is already in the plot's own space — the
            // scroll offset is in it — so it is compared with `proxy.position(forX:)` as it
            // stands. Taking the plot's leading edge off it, as this once did from a cached
            // `geometry[plotFrame].minX`, counted the offset twice and picked a point to the right
            // of the one tapped by the whole offset — about 150pt at the newest end, where the
            // chart opens.
            .chartGesture { proxy in
                SpatialTapGesture().onEnded { value in
                    let tapX = value.location.x
                    let nearest = graph.points
                        .compactMap { point -> (day: Int, distance: CGFloat)? in
                            guard let x = proxy.position(forX: point.day) else { return nil }
                            return (point.day, abs(x - tapX))
                        }
                        .min { $0.distance < $1.distance }
                    guard let nearest, nearest.distance <= 22, nearest.day != selectedDay else {
                        selectedDay = nil
                        return
                    }
                    selectedDay = nearest.day
                }
            }
            // The dates-axis labels and the era label are drawn here rather than as each
            // `AxisMark`'s own `AxisValueLabel` or a `RuleMark`'s `.annotation`: both were
            // measured to either clip a label the card's own edge sits under or distort the
            // chart's own x-scale when a label ran wide. `labelWidths` reads each
            // label's own rendered size rather than estimating it from its character count, since
            // nothing here otherwise stops one sliding past the card. Their `trailingInset`
            // matches the dates card's own inset, so a label sitting near the newest day — which
            // the trace itself still runs flush to, finding 5 — reads inset from the card's edge
            // rather than touching it. The values-axis labels, and now every target's own number,
            // draw in the lane beside the chart instead, since none of them have an x-position to
            // read off this proxy that would mean anything — only their own fixed y-position,
            // cached in state below and read by the lane.
            //
            // The overlay is drawn again at each step of a scroll, though this card's `body` is
            // not run: `plotFrame` is then the whole record, sliding, and the overlay's own width
            // is what is on screen. So the dates are placed from those two, with no state of
            // their own.
            //
            // Charts' own axes were tried again on 2026-09-28 (`look-back-one-title`) and not
            // taken. `AxisValueLabel(collisionResolution: .greedy)` on the days that hold a point
            // dropped the newest day's label and still clipped one mid-swipe at the plot's right
            // edge; `anchor: .topTrailing`, and a 16pt trailing `chartPlotStyle` padding, only
            // moved the clip to the left edge; a native leading values axis squeezed the plot as
            // the lane does, and cut the leading date under a wide bound. Under Year and All it
            // read better — four months where this says one — but taking that for one axis
            // would leave two placement schemes on one card, so it stays hand-placed.
            .chartOverlay { proxy in
                GeometryReader { geometry in
                    Color.clear
                        .onAppear {
                            updateValueLabelPositions(
                                proxy: proxy, geometry: geometry, lowest: lowest, highest: highest,
                                bounds: bounds)
                        }
                        .onChange(of: geometry.size) { _, _ in
                            updateValueLabelPositions(
                                proxy: proxy, geometry: geometry, lowest: lowest, highest: highest,
                                bounds: bounds)
                        }
                        // Finding D, fourth round: `proxy.plotFrame` read `nil` at `onAppear` on
                        // occasion, and `geometry.size` never changing again afterwards left the
                        // two values labels undrawn for good — neither event was ever going to
                        // fire a retry. `plotFrame` resolving from `nil` to a real rect between
                        // one render of this overlay and the next *is* a change this view goes
                        // through, so it is what this retries on instead.
                        .onChange(of: proxy.plotFrame != nil) { _, resolved in
                            guard resolved else { return }
                            updateValueLabelPositions(
                                proxy: proxy, geometry: geometry, lowest: lowest, highest: highest,
                                bounds: bounds)
                        }
                    if let plotFrame = proxy.plotFrame {
                        let frame = geometry[plotFrame]
                        // Finding B, fourth round: `Self.clampedCenterX` alone only keeps a label
                        // inside the card's own edges, not clear of its neighbour. Months go
                        // through `Self.degapped`, which compares each candidate's own
                        // `naturalX`, fifth round, so the trailing clamp cannot manufacture a
                        // collision between two that do not touch at their own positions. The
                        // days of Month and 3 months are placed by `dayLabels(...)`.
                        if showsMonths {
                            let candidates = graph.months.compactMap { month -> XAxisTick? in
                                guard let x = proxy.position(forX: month.day) else { return nil }
                                let width = labelWidths.width(of: month.inWords)
                                let naturalX = frame.minX + x
                                return XAxisTick(
                                    day: month.day, text: month.inWords,
                                    naturalX: naturalX,
                                    x: Self.clampedCenterX(
                                        naturalX, in: frame, width: width, trailingInset: 16),
                                    width: width)
                            }
                            ForEach(Self.degapped(candidates), id: \.day) { tick in
                                Text(tick.text)
                                    .font(.caption2)
                                    .foregroundStyle(.secondary)
                                    .fixedSize()
                                    .position(x: tick.x, y: frame.maxY + Self.datesLabelOffset())
                            }
                        } else {
                            let ticks = dayLabels(
                                dayTickValues, proxy: proxy, record: frame,
                                plotWidth: geometry.size.width)
                            ForEach(ticks, id: \.day) { tick in
                                Text(tick.text)
                                    .font(.caption2)
                                    .foregroundStyle(.secondary)
                                    .fixedSize()
                                    .position(x: tick.x, y: frame.maxY + Self.datesLabelOffset())
                            }
                        }

                        if let selectedDay,
                            let point = graph.points.first(where: { $0.day == selectedDay }),
                            let x = proxy.position(forX: point.day),
                            let y = proxy.position(forY: (point.value as NSDecimalNumber).doubleValue)
                        {
                            let naturalX = frame.minX + x
                            if naturalX >= frame.minX && naturalX <= frame.maxX {
                                selectionCallout(
                                    point, on: graph.days[point.day],
                                    atX: naturalX, pointY: frame.minY + y, in: frame)
                            }
                        }
                    }
                }
            }
            .frame(height: 220)
        }
        .background(
            GeometryReader { geometry in
                Color.clear
                    .onAppear { cardWidth = geometry.size.width }
                    .onChange(of: geometry.size) { _, newSize in cardWidth = newSize.width }
            }
        )
        // No horizontal padding beyond the lane's own width: the trace runs off the left edge of
        // the plot and stops flush at the right, `design.md` § *What the shell draws* — a leading
        // or trailing inset on the chart itself here is exactly the gap after the newest day the
        // reviewer measured, the outer padding rather than anything left unused by the domain
        // itself.
        //
        // Not the 48pt a second, lower label lane once needed: the dates-axis labels alone draw
        // at `frame.maxY + Self.datesLabelOffset()`, and this follows the dates lane at every text
        // size rather than a constant read once off the walk's third picture at the default one —
        // G7 fix round, finding 1: that constant cleared the axis labels at the default size with
        // nothing to spare, so it overflowed as soon as `.caption2`'s line height, at a larger
        // accessibility size, exceeded it. `Self.datesLabelOffset() + Self.measuredHeight() / 2` is
        // read inline here, every time this card redraws, rather than cached — G7 second fix
        // round, finding 1a: cached, it went stale through a Dynamic Type change made while this
        // view stayed on screen, since nothing about that change touches `plotBottomInset`'s own
        // triggers. Reading it inline is what already keeps `labelWidths` current for
        // the labels themselves, so the same read here needs no trigger of its own — it is simply
        // part of evaluating this card, which a Dynamic Type change already does.
        .padding(.top)
        .padding(.bottom, plotBottomInset + Self.datesLabelOffset() + Self.measuredHeight() / 2)
        .background(Color(.secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 12))
    }

    /// Where the two values-axis labels, and each distinct target's own, sit in the lane beside
    /// the chart — read once from the chart's own `ChartProxy`, since the lane is a sibling view
    /// of the `Chart` with no access to the proxy itself. What the two bounds say moves with the
    /// days shown, but where their labels sit does not: each is an end of the values axis, so it
    /// stays 6pt inside the plot whatever its value, and a total's targets never move. So
    /// `onAppear`, an `onChange` of the chart's own geometry size (covering the one Dynamic Type
    /// or rotation case that would move them), and an `onChange` of whether `proxy.plotFrame` has
    /// resolved yet (finding D, fourth G7 round) between them call this however this state gets
    /// to the point where the lane's labels can draw at all.
    private func updateValueLabelPositions(
        proxy: ChartProxy, geometry: GeometryProxy, lowest: Double, highest: Double,
        bounds: LookBack.Graph.Bounds
    ) {
        guard let plotFrame = proxy.plotFrame else { return }
        let frame = geometry[plotFrame]
        lowestLabelY = proxy.position(forY: lowest).map { frame.minY + $0 }
        highestLabelY = proxy.position(forY: highest).map { frame.minY + $0 }
        targetLabels = Self.resolvedTargetLabels(
            graph: graph, bounds: bounds, proxy: proxy, frameMinY: frame.minY,
            lowestLabelY: lowestLabelY, highestLabelY: highestLabelY)
        // Text-size-independent, so this alone is safe to cache against these triggers — see
        // `plotBottomInset`'s own doc comment. Never negative: a plot frame that already reaches
        // the chart's own bottom edge needs none.
        plotBottomInset = max(0, frame.maxY - geometry.size.height)
    }

    /// The distinct target values the lane draws beside `lowest`/`highest`, newest stretch first
    /// — on the owner's request that every target read like the two bounds already do, rather
    /// than a label per stretch drawn on the plot at its own `through` (grill decision 14 of
    /// #311, which chose the plot for that label; this moves it). A target equal to
    /// the lowest or the highest bound is dropped since that bound's own label already says the
    /// number — a target equal to `highest` is the common case, since no sum ever beats it, and
    /// then the highest label alone says the number. Among the rest, a target whose y lands
    /// within one label height (`Self.measuredHeight()`) of an already-kept label — `lowest`'s,
    /// `highest`'s, or a newer target's own — is dropped too: stretches are read newest to
    /// oldest, so a close pair keeps the newer target's own number rather than the two
    /// overlapping or the older one winning. The same pass also keeps only the first — newest —
    /// stretch for a target value repeated later in the chain.
    private static func resolvedTargetLabels(
        graph: LookBack.Graph, bounds: LookBack.Graph.Bounds, proxy: ChartProxy, frameMinY: CGFloat,
        lowestLabelY: CGFloat?, highestLabelY: CGFloat?
    ) -> [TargetLabel] {
        var keptYs: [CGFloat] = [lowestLabelY, highestLabelY].compactMap { $0 }
        var seenValues: Set<Decimal> = []
        var labels: [TargetLabel] = []
        let minimumGap = Self.measuredHeight()

        for stretch in graph.targetRule.reversed() {
            guard seenValues.insert(stretch.target).inserted else { continue }
            guard stretch.target != bounds.lowest, stretch.target != bounds.highest else { continue }
            guard let y = proxy.position(forY: (stretch.target as NSDecimalNumber).doubleValue)
            else { continue }
            let labelY = frameMinY + y
            guard !keptYs.contains(where: { abs($0 - labelY) < minimumGap }) else { continue }
            keptYs.append(labelY)
            labels.append(TargetLabel(value: stretch.target, inWords: stretch.inWords, y: labelY))
        }
        return labels
    }

    /// The tapped point's callout: its value as the point says it — a total's "150 of 120", a
    /// number's "72.5" — over the day it was kept on, in a small card of the page's own fill,
    /// centred over the point and clamped inside the plot like every other overlay label. Drawn
    /// above the point, or below it where the point sits too near the plot's top for the callout
    /// to fit.
    private func selectionCallout(
        _ point: LookBack.Graph.Point, on day: String, atX x: CGFloat, pointY: CGFloat,
        in frame: CGRect
    ) -> some View {
        let valueFont = UIFont.preferredFont(forTextStyle: .footnote)
        let width = max(
            (point.inWords as NSString).size(withAttributes: [.font: valueFont]).width,
            labelWidths.width(of: day)
        ) + 16
        let height = valueFont.lineHeight + Self.measuredHeight() + 10
        let gap: CGFloat = 12
        let fitsAbove = pointY - gap - height >= frame.minY
        let centerY = fitsAbove ? pointY - gap - height / 2 : pointY + gap + height / 2
        return VStack(spacing: 2) {
            Text(point.inWords)
                .font(.footnote.weight(.semibold))
            Text(day)
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
        .lineLimit(1)
        .fixedSize()
        .padding(.horizontal, 8)
        .padding(.vertical, 5)
        .background(
            Color(.systemGroupedBackground), in: RoundedRectangle(cornerRadius: 8)
        )
        .overlay(RoundedRectangle(cornerRadius: 8).strokeBorder(Color.secondary.opacity(0.3)))
        .position(x: Self.clampedCenterX(x, in: frame, width: width), y: centerY)
        .accessibilityElement(children: .combine)
        .accessibilityIdentifier("LookBackGraphCallout")
    }

    /// The dates of Month and 3 months, placed for where the graph now stands. Each stands under
    /// its own day, moved in at the two ends of `record` as the months are. From the newest back,
    /// one drawn within 8pt of the last kept is left out, whatever is on screen, so the set does
    /// not change under a scroll; one is then drawn only while all of it is on the plot. Where
    /// none is, one is held inside it, chosen by its day and not by where its label is drawn,
    /// which at larger text reaches the plot while the day is off it: of those kept whose day is
    /// on the plot, the one nearest the middle, and with no such day the labelled day nearest the
    /// middle, left out or not. `design.md` § *The dates follow the graph*.
    private func dayLabels(
        _ days: [Int], proxy: ChartProxy, record: CGRect, plotWidth: CGFloat
    ) -> [XAxisTick] {
        var labelled: [XAxisTick] = []
        var kept: [XAxisTick] = []
        for day in days.reversed() {
            guard let x = proxy.position(forX: day) else { continue }
            let text = graph.days[day]
            let width = labelWidths.width(of: text)
            let naturalX = record.minX + x
            let drawnX = Self.clampedCenterX(
                naturalX, in: record, width: width, trailingInset: 16)
            let tick = XAxisTick(day: day, text: text, naturalX: naturalX, x: drawnX, width: width)
            labelled.append(tick)
            if let last = kept.last, drawnX + width / 2 + 8 > last.x - last.width / 2 {
                continue
            }
            kept.append(tick)
        }
        // Half a point of slack: at either end of the record a label stands exactly on the edge.
        let whole = kept.filter {
            $0.x - $0.width / 2 >= -0.5 && $0.x + $0.width / 2 <= plotWidth + 0.5
        }
        guard whole.isEmpty else { return whole }
        let middle = plotWidth / 2
        let nearerTheMiddle: (XAxisTick, XAxisTick) -> Bool = {
            abs($0.naturalX - middle) < abs($1.naturalX - middle)
        }
        let keptOnThePlot = kept.filter { $0.naturalX >= -0.5 && $0.naturalX <= plotWidth + 0.5 }
        guard
            let held = keptOnThePlot.min(by: nearerTheMiddle)
                ?? labelled.min(by: nearerTheMiddle)
        else { return [] }
        let plot = CGRect(x: 0, y: 0, width: plotWidth, height: 0)
        return [
            XAxisTick(
                day: held.day, text: held.text, naturalX: held.naturalX,
                x: Self.clampedCenterX(held.x, in: plot, width: held.width),
                width: held.width)
        ]
    }

    /// How far below the plot's own bottom edge a dates-axis label is centred: 14pt, or one
    /// `.caption2` line where that is taller. The lowest value's label is centred just above the
    /// same edge, and at larger text a date a fixed 14pt down is drawn across it; a line down, the
    /// date stands below the values at every size. Shared by where the card's `body` draws each
    /// label and the padding that keeps it inside the card, so the two cannot come apart.
    private static func datesLabelOffset() -> CGFloat {
        max(14, measuredHeight())
    }

    /// A `.caption2` line's own rendered height at the system's current text size — `UIFont`
    /// already answers this scaled for whatever Dynamic Type or accessibility size is active, the
    /// same source `LabelWidths` reads for a label's width.
    private static func measuredHeight() -> CGFloat {
        UIFont.preferredFont(forTextStyle: .caption2).lineHeight
    }

    /// `x`, the centre a label of `width` would need to sit fully inside `frame` — pulled inward
    /// from either edge only enough that the label does not overhang the card, which nothing else
    /// stops since these labels draw with no layout system reserving room for them, unlike a
    /// native `AxisValueLabel`. `trailingInset` widens the trailing bound only, so a label near
    /// the newest day reads inset from the card's edge the way the dates card's own labels are,
    /// without moving the trace or the rule themselves off the flush edge finding 5 puts them at.
    private static func clampedCenterX(
        _ x: CGFloat, in frame: CGRect, width: CGFloat, trailingInset: CGFloat = 0
    ) -> CGFloat {
        let halfWidth = width / 2
        return min(max(x, frame.minX + halfWidth), frame.maxX - trailingInset - halfWidth)
    }

    /// A dates-axis label at both its own natural centre (`naturalX`, before the clamp) and where
    /// it draws (`x`, after it). `Self.degapped` compares months by `naturalX`, since comparing
    /// clamped centres reads a clamp-induced closeness as a collision (fifth G7 round);
    /// `dayLabels(...)` compares days by `x`, where they are drawn. `day` is a real day index or
    /// a month's own, unique either way, so it doubles as `ForEach`'s `id`.
    private struct XAxisTick: Identifiable {
        var id: Int { day }
        let day: Int
        let text: String
        let naturalX: CGFloat
        let x: CGFloat
        let width: CGFloat
    }

    /// One target's own label, drawn in the values-axis lane — `resolvedTargetLabels(...)`'s own
    /// output, cached in `targetLabels` the same way `lowestLabelY`/`highestLabelY` are. `value`
    /// is the stretch's own `target`, kept so it can be compared for equality against
    /// the two bounds and against another target exactly — a `Decimal` compares
    /// exactly, where the `Double` `proxy.position(forY:)` takes would not. `id` is `value` since
    /// `resolvedTargetLabels` only ever keeps one label per distinct target.
    private struct TargetLabel: Identifiable {
        var id: Decimal { value }
        let value: Decimal
        let inWords: String
        let y: CGFloat
    }

    /// Keeps a month's label only where it would not touch the last one already kept, reading
    /// left to right — finding B, fourth G7 round: `Self.clampedCenterX` alone only keeps a label
    /// inside the card's own edges, not clear of its neighbour. Compares `naturalX`, each
    /// candidate's own unclamped position, rather than `x` — fifth G7 round: comparing the
    /// clamped `x` let the trailing clamp manufacture a collision between the newest candidate
    /// and its neighbour that was not there at their own positions. On a genuine collision the
    /// *older* of the pair is dropped, replacing it in `kept` rather than skipping the newer one,
    /// so a chain of near candidates still settles on the newest.
    private static func degapped(_ candidates: [XAxisTick], minimumGap: CGFloat = 8) -> [XAxisTick]
    {
        var kept: [XAxisTick] = []
        for candidate in candidates {
            if let last = kept.last,
                candidate.naturalX - candidate.width / 2
                    < last.naturalX + last.width / 2 + minimumGap
            {
                kept[kept.count - 1] = candidate
                continue
            }
            kept.append(candidate)
        }
        return kept
    }
}

/// The value at the left edge of a scrolling graph's plot. A plain object and not observed, on
/// purpose: the chart writes it at each step of a scroll, and as `@State` each write ran the card's
/// whole `body` again, every mark with it, which a long record could not do at the screen's rate.
private final class ScrollEdge {
    var x: Double

    init(_ x: Double) {
        self.x = x
    }
}

/// The widths of the graph card's labels at the `.caption2` size they draw at, measured rather
/// than estimated from a count of characters, which a proportional font makes an unreliable guide.
/// Each is measured once for a text size and kept, since the card's overlay runs again at each
/// step of a scroll and its `body` each time the graph comes to rest.
private final class LabelWidths {
    private var font: UIFont?
    private var widths: [String: CGFloat] = [:]

    func width(of text: String) -> CGFloat {
        let current = UIFont.preferredFont(forTextStyle: .caption2)
        if current != font {
            font = current
            widths = [:]
        }
        if let known = widths[text] { return known }
        let width = (text as NSString).size(withAttributes: [.font: current]).width
        widths[text] = width
        return width
    }
}

/// A label-and-value row of the head card: label left, value right. Shared by a commitment's page
/// and a happening's, so the two cards draw alike.
private struct LookBackDateRow: View {
    let label: String
    let value: String
    var valueFont: Font = .body

    var body: some View {
        HStack {
            Text(label)
                .font(.caption)
                .fontWeight(.semibold)
                .foregroundStyle(.secondary)
                .textCase(.uppercase)
            Spacer()
            Text(value)
                .font(valueFont)
                .multilineTextAlignment(.trailing)
        }
        .padding(.vertical, 6)
    }
}

/// One line of the table under a happening's "Months": its label, its value right-aligned in
/// monospaced digits, and the divider under it. Two `GridRow`s, so it belongs in a `Grid`.
private struct LookBackGridLine: View {
    let label: String
    let value: String

    var body: some View {
        GridRow {
            Text(label)
            Text(value)
                .monospacedDigit()
                .gridColumnAlignment(.trailing)
        }
        GridRow {
            Divider()
                .gridCellColumns(2)
        }
    }
}

/// One happening seen on its own. Reached by a `NavigationLink` on `CommitmentsView`'s happening
/// row. Draws `HappeningLookBack` as it is said and decides nothing: the large title is the name,
/// the head card holds "Since", then "Months", the count and one card per occurrence. Where the
/// look-back says no occurrence, the page is the title and "Nothing noted yet." alone.
/// `openspec/changes/add-happening-look-back/design.md` § *What the shell draws*.
struct HappeningLookBackView: View {
    let screen: CommitmentsScreen
    let happening: Happening

    @State private var openOccurrences: Set<Int> = []
    @State private var isCutByIndex: [Int: Bool] = [:]

    var body: some View {
        let lookBack = screen.lookBack(at: happening)
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                if let lookBack {
                    if lookBack.occurrences.isEmpty {
                        Text("Nothing noted yet.")
                    } else {
                        if let since = lookBack.sinceInWords {
                            VStack(alignment: .leading, spacing: 0) {
                                LookBackDateRow(label: "Since", value: since)
                            }
                            .padding(.horizontal, 16)
                            .padding(.vertical, 6)
                            .background(
                                Color(.secondarySystemGroupedBackground),
                                in: RoundedRectangle(cornerRadius: 12))
                        }
                        Text("Months")
                            .font(.headline)
                            .padding(.horizontal)
                        Grid(alignment: .leading, horizontalSpacing: 12, verticalSpacing: 6) {
                            ForEach(Array(lookBack.months.enumerated()), id: \.offset) { _, month in
                                LookBackGridLine(label: month.inWords, value: month.countInWords)
                            }
                        }
                        .padding(.horizontal)
                        if let count = lookBack.countInWords {
                            Text(count)
                                .font(.headline)
                                .padding(.horizontal)
                        }
                        LazyVStack(alignment: .leading, spacing: 12) {
                            ForEach(Array(lookBack.occurrences.enumerated()), id: \.offset) {
                                index, occurrence in
                                occurrenceCard(occurrence, index: index)
                            }
                        }
                    }
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding([.horizontal, .bottom])
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle(lookBack?.name ?? "")
        .navigationBarTitleDisplayMode(.large)
    }

    /// One occurrence's card, the head card's fill and radius: its day and its time, and its note
    /// beneath folded to two lines. Only a note measured as cut is a `Button`, and the whole card
    /// toggles it, as a note commitment's page does.
    @ViewBuilder
    private func occurrenceCard(_ occurrence: HappeningLookBack.SaidOccurrence, index: Int)
        -> some View
    {
        let isOpen = openOccurrences.contains(index)
        let isCut = isCutByIndex[index] ?? false
        let content = cardContent(occurrence, isOpen: isOpen)
            .background(
                FoldMeasurer(text: occurrence.note ?? "") { measuredIsCut in
                    if isCutByIndex[index] != measuredIsCut {
                        isCutByIndex[index] = measuredIsCut
                    }
                }
            )

        Group {
            if isCut {
                Button {
                    withAnimation {
                        if isOpen {
                            openOccurrences.remove(index)
                        } else {
                            openOccurrences.insert(index)
                        }
                    }
                } label: {
                    content
                        .padding()
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
            } else {
                content
                    .padding()
            }
        }
        .background(Color(.secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 12))
    }

    @ViewBuilder
    private func cardContent(_ occurrence: HappeningLookBack.SaidOccurrence, isOpen: Bool)
        -> some View
    {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text(occurrence.dayInWords)
                    .font(.caption)
                    .fontWeight(.semibold)
                Spacer()
                Text(occurrence.timeInWords)
                    .font(.caption)
                    .monospacedDigit()
            }
            if let note = occurrence.note {
                Text(note)
                    .multilineTextAlignment(.leading)
                    .lineLimit(isOpen ? nil : 2)
                    .truncationMode(.tail)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

/// Whether a note runs past two lines, measured `design.md`'s own way — § *The fold is drawn,
/// not said*: "the text at two lines against the same text unlimited, at the card's width." Two
/// copies of `text`, one folded and one open, laid out by SwiftUI itself at whatever width this
/// view is given (the card's own content width, since `noteCard(_:index:)` attaches this to
/// `noteCardContent(_:isOpen:)`'s own background, before the card's padding is added) — so the
/// fold and the tap read the same layout SwiftUI is about to draw, rather than a UIKit font
/// metric estimating it. G7 fix round, finding 3: `NSString.boundingRect` against `UIFont`,
/// measured at the stack's width less a hard-coded 32, could disagree with what `.lineLimit(2)`
/// actually drew.
///
/// Hidden rather than absent: `.hidden()` still takes part in layout, so each `Text` receives the
/// same width `noteCardContent`'s own does, but is neither drawn nor hit-tested. `isCut` settles
/// once both heights have resolved, which is before any tap can land — nothing here is on the
/// path a visit takes before it can be measured.
private struct FoldMeasurer: View {
    let text: String
    let onMeasured: (Bool) -> Void

    @State private var twoLineHeight: CGFloat?
    @State private var fullHeight: CGFloat?

    var body: some View {
        ZStack(alignment: .topLeading) {
            Text(text)
                .lineLimit(2)
                .fixedSize(horizontal: false, vertical: true)
                .background(heightReader { twoLineHeight = $0 })
            Text(text)
                .fixedSize(horizontal: false, vertical: true)
                .background(heightReader { fullHeight = $0 })
        }
        .hidden()
        .onChange(of: twoLineHeight) { _, _ in reportIfReady() }
        .onChange(of: fullHeight) { _, _ in reportIfReady() }
    }

    private func heightReader(_ report: @escaping (CGFloat) -> Void) -> some View {
        GeometryReader { geometry in
            Color.clear
                .onAppear { report(geometry.size.height) }
                .onChange(of: geometry.size) { _, newSize in report(newSize.height) }
        }
    }

    private func reportIfReady() {
        guard let twoLineHeight, let fullHeight else { return }
        // A point of slack against floating-point rounding between the two passes — a note that
        // fits exactly at two lines must read as not cut, since folding it would show nothing an
        // opening tap could add.
        onMeasured(fullHeight > twoLineHeight + 1)
    }
}

extension View {
    /// The card the head's dates, the average and an open month share: 16pt across, 6pt down, the
    /// grouped secondary background in 12pt rounded corners.
    func lookBackCard() -> some View {
        padding(.horizontal, 16)
            .padding(.vertical, 6)
            .background(Color(.secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 12))
    }
}
