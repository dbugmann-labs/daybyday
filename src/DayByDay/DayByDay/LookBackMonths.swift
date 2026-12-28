import DayByDayKit
import SwiftUI

/// The months of a look-back under the heading "Months", newest first: a month line each, and
/// under an open one its calendar and week lines. Draws what `LookBack.Month` hands it and states
/// no rule of its own — `openspec/changes/add-month-calendar/design.md` § *The shell* and § *What
/// the shell draws*.
///
/// A view of its own because it holds which months are open: opening or shutting one evaluates
/// this `body` and never `LookBackView`'s, which walks every day to form the look-back. The
/// months stack lazily, so a long history draws no more than is near the screen.
struct LookBackMonths: View {
    let months: [LookBack.Month]

    /// The open months by name: the newest at the start of a visit, and a month that becomes the
    /// newest while the page is up, as where the app comes back in a new month. Every other month
    /// stays as a hand left it, a shut newest among them. Nothing is kept between visits.
    @State private var openMonths: Set<String>
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize

    init(months: [LookBack.Month]) {
        self.months = months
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
                            MonthCalendarCard(month: month)
                                .padding(.bottom, 14)
                        } else {
                            Divider()
                                .padding(.horizontal)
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

    @ScaledMetric(relativeTo: .body) private var scaledMarkSize: CGFloat = 11

    private var markSize: CGFloat { min(scaledMarkSize, 18) }

    var body: some View {
        VStack(spacing: 0) {
            Grid(horizontalSpacing: 0, verticalSpacing: 6) {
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
                                cell(day)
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
    }

    private func cell(_ day: LookBack.Day) -> some View {
        VStack(spacing: 2) {
            Text(String(day.number))
                .monospacedDigit()
                .foregroundStyle(day.isToday ? Color.accentColor : Color.primary)
            OutcomeMark(outcome: day.outcome, size: markSize)
        }
        .opacity(day.isCounted ? 1 : 0.5)
        .frame(maxWidth: .infinity)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(day.inWords)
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
