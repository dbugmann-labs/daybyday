import DayByDayKit
import SwiftUI

/// The day a hand tapped in a month calendar of a page, if any: one on a page, nothing kept between
/// visits. A plain observed object that no `body` forming anything reads, so that a tap evaluates the
/// day cells and the bubble and never `LookBackView` or a month's card —
/// `openspec/changes/read-a-day-in-the-calendar/design.md` § *The bubble*.
@Observable
final class TappedDay {
    /// A day, by its month's name and its number, so that it outlives a look-back formed again.
    struct Place: Equatable {
        let month: String
        let number: Int
    }

    var place: Place?
    /// The room above and under the day when it was tapped, which settles the side its bubble
    /// stands on for as long as it stands. Unobserved: set with `place`, never on its own.
    @ObservationIgnored var roomAbove: CGFloat = 0
    @ObservationIgnored var roomBelow: CGFloat = 0
}

/// The tapped day and where its cell stands, handed up to the one overlay that draws the bubble.
private struct TappedDayAnchor: PreferenceKey {
    struct Cell {
        let day: LookBack.Day
        let bounds: Anchor<CGRect>
    }

    static let defaultValue: Cell? = nil

    static func reduce(value: inout Cell?, nextValue: () -> Cell?) {
        value = value ?? nextValue()
    }
}

/// The months of a look-back under the heading "Months", newest first: a month line each, and
/// under an open one its calendar and week lines. Draws what `LookBack.Month` hands it and states
/// no rule of its own — `openspec/changes/add-month-calendar/design.md` § *The shell* and § *What
/// the shell draws*. A day tapped says its read-out in a bubble at the day, one for the whole page,
/// drawn over all the months so that no card clips it — `read-a-day-in-the-calendar/design.md`
/// § *The bubble*, § *The taps* and § *The tapped day*.
///
/// A view of its own because it holds which months are open: opening or shutting one evaluates
/// this `body` and never `LookBackView`'s, which walks every day to form the look-back. The
/// months stack lazily, so a long history draws no more than is near the screen.
struct LookBackMonths: View {
    let months: [LookBack.Month]
    let tappedDay: TappedDay

    /// The coordinates of the page's content, which `LookBackView` names.
    static let pageSpace = "LookBackPage"

    /// The open months by name: the newest at the start of a visit, and a month that becomes the
    /// newest while the page is up, as where the app comes back in a new month. Every other month
    /// stays as a hand left it, a shut newest among them. Nothing is kept between visits.
    @State private var openMonths: Set<String>
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize

