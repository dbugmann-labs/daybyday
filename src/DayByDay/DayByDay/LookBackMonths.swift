import DayByDayKit
import SwiftUI

/// A month of either kind of page, a commitment's or a happening's: what its line says and the days
/// of its calendar. A page hands in only what differs, by what its month and its day answer here —
/// `openspec/changes/add-happening-month-calendar/design.md` § *The shell*.
protocol CalendarMonth: Equatable {
    associatedtype Day: CalendarDay
    var inWords: String { get }
    /// The line's trailing words, and the caption under the name, where there are any.
    var trailingWords: String? { get }
    var captionWords: String? { get }
    var rows: [[Day?]] { get }
}

/// A day of either kind of calendar.
protocol CalendarDay {
    associatedtype Mark: View
    associatedtype Bubble: View
    var number: Int { get }
    var isToday: Bool { get }
    var inWords: String { get }
    var readAloud: String { get }
    var takesTap: Bool { get }
    var isFaded: Bool { get }
    /// What stands under the number, `size` being a mark's size at the text size in use.
    @MainActor func mark(size: CGFloat) -> Mark
    @MainActor func bubble() -> Bubble
}

extension LookBack.Month: CalendarMonth {
    var trailingWords: String? { fraction }
    var captionWords: String? { declinedInWords }
}

extension LookBack.Day: CalendarDay {
    var takesTap: Bool { isCounted }
    var isFaded: Bool { !isCounted }
    func mark(size: CGFloat) -> OutcomeMark {
        OutcomeMark(outcome: outcome, dueDayWent: dueDayWent, size: size)
    }
    func bubble() -> some View { DayBubble(day: self) }
}

extension HappeningLookBack.Month: CalendarMonth {
    var trailingWords: String? { countInWords }
    var captionWords: String? { nil }
}

extension HappeningLookBack.Day: CalendarDay {
    var takesTap: Bool { !occurrences.isEmpty }
    var isFaded: Bool { isToCome }
    func mark(size: CGFloat) -> TimesMark { TimesMark(times: occurrences.count, size: size) }
    func bubble() -> some View { OccurrencesBubble(day: self) }
}

/// The day a hand tapped in a month calendar of a page, if any: one on a page, nothing kept between
/// visits. A plain observed object that no `body` forming anything reads, so that a tap evaluates the
/// day cells and the bubble and never `LookBackView` or a month's card —
/// `openspec/changes/read-a-day-in-the-calendar/design.md` § *The bubble*.
@Observable
final class TappedDay {
    /// The coordinates of the page's content, which the page names, and of a month's card, so that a
    /// day knows the room above it inside the card.
    static let pageSpace = "LookBackPage"
    static let cardSpace = "LookBackMonthCard"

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
private struct TappedDayAnchor<Day: CalendarDay>: PreferenceKey {
    struct Cell {
        let day: Day
        let bounds: Anchor<CGRect>
    }

    static var defaultValue: Cell? { nil }

    static func reduce(value: inout Cell?, nextValue: () -> Cell?) {
        value = value ?? nextValue()
    }
}

/// The months of a look-back under the heading "Months", newest first: a month line each, and
/// under an open one its calendar. Draws what its months hand it and states
/// no rule of its own — `openspec/changes/add-month-calendar/design.md` § *The shell* and § *What
/// the shell draws*. A day tapped says its read-out in a bubble at the day, one for the whole page,
/// drawn over all the months so that no card clips it — `read-a-day-in-the-calendar/design.md`
/// § *The bubble*, § *The taps* and § *The tapped day*.
///
/// A view of its own because it holds which months are open: opening or shutting one evaluates
/// this `body` and never the page's, which walks the record to form the look-back. The
/// months stack lazily, so a long history draws no more than is near the screen.
struct LookBackMonths<Month: CalendarMonth>: View {
    let months: [Month]
    let tappedDay: TappedDay

    /// The open months by name: the newest at the start of a visit, and a month that becomes the
    /// newest while the page is up, as where the app comes back in a new month. Every other month
    /// stays as a hand left it, a shut newest among them. Nothing is kept between visits.
    @State private var openMonths: Set<String>
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize

