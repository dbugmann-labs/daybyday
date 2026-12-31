import DayByDayKit

/// The lines a look-back's months hold, read off in order: each month's line, where it has one.
extension LookBack {
    enum Line: Hashable {
        case month(inWords: String, fraction: String, declinedInWords: String? = nil)
    }

    var lines: [Line] {
        months.compactMap { month in
            month.fraction.map {
                .month(
                    inWords: month.inWords, fraction: $0, declinedInWords: month.declinedInWords)
            }
        }
    }
}
