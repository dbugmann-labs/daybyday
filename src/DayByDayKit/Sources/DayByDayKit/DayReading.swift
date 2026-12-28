/// The one reading of a day, from which a look-back's fractions and its month calendars are both
/// formed — `openspec/changes/add-month-calendar/design.md` § *One reading of a day, which the
/// fractions count*.
enum DayReading: Hashable, Sendable {
    case uncounted
    case stillDue
    case outcome(DayOutcome)

    /// The reading of `day` in the era holding it, `era` — `nil` on a day of a gap and on a day
    /// days away hide, which the look-back does not count.
    init(of day: CalendarDate, in era: WeekQuota.Link?, asOf today: CalendarDate, history: History) {
        guard let era else {
            self = .uncounted
            return
        }
        let held = era.commitment(on: day, in: history)
        if !held.isDue(on: day) {
            self = .outcome(.notDue)
        } else if history.isKept(held, on: day) {
            self = .outcome(.kept)
        } else if case .weeklyQuota = held.schedule {
            // A quota owes its week and no day of it.
            self = .outcome(.notDue)
        } else if history.decline(for: held, on: day) != nil {
            self = .outcome(.declined)
        } else if day.days(until: today) > 0 {
            self = .outcome(.missed)
        } else {
            self = .stillDue
        }
    }
}
