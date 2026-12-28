/// The one reading of a day, from which a look-back's fractions and its month calendars are both
/// formed — `openspec/changes/add-month-calendar/design.md` § *One reading of a day, which the
/// fractions count*.
enum DayReading: Hashable, Sendable {
    case uncounted
    case stillDue
    case outcome(DayOutcome)
}
