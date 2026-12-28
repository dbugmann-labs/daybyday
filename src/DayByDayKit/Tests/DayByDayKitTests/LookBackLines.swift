import DayByDayKit

/// The lines a look-back's months hold, read off in order: each month's line, where it has one,
/// then its week lines.
extension LookBack {
    enum Line: Hashable {
        case month(inWords: String, fraction: String, declinedInWords: String? = nil)
        case week(inWords: String, fraction: String)
    }

    var lines: [Line] {
        months.flatMap { month in
            var lines: [Line] = []
            if let fraction = month.fraction {
                lines.append(
                    .month(
                        inWords: month.inWords, fraction: fraction,
                        declinedInWords: month.declinedInWords))
            }
            return lines + month.weeks.map { .week(inWords: $0.inWords, fraction: $0.fraction) }
        }
    }
}
