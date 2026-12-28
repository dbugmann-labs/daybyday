extension Roster {
    /// The day of `commitment` waiting on `today`: the latest due day before it of a commitment
    /// counted every N days or on a day of the month that is not due on `today`, or `nil` where
    /// none waits. Every N days waits for fewer days than its interval; a day of the month waits
    /// until its next due day comes. ADR-1070.
    func waitingDay(
        of commitment: Commitment, on today: CalendarDate, recordedIn history: History
    ) -> CalendarDate? {
        guard let newest = entries.first(where: { $0.commitment.identity == commitment.identity }),
            newest.holds(today)
        else {
            return nil
        }
        // How many days a due day may wait: any longer on every N days and it would stand past
        // the day its next due day would have been. A month has no count to bound it, so there
        // the search ends at the latest due day, which a day that days away hid never is.
        let limit: Int?
        switch newest.commitment.schedule {
        case .everyNDays(let interval, from: _):
            limit = interval.days
        case .dayOfMonth:
            limit = nil
        case .weekdays, .weeklyQuota:
            return nil
        }
        guard !hides(commitment.identity, on: today),
            let held = read(newest, on: today, recordedIn: history), !held.isDue(on: today)
        else {
            return nil
        }

        var day = today.adding(days: -1)
        while let asked = day, newest.commitment.keptFrom.days(until: asked) >= 0,
            limit.map({ asked.days(until: today) < $0 }) ?? true
        {
            // Read as days away leave that day: a hidden one is no due day, and a count begun
            // again after them runs from there.
            if let then = read(newest, on: asked, recordedIn: history), then.isDue(on: asked) {
                return standsAfter(asked, through: today, of: commitment, recordedIn: history)
                    || history.holdsRecord(of: commitment, on: asked) ? nil : asked
            }
            day = asked.adding(days: -1)
        }
        return nil
    }

    /// Whether anything of `commitment` stands after its due day on `day` that keeps that day from
    /// waiting, or from being put back. An era kept from a later day does on either rhythm. On
    /// every N days so does anything moving that due day would move what it stands on: a shift
    /// with a day after it, but the one that put the due day there or took it away, or a record on
    /// a later day. A month counts from nothing, so there only a shift that took a due day from a
    /// day after `day`, up to `last`, does, that due day having come: none where `last` is `day`.
    func standsAfter(
        _ day: CalendarDate, through last: CalendarDate, of commitment: Commitment,
        recordedIn history: History
    ) -> Bool {
        let eras = eras(of: commitment)
        if eras.contains(where: { day.days(until: $0.keptFrom) > 0 }) {
            return true
        }
        if case .dayOfMonth? = eras.first?.schedule {
            return eras.first?.shifts.contains { from, to in
                to != day && day.days(until: from) > 0 && from.days(until: last) >= 0
            } ?? false
        }
        let shiftAfter = eras.first?.shifts.contains { from, to in
            from != day && to != day && (day.days(until: from) > 0 || day.days(until: to) > 0)
        } ?? false
        return shiftAfter
            || history.datesRecorded(for: commitment).contains { day.days(until: $0) > 0 }
    }

    /// Takes back every shift a keeping made onto a day `history` holds no record of, as
    /// `takeBackKeeping` takes back one, and answers whether any was. Latest first, so that a
    /// keeping standing on an earlier one is out of the way before that one is asked about.
    mutating func takeBackUnkeptKeepings(recordedIn history: History) -> Bool {
        var tookBack = false
        for commitment in entries.map(\.commitment) {
            guard let newest = eras(of: commitment).first else {
                continue
            }
            let days = newest.keepings.compactMap { newest.shifts[$0] }
                .sorted { $1.days(until: $0) > 0 }
            for day in days where takeBackKeeping(of: commitment, on: day, recordedIn: history) {
                tookBack = true
            }
        }
        return tookBack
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