    init(months: [LookBack.Month], tappedDay: TappedDay) {
        self.months = months
        self.tappedDay = tappedDay
        _openMonths = State(initialValue: Set(months.first.map { [$0.inWords] } ?? []))
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Months")
                .font(.headline)
                .padding(.horizontal)
            LazyVStack(alignment: .leading, spacing: 0) {
                ForEach(months, id: \.inWords) { month in
                    let isOpen = openMonths.contains(month.inWords)
                    VStack(spacing: 0) {
                        monthLine(month, isOpen: isOpen)
                        if isOpen {
                            MonthCalendarCard(month: month, tappedDay: tappedDay)
                                .padding(.bottom, 14)
                        } else {
                            Divider()
                                .padding(.horizontal)
                        }
                    }
                }
            }
            .overlayPreferenceValue(TappedDayAnchor.self) { cell in
                if let cell {
                    GeometryReader { proxy in
                        BubbleLayout(
                            cell: proxy[cell.bounds], roomAbove: tappedDay.roomAbove,
                            roomBelow: tappedDay.roomBelow
                        ) {
                            DayBubble(day: cell.day)
                                .onTapGesture { tappedDay.place = nil }
                        }
                    }
                }
            }
        }
        // `init` seeds the state once a visit, so a month that begins later is opened here.
        .onChange(of: months.first?.inWords) { _, newest in
            if let newest {
                openMonths.insert(newest)
            }
        }
        // A tapped day whose month is no longer listed is no longer read out: its bubble goes, and
        // does not come back with the month.
        .onChange(of: months.map(\.inWords)) { _, names in
            if let month = tappedDay.place?.month, !names.contains(month) {
                tappedDay.place = nil
            }
        }
    }

    /// A month's line, all of it one button: the name, a chevron that turns down when open, the
    /// fraction trailing, and the declined count beneath the name. In large text the fraction
    /// stands on a line of its own, so that the name never breaks inside a word.
    private func monthLine(_ month: LookBack.Month, isOpen: Bool) -> some View {
        let layout =
            dynamicTypeSize.isAccessibilitySize
            ? AnyLayout(VStackLayout(alignment: .leading, spacing: 2))
            : AnyLayout(HStackLayout(alignment: .firstTextBaseline, spacing: 12))

        return Button {
            withAnimation {
                if isOpen {
                    // Shutting a month puts its bubble away; another month's line leaves it.
                    if tappedDay.place?.month == month.inWords {
                        tappedDay.place = nil
                    }
                    openMonths.remove(month.inWords)
                } else {
                    openMonths.insert(month.inWords)
                }
            }
        } label: {
            layout {
                VStack(alignment: .leading, spacing: 2) {
                    HStack(alignment: .firstTextBaseline, spacing: 8) {
                        Text(month.inWords)
                            .multilineTextAlignment(.leading)
                        Image(systemName: "chevron.right")
                            .font(.caption.weight(.semibold))
                            .foregroundStyle(Color.accentColor)
                            .rotationEffect(.degrees(isOpen ? 90 : 0))
                    }
                    if let declinedInWords = month.declinedInWords {
                        Text(declinedInWords)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                if let fraction = month.fraction {
                    Text(fraction)
                        .monospacedDigit()
                        .fixedSize()
                }
            }
            .padding(.horizontal)
            .padding(.vertical, 10)
            .frame(maxWidth: .infinity, minHeight: 44, alignment: .leading)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        // Name and caption, then fraction and state: SwiftUI has no modifier that says a button
        // is open, so the value says it.
        .accessibilityLabel(
            [month.inWords, month.declinedInWords].compactMap { $0 }.joined(separator: ", "))
        .accessibilityValue(
            [month.fraction, isOpen ? "open" : "closed"].compactMap { $0 }.joined(separator: ", "))
    }
}

/// An open month's card: the letters of the week over its days in seven equal columns, Monday
/// first, and its week lines under them.
private struct MonthCalendarCard: View {
    let month: LookBack.Month
    let tappedDay: TappedDay

    /// The card's own coordinates, so that a day knows the room above it inside the card.
    static let space = "LookBackMonthCard"

    @ScaledMetric(relativeTo: .body) private var scaledMarkSize: CGFloat = 11

    private var markSize: CGFloat { min(scaledMarkSize, 18) }

    var body: some View {
        VStack(spacing: 0) {
            Grid(horizontalSpacing: 0, verticalSpacing: 0) {
                GridRow {
                    ForEach(Array("MTWTFSS".enumerated()), id: \.offset) { _, letter in
                        Text(String(letter))
                            .font(.caption2)
                            .foregroundStyle(.secondary)
                            .frame(maxWidth: .infinity)
                            .accessibilityHidden(true)
                    }
                }
                ForEach(Array(month.rows.enumerated()), id: \.offset) { _, row in
                    GridRow {
                        ForEach(Array(row.enumerated()), id: \.offset) { _, day in
                            if let day {
                                DayCell(
                                    day: day, month: month.inWords, tappedDay: tappedDay,
                                    markSize: markSize)
                            } else {
                                Color.clear
                                    .frame(maxWidth: .infinity)
                                    .gridCellUnsizedAxes(.vertical)
                                    .accessibilityHidden(true)
                            }
                        }
                    }
                }
            }
            // Numbers and letters stop growing where seven columns still fit.
            .dynamicTypeSize(...DynamicTypeSize.accessibility1)
            .padding(.vertical, 6)

            ForEach(Array(month.weeks.enumerated()), id: \.offset) { _, week in
                Divider()
                HStack(alignment: .firstTextBaseline, spacing: 12) {
                    Text(week.inWords)
                    Spacer(minLength: 0)
                    Text(week.fraction)
                        .monospacedDigit()
                        .fixedSize()
                }
                .padding(.vertical, 6)
                .accessibilityElement(children: .combine)
            }
        }
        .lookBackCard()
        .coordinateSpace(.named(Self.space))
    }
}

/// One day of a month calendar. A day with a read-out is a button over its whole cell, at least
/// 44 pt high; tapped, its number and mark stand on a filled pill, in the opposite appearance. A day
/// the look-back does not count is faded and takes no tap.
private struct DayCell: View {
    let day: LookBack.Day
    let month: String
    let tappedDay: TappedDay
    let markSize: CGFloat

    @Environment(\.colorScheme) private var colorScheme

    private var place: TappedDay.Place { TappedDay.Place(month: month, number: day.number) }

    var body: some View {
        // A counted day is one with a read-out, and asking for this one forms none.
        if day.isCounted {
            tappable
        } else {
            face(isTapped: false)
                .opacity(0.5)
                .padding(.vertical, 3)
                .frame(maxWidth: .infinity, minHeight: 44)
                .accessibilityElement(children: .ignore)
                .accessibilityLabel(day.inWords)
                // A day that stops being counted while tapped takes its bubble with it, for good.
                .onAppear {
                    if tappedDay.place == place {
                        tappedDay.place = nil
                    }
                }
        }
    }

    private var tappable: some View {
        let isTapped = tappedDay.place == place
        return face(isTapped: isTapped)
            // Room inside the pill under the mark where large text makes the row taller than 44 pt.
            .padding(.vertical, 3)
            .frame(minHeight: 44)
            // The pill is 32 pt wide and grows with the number; the two paddings cancel in layout.
            .padding(.horizontal, 6)
            .frame(minWidth: 32)
            .background {
                if isTapped {
                    RoundedRectangle(cornerRadius: 16)
                        .fill(day.isToday ? Color.accentColor : Color.primary)
                        .padding(.vertical, 1)
                }
            }
            .padding(.horizontal, -6)
            .frame(maxWidth: .infinity)
            .accessibilityHidden(true)
            .overlay {
                GeometryReader { proxy in
                    Button {
                        tap(proxy, isTapped: isTapped)
                    } label: {
                        Color.clear.contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel(isTapped ? day.readAloud : day.inWords)
                    .accessibilityAddTraits(isTapped ? .isSelected : [])
                }
            }
            .anchorPreference(key: TappedDayAnchor.self, value: .bounds) { bounds in
                isTapped ? TappedDayAnchor.Cell(day: day, bounds: bounds) : nil
            }
    }

    /// Puts the bubble at this day, or away where it stands there. The room is read here, at the
    /// tap, and not while the page scrolls: above, under both the card's top and the navigation
    /// bar; under, to the end of the page or of the screen, whichever is further.
    private func tap(_ proxy: GeometryProxy, isTapped: Bool) {
        guard !isTapped else {
            tappedDay.place = nil
            return
        }
        tappedDay.roomAbove = min(
            proxy.frame(in: .scrollView(axis: .vertical)).minY,
            proxy.frame(in: .named(MonthCalendarCard.space)).minY)
        tappedDay.roomBelow =
            max(
                proxy.bounds(of: .named(LookBackMonths.pageSpace))?.maxY ?? 0,
                proxy.bounds(of: .scrollView(axis: .vertical))?.maxY ?? 0
            ) - proxy.size.height
        tappedDay.place = place
    }

    /// The number over the mark. On the pill both are drawn in the opposite appearance, and on
    /// today's, which is the accent colour, in the dark one.
    private func face(isTapped: Bool) -> some View {
        VStack(spacing: 2) {
            Text(String(day.number))
                .monospacedDigit()
                .foregroundStyle(day.isToday && !isTapped ? Color.accentColor : Color.primary)
            OutcomeMark(outcome: day.outcome, size: markSize)
        }
        .environment(
            \.colorScheme,
            isTapped ? (day.isToday || colorScheme == .light ? .dark : .light) : colorScheme)
    }
}

/// What the tapped day was or held, drawn like the graph's own bubble: the word, the reason or
/// note and where a due day came from, over the date. A note is cut at six lines, its card below
/// having it whole; a reason is never cut. Hidden from VoiceOver, which hears the day itself say it.
private struct DayBubble: View {
    /// The day and not its read-out: the overlay around this is run again at each step of a scroll,
    /// and the read-out is formed here, once for each day this is handed.
    let day: LookBack.Day

    var body: some View {
        if let readOut = day.readOut {
            bubble(readOut)
        }
    }

    private func bubble(_ readOut: LookBack.ReadOut) -> some View {
        VStack(spacing: 2) {
            if let headline = readOut.headline {
                Text(headline)
                    .font(.footnote.weight(.semibold))
            }
            if let reason = readOut.reason {
                Text(reason)
                    .font(.footnote)
            }
            if let note = readOut.note {
                Text(note)
                    .font(.footnote)
                    .multilineTextAlignment(.leading)
                    .lineLimit(6)
            }
            if let cameFrom = readOut.cameFrom {
                Text(cameFrom)
                    .font(.footnote)
            }
            Text(readOut.dayInWords)
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
        .multilineTextAlignment(.center)
        .padding(.horizontal, 8)
        .padding(.vertical, 5)
        .background(Color(.systemGroupedBackground), in: RoundedRectangle(cornerRadius: 8))
        .overlay(RoundedRectangle(cornerRadius: 8).strokeBorder(Color.secondary.opacity(0.3)))
        .accessibilityHidden(true)
    }
}

/// Places the bubble above its day, or under it where there is no room above and there is under:
/// centred on the day, at most 270 pt wide and 4 pt inside the cards' edges. The cards are as wide
/// as the months this is laid over.
private struct BubbleLayout: Layout {
    let cell: CGRect
    let roomAbove: CGFloat
    let roomBelow: CGFloat

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        proposal.replacingUnspecifiedDimensions()
    }

    func placeSubviews(
        in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()
    ) {
        guard let bubble = subviews.first else { return }
        let gap: CGFloat = 2
        let widest = min(270, bounds.width - 8)
        let size = bubble.sizeThatFits(ProposedViewSize(width: widest, height: nil))
        let isAbove = roomAbove >= size.height + gap || roomBelow < size.height + gap
        let x = min(max(cell.midX, 4 + size.width / 2), bounds.width - 4 - size.width / 2)
        let y = isAbove ? cell.minY - gap - size.height : cell.maxY + gap
        bubble.place(
            at: CGPoint(x: bounds.minX + x, y: bounds.minY + y), anchor: .top,
            proposal: ProposedViewSize(size))
    }
}

/// What a day was, drawn at `size` across and told apart by shape alone: kept a filled circle,
/// missed a ring, declined a dash, and nothing for a day not due or one with no outcome, its
/// place kept.
struct OutcomeMark: View {
    let outcome: DayOutcome?
    let size: CGFloat

    var body: some View {
        Group {
            switch outcome {
            case .kept:
                Circle().fill(Color.green)
            case .missed:
                Circle().strokeBorder(Color.secondary, lineWidth: size * 0.16)
            case .declined:
                Capsule().fill(Color.secondary).frame(height: size / 4)
            case .notDue, nil:
                Color.clear
            }
        }
        .frame(width: size, height: size)
    }
}
