extension Roster {
    /// The day of `commitment` waiting on `today`: the latest due day before it of a commitment
    /// counted every N days that is not due on `today`, or `nil` where none waits. ADR-1070.
    func waitingDay(
        of commitment: Commitment, on today: CalendarDate, recordedIn history: History
    ) -> CalendarDate? {
        guard let newest = entries.first(where: { $0.commitment.identity == commitment.identity }),
            newest.holds(today),
            case .everyNDays = newest.commitment.schedule,
            !hides(commitment.identity, on: today),
            let held = read(newest, on: today, recordedIn: history), !held.isDue(on: today)
        else {
            return nil
        }

        var day = today.adding(days: -1)
        while let asked = day, newest.commitment.keptFrom.days(until: asked) >= 0 {
            // Read as days away leave that day: a hidden one is no due day, and a count begun
            // again after them runs from there.
            if let then = read(newest, on: asked, recordedIn: history), then.isDue(on: asked) {
                // Moving the due day under anything standing after it would move what that
                // stands on. An era kept from a later day ends the search above.
                let shiftAfter = newest.commitment.shifts.contains { from, to in
                    to != asked && (asked.days(until: from) > 0 || asked.days(until: to) > 0)
                }
                let recordAfter = history.datesRecorded(for: commitment).contains {
                    asked.days(until: $0) > 0
                }
                return shiftAfter || recordAfter || history.holdsRecord(of: commitment, on: asked)
                    ? nil : asked
            }
            day = asked.adding(days: -1)
        }
        return nil
    }

    /// The day waiting on `today` of every commitment this roster holds that has one.
    func waitingDays(
        on today: CalendarDate, recordedIn history: History
    ) -> [Commitment.Identity: CalendarDate] {
        var waiting: [Commitment.Identity: CalendarDate] = [:]
        for entry in entries {
            waiting[entry.commitment.identity] = waitingDay(
                of: entry.commitment, on: today, recordedIn: history)
        }
        return waiting
    }
}