    init(months: [Month], tappedDay: TappedDay) {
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
            .overlayPreferenceValue(TappedDayAnchor<Month.Day>.self) { cell in
                if let cell {
                    GeometryReader { proxy in
                        BubbleLayout(
                            cell: proxy[cell.bounds], roomAbove: tappedDay.roomAbove,
                            roomBelow: tappedDay.roomBelow
                        ) {
                            cell.day.bubble()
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
    /// month's words trailing, and its caption beneath the name. In large text the trailing words
    /// stand on a line of their own, so that the name never breaks inside a word.
    private func monthLine(_ month: Month, isOpen: Bool) -> some View {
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
                    if let caption = month.captionWords {
                        Text(caption)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                if let trailing = month.trailingWords {
                    Text(trailing)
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
            [month.inWords, month.captionWords].compactMap { $0 }.joined(separator: ", "))
        .accessibilityValue(
            [month.trailingWords, isOpen ? "open" : "closed"].compactMap { $0 }
                .joined(separator: ", "))
    }
}

/// An open month's card: the letters of the week over its days in seven equal columns, Monday
/// first.
private struct MonthCalendarCard<Month: CalendarMonth>: View {
    let month: Month
    let tappedDay: TappedDay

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
        }
        .lookBackCard()
        .coordinateSpace(.named(TappedDay.cardSpace))
    }
}

/// One day of a month calendar. A day with a read-out is a button over its whole cell, at least
/// 44 pt high; tapped, its number and mark stand on a filled pill, in the opposite appearance. A day
/// without one takes no tap, and is faded where its page says so.
private struct DayCell<Day: CalendarDay>: View {
    let day: Day
    let month: String
    let tappedDay: TappedDay
    let markSize: CGFloat

    @Environment(\.colorScheme) private var colorScheme

    private var place: TappedDay.Place { TappedDay.Place(month: month, number: day.number) }

    var body: some View {
        // Asking whether a day takes a tap forms no read-out.
        if day.takesTap {
            tappable
        } else {
            face(isTapped: false)
                .opacity(day.isFaded ? 0.5 : 1)
                .padding(.vertical, 3)
                .frame(maxWidth: .infinity, minHeight: 44)
                .accessibilityElement(children: .ignore)
                .accessibilityLabel(day.inWords)
                // A day that stops taking a tap while tapped takes its bubble with it, for good.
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
            .anchorPreference(key: TappedDayAnchor<Day>.self, value: .bounds) { bounds in
                isTapped ? TappedDayAnchor<Day>.Cell(day: day, bounds: bounds) : nil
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
            proxy.frame(in: .named(TappedDay.cardSpace)).minY)
        tappedDay.roomBelow =
            max(
                proxy.bounds(of: .named(TappedDay.pageSpace))?.maxY ?? 0,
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
            day.mark(size: markSize)
        }
        .environment(
            \.colorScheme,
            isTapped ? (day.isToday || colorScheme == .light ? .dark : .light) : colorScheme)
    }
}

/// A day's bubble, drawn like the graph's own: what the page says of the day over its date. Hidden
/// from VoiceOver, which hears the day itself say it.
private struct BubbleFrame<Content: View>: View {
    let dayInWords: String
    @ViewBuilder let content: Content

    var body: some View {
        VStack(spacing: 2) {
            content
            Text(dayInWords)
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

/// What the tapped day was or held: the word, the reason or note and where a due day came from. A
/// note is cut at six lines, its card below having it whole; a reason is never cut.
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
        BubbleFrame(dayInWords: readOut.dayInWords) {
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
        }
    }
}

/// The tapped day of a happening: a line for each occurrence, its time in a column left of its note,
/// the note cut at two lines, the list below having it whole. At an accessibility text size a note
/// stands under its time.
private struct OccurrencesBubble: View {
    let day: HappeningLookBack.Day

    @Environment(\.dynamicTypeSize) private var dynamicTypeSize

    var body: some View {
        BubbleFrame(dayInWords: day.dayInWords) {
            if dynamicTypeSize.isAccessibilitySize {
                VStack(alignment: .leading, spacing: 4) {
                    ForEach(Array(day.occurrences.enumerated()), id: \.offset) { _, occurrence in
                        VStack(alignment: .leading, spacing: 0) {
                            time(occurrence)
                            note(occurrence)
                        }
                    }
                }
            } else {
                Grid(alignment: .leadingFirstTextBaseline, horizontalSpacing: 8, verticalSpacing: 4) {
                    ForEach(Array(day.occurrences.enumerated()), id: \.offset) { _, occurrence in
                        GridRow {
                            time(occurrence)
                            note(occurrence)
                        }
                    }
                }
            }
        }
    }

    private func time(_ occurrence: HappeningLookBack.SaidOccurrence) -> some View {
        Text(occurrence.timeInWords)
            .font(.footnote.monospacedDigit())
            .fixedSize()
    }

    @ViewBuilder
    private func note(_ occurrence: HappeningLookBack.SaidOccurrence) -> some View {
        if let note = occurrence.note {
            Text(note)
                .font(.footnote)
                .multilineTextAlignment(.leading)
                .lineLimit(2)
        }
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
/// missed a ring, declined a dash, an arrow for a day a shift took a due day from, and nothing
/// for any other day not due or with no outcome, its place kept.
struct OutcomeMark: View {
    let outcome: DayOutcome?
    var dueDayWent: ShiftDirection?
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
                if let dueDayWent {
                    ShiftArrow(direction: dueDayWent, lineWidth: size * 0.16)
                        .stroke(
                            Color.secondary,
                            style: StrokeStyle(
                                lineWidth: size * 0.16, lineCap: .round, lineJoin: .round))
                } else {
                    Color.clear
                }
            }
        }
        .frame(width: size, height: size)
    }
}

/// An arrow across its frame, pointing right for later and left for earlier, drawn in from the
/// edges by half its stroke.
private struct ShiftArrow: Shape {
    let direction: ShiftDirection
    let lineWidth: CGFloat

    func path(in rect: CGRect) -> Path {
        let inner = rect.insetBy(dx: lineWidth / 2, dy: lineWidth / 2)
        let (tail, tip) =
            direction == .later ? (inner.minX, inner.maxX) : (inner.maxX, inner.minX)
        let head = inner.height * 0.4
        let back = direction == .later ? tip - head : tip + head
        var path = Path()
        path.move(to: CGPoint(x: tail, y: inner.midY))
        path.addLine(to: CGPoint(x: tip, y: inner.midY))
        path.move(to: CGPoint(x: back, y: inner.midY - head))
        path.addLine(to: CGPoint(x: tip, y: inner.midY))
        path.addLine(to: CGPoint(x: back, y: inner.midY + head))
        return path
    }
}

/// How often a happening came on a day: a dot for once, and from twice a larger one with the number
/// in it, which widens from ten. Every mark stands in a place as high as the larger dot, so that the
/// numbers of a row keep one line. Drawn in the text colour, never green: green says kept. The
/// number is drawn in `numberColor`, that of what the mark stands on: a card, or the week's page.
struct TimesMark: View {
    let times: Int
    let size: CGFloat
    var numberColor = Color(.secondarySystemGroupedBackground)

    /// The larger dot, 15 pt where the smaller is 11.
    private var large: CGFloat { size * 15 / 11 }

    var body: some View {
        Group {
            if times > 1 {
                Text(String(times))
                    .font(.system(size: large * 0.7, weight: .semibold).monospacedDigit())
                    .foregroundStyle(numberColor)
                    .fixedSize()
                    .padding(.horizontal, large * 0.15)
                    .frame(minWidth: large, minHeight: large, maxHeight: large)
                    .background(Color.primary, in: Capsule())
            } else {
                Circle()
                    .fill(times == 1 ? Color.primary : Color.clear)
                    .frame(width: size, height: size)
            }
        }
        .frame(height: large)
    }
}
