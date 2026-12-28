import Foundation
import Testing

@testable import DayByDayKit

private let januaryFirst = keepingDate(2026, 1, 1)

/// A commitment on a schedule of the `day`th of the month, kept from 1 January 2026.
private func monthly(
    _ name: String, on day: Int = 25, from keptFrom: CalendarDate = januaryFirst,
    kind: Commitment.Kind = .tick
) -> Commitment {
    Commitment(
        name: name, schedule: .dayOfMonth(DayOfMonth(day: day)!), keptFrom: keptFrom, kind: kind)!
}

private func finances() -> Commitment {
    monthly("Finances")
}

/// Fresh places holding "Finances" with days away over it from `first` through `last`.
private func financesAway(from first: CalendarDate, through last: CalendarDate) throws -> KeepingPlaces {
    let places = KeepingPlaces()
    let finances = finances()
    let store = try RosterStore(at: places.roster)
    try store.add(finances)
    var away = store.roster
    away.sayDaysAway(named: nil, from: first, through: last, over: [finances])
    try store.replace(with: away)
    return places
}

/// The rows of a day screen opened as of `today` at `places`, a roster already kept there.
@MainActor
private func rows(asOf today: CalendarDate, at places: KeepingPlaces) -> [DayView.Row] {
    keepingScreen(asOf: today, at: places).dayView.rows
}

@MainActor
@Test("a day-of-month due day waits until the day before the next one, in the next month too, and is let go on it")
func aDayOfMonthDueDayWaitsUntilTheDayBeforeTheNextOneInTheNextMonthTooAndIsLetGoOnIt() {
    func rows(of commitment: Commitment, asOf today: CalendarDate) -> [DayView.Row] {
        keepingScreen(of: [commitment], asOf: today, at: KeepingPlaces()).dayView.rows
    }

    for today in [keepingDate(2026, 12, 26), keepingDate(2027, 1, 24)] {
        #expect(rows(of: finances(), asOf: today).map(\.isWaiting) == [true])
        #expect(rows(of: finances(), asOf: today).map(\.rhythmInWords) == ["since Fri 25 Dec"])
    }

    let due = rows(of: finances(), asOf: keepingDate(2027, 1, 25))
    #expect(due.map(\.isWaiting) == [false])
    #expect(due.map(\.rhythmInWords) == ["The 25th"])

    let after = rows(of: finances(), asOf: keepingDate(2027, 1, 26))
    #expect(after.map(\.isWaiting) == [true])
    #expect(after.map(\.rhythmInWords) == ["since Mon 25 Jan"])

    let onTheLast = monthly("Finances", on: 31)
    let march30 = rows(of: onTheLast, asOf: keepingDate(2027, 3, 30))
    #expect(march30.map(\.isWaiting) == [true])
    #expect(march30.map(\.rhythmInWords) == ["since Sun 28 Feb"])
    #expect(rows(of: onTheLast, asOf: keepingDate(2027, 3, 31)).map(\.isWaiting) == [false])
}

@MainActor
@Test("a day-of-month due day does not wait once a later one was kept, declined, short of its target or shifted away")
func aDayOfMonthDueDayDoesNotWaitOnceALaterOneWasKeptDeclinedShortOfItsTargetOrShiftedAway() throws {
    let places = KeepingPlaces()
    let finances = finances()
    let rent = monthly("Rent")
    let savings = monthly("Savings", kind: .total(target: Commitment.Target(140)!))
    let taxes = monthly("Taxes")
    let dueDay = keepingDate(2027, 1, 25)
    let records = try RecordStore(at: places.record)
    try records.add(Tick(finances, on: dueDay)!)
    try records.add(Decline(for: rent, on: dueDay, reason: nil)!)
    try records.add(Addition(37, for: savings, on: dueDay)!)
    let store = try RosterStore(at: places.roster)
    for commitment in [finances, rent, savings, taxes] {
        try store.add(commitment)
    }
    #expect(try store.shift(taxes, from: dueDay, to: keepingDate(2027, 2, 5)))

    #expect(rows(asOf: keepingDate(2027, 1, 28), at: places).isEmpty)
}

@MainActor
@Test("a day-of-month due day waits on while the next one is shifted, until the day that one left or was put on comes")
func aDayOfMonthDueDayWaitsOnWhileTheNextOneIsShiftedUntilTheDayThatOneLeftOrWasPutOnComes() throws {
    let finances = finances()
    let dueDay = keepingDate(2027, 1, 25)
    func places(shiftedTo landing: CalendarDate) throws -> KeepingPlaces {
        let places = KeepingPlaces()
        let store = try RosterStore(at: places.roster)
        try store.add(finances)
        #expect(try store.shift(finances, from: dueDay, to: landing))
        return places
    }

    let later = try places(shiftedTo: keepingDate(2027, 1, 27))
    let sunday = rows(asOf: keepingDate(2027, 1, 24), at: later)
    #expect(sunday.map(\.isWaiting) == [true])
    #expect(sunday.map(\.rhythmInWords) == ["since Fri 25 Dec"])
    let monday = rows(asOf: dueDay, at: later)
    #expect(monday.map(\.isWaiting) == [false])
    #expect(monday.map(\.rhythmInWords) == ["to Wed 27 Jan"])
    #expect(rows(asOf: keepingDate(2027, 1, 26), at: later).isEmpty)
    let wednesday = rows(asOf: keepingDate(2027, 1, 27), at: later)
    #expect(wednesday.map(\.isWaiting) == [false])
    #expect(wednesday.map(\.rhythmInWords) == ["from Mon 25 Jan"])

    let earlier = try places(shiftedTo: keepingDate(2027, 1, 20))
    let before = rows(asOf: keepingDate(2027, 1, 19), at: earlier)
    #expect(before.map(\.isWaiting) == [true])
    #expect(before.map(\.rhythmInWords) == ["since Fri 25 Dec"])
    #expect(rows(asOf: keepingDate(2027, 1, 20), at: earlier).map(\.isWaiting) == [false])
    for today in [dueDay, keepingDate(2027, 1, 26)] {
        let after = rows(asOf: today, at: earlier)
        #expect(after.map(\.isWaiting) == [true])
        #expect(after.map(\.rhythmInWords) == ["since Wed 20 Jan"])
    }
}

@MainActor
@Test("a day-of-month due day waits no longer once its commitment's day, rhythm or range is changed, or it is taken up again on a later day")
func aDayOfMonthDueDayWaitsNoLongerOnceItsCommitmentsDayRhythmOrRangeIsChangedOrItIsTakenUpAgainOnALaterDay() throws {
    let places = KeepingPlaces()
    let finances = finances()
    let rent = monthly("Rent")
    let weight = monthly(
        "Weight", kind: .number(range: Commitment.Range(lowest: 40, highest: 150)!))
    let taxes = monthly("Taxes")
    let store = try RosterStore(at: places.roster)
    for commitment in [finances, rent, weight, taxes] {
        try store.add(commitment)
    }
    let monday = keepingDate(2026, 12, 28)
    let tuesday = keepingDate(2026, 12, 29)
    func commitmentsScreen(asOf today: CalendarDate) -> CommitmentsScreen {
        CommitmentsScreen(
            asOf: today, keepingRosterAt: places.roster, keepingRecordAt: places.record,
            keepingOneOffsAt: places.oneOffs)
    }

    let onMonday = commitmentsScreen(asOf: monday)
    #expect(
        onMonday.change(
            finances, toName: "Finances", on: .dayOfMonth(10),
            keptFrom: januaryFirst, under: nil) == nil)
    #expect(
        onMonday.change(
            rent, toName: "Rent", on: .everyNDays(14), keptFrom: januaryFirst, under: nil) == nil)
    #expect(
        onMonday.change(
            weight, toName: "Weight", on: .dayOfMonth(25),
            keptFrom: januaryFirst, under: nil, lowest: "40", highest: "200") == nil)
    onMonday.askToStopKeeping(taxes)
    #expect(onMonday.confirmStopKeeping() == nil)
    let onTuesday = commitmentsScreen(asOf: tuesday)
    #expect(onTuesday.keepAgain(try #require(onTuesday.stopped.first)) == nil)

    let changed = rows(asOf: tuesday, at: places)
    #expect(changed.map(\.name) == ["Rent"])
    #expect(changed.map(\.isWaiting) == [true])
    #expect(changed.map(\.rhythmInWords) == ["since Mon 28 Dec"])

    let keptFromMonday = monthly("Finances", from: monday)
    #expect(
        keepingScreen(of: [keptFromMonday], asOf: tuesday, at: KeepingPlaces()).dayView.rows.isEmpty)
}

@MainActor
@Test("a day-of-month due day waits again after days away that hid no due day")
func aDayOfMonthDueDayWaitsAgainAfterDaysAwayThatHidNoDueDay() throws {
    let places = try financesAway(
        from: keepingDate(2026, 12, 29), through: keepingDate(2027, 1, 5))

    for today in [keepingDate(2026, 12, 28), keepingDate(2027, 1, 6)] {
        let waiting = rows(asOf: today, at: places)
        #expect(waiting.map(\.isWaiting) == [true])
        #expect(waiting.map(\.rhythmInWords) == ["since Fri 25 Dec"])
    }
    #expect(rows(asOf: keepingDate(2026, 12, 29), at: places).isEmpty)
    #expect(rows(asOf: keepingDate(2027, 1, 5), at: places).isEmpty)
}

@MainActor
@Test("a day-of-month due day waits past days away that hid the next one, until one no days away hide comes")
func aDayOfMonthDueDayWaitsPastDaysAwayThatHidTheNextOneUntilOneNoDaysAwayHideComes() throws {
    let places = try financesAway(
        from: keepingDate(2027, 1, 20), through: keepingDate(2027, 1, 31))

    #expect(rows(asOf: keepingDate(2027, 1, 25), at: places).isEmpty)
    for today in [keepingDate(2027, 2, 1), keepingDate(2027, 2, 24)] {
        let waiting = rows(asOf: today, at: places)
        #expect(waiting.map(\.isWaiting) == [true])
        #expect(waiting.map(\.rhythmInWords) == ["since Fri 25 Dec"])
    }
    #expect(rows(asOf: keepingDate(2027, 2, 25), at: places).map(\.isWaiting) == [false])

    let overDecember = try financesAway(
        from: keepingDate(2026, 12, 20), through: keepingDate(2026, 12, 27))
    let waiting = rows(asOf: keepingDate(2026, 12, 28), at: overDecember)
    #expect(waiting.map(\.isWaiting) == [true])
    #expect(waiting.map(\.rhythmInWords) == ["since Wed 25 Nov"])
}

@MainActor
@Test("a tick on a waiting day-of-month row moves its due day to the today, and no other due day")
func aTickOnAWaitingDayOfMonthRowMovesItsDueDayToTheTodayAndNoOtherDueDay() throws {
    let places = KeepingPlaces()
    let today = keepingDate(2026, 12, 28)
    let day = keepingScreen(of: [finances()], asOf: today, at: places)

    try day.tick(day.dayView.rows[0])

    #expect(day.dayView.rows.map(\.isKept) == [true])
    #expect(day.dayView.rows.map(\.isWaiting) == [false])
    #expect(day.dayView.rows.map(\.rhythmInWords) == ["from Fri 25 Dec"])

    let again = keepingScreen(asOf: today, at: places)
    #expect(keepingWords(again, on: keepingDate(2026, 12, 25)) == ["to Mon 28 Dec"])
    #expect(keepingWords(again, on: keepingDate(2027, 1, 25)) == ["The 25th"])
    #expect(keepingWords(again, on: keepingDate(2027, 1, 28)).isEmpty)
}

@MainActor
@Test("a day-of-month due day is kept where it waits after a shift, in the next month or on the day it had left, and both shifts stand")
func aDayOfMonthDueDayIsKeptWhereItWaitsAfterAShiftInTheNextMonthOrOnTheDayItHadLeftAndBothShiftsStand() throws {
    let christmas = keepingDate(2026, 12, 25)
    func places(shiftedTo landing: CalendarDate) throws -> KeepingPlaces {
        let places = KeepingPlaces()
        let store = try RosterStore(at: places.roster)
        let finances = finances()
        try store.add(finances)
        #expect(try store.shift(finances, from: christmas, to: landing))
        return places
    }

    let intoJanuary = try places(shiftedTo: keepingDate(2027, 1, 2))
    let january = keepingDate(2027, 1, 5)
    let day = keepingScreen(asOf: january, at: intoJanuary)
    #expect(day.dayView.rows.map(\.rhythmInWords) == ["since Sat 2 Jan"])
    try day.tick(day.dayView.rows[0])
    let again = keepingScreen(asOf: january, at: intoJanuary)
    #expect(again.dayView.rows.map(\.isKept) == [true])
    #expect(again.dayView.rows.map(\.rhythmInWords) == ["from Sat 2 Jan"])
    #expect(keepingWords(again, on: christmas) == ["to Sat 2 Jan"])
    #expect(keepingWords(again, on: keepingDate(2027, 1, 2)) == ["to Tue 5 Jan"])
    #expect(keepingWords(again, on: keepingDate(2027, 1, 25)) == ["The 25th"])

    let earlier = try places(shiftedTo: keepingDate(2026, 12, 22))
    let onTheDayItLeft = keepingScreen(asOf: christmas, at: earlier)
    #expect(onTheDayItLeft.dayView.rows.map(\.rhythmInWords) == ["since Tue 22 Dec"])
    try onTheDayItLeft.tick(onTheDayItLeft.dayView.rows[0])
    let reopened = keepingScreen(asOf: christmas, at: earlier)
    #expect(reopened.dayView.rows.map(\.isKept) == [true])
    #expect(reopened.dayView.rows.map(\.rhythmInWords) == ["from Tue 22 Dec"])
    #expect(keepingWords(reopened, on: keepingDate(2026, 12, 22)) == ["to Fri 25 Dec"])
}

@MainActor
@Test("a kept waiting day-of-month row unticked puts its due day back though a later one is kept or shifted, and not once the rhythm is changed")
func aKeptWaitingDayOfMonthRowUntickedPutsItsDueDayBackThoughALaterOneIsKeptOrShiftedAndNotOnceTheRhythmIsChanged() throws {
    let monday = keepingDate(2026, 12, 28)
    let christmas = keepingDate(2026, 12, 25)
    let january = keepingDate(2027, 1, 25)
    func keptOnMonday() throws -> (places: KeepingPlaces, day: DayScreen) {
        let places = KeepingPlaces()
        let day = keepingScreen(of: [finances()], asOf: monday, at: places)
        try day.tick(day.dayView.rows[0])
        return (places, day)
    }

    let (_, later) = try keptOnMonday()
    later.shown(asOf: january)
    try later.tick(later.dayView.rows[0])
    later.showDay(monday)
    try later.tick(later.dayView.rows[0])
    #expect(later.dayView.rows.isEmpty)
    later.showDay(christmas)
    #expect(later.dayView.rows.map(\.rhythmInWords) == ["The 25th"])
    #expect(later.dayView.rows.map(\.isKept) == [false])
    later.showDay(january)
    #expect(later.dayView.rows.map(\.isKept) == [true])

    let (_, shifted) = try keptOnMonday()
    shifted.showDay(january)
    try shifted.shift(shifted.dayView.rows[0], to: keepingDate(2027, 1, 27))
    shifted.showDay(monday)
    try shifted.tick(shifted.dayView.rows[0])
    #expect(shifted.dayView.rows.map(\.isWaiting) == [true])
    #expect(shifted.dayView.rows.map(\.rhythmInWords) == ["since Fri 25 Dec"])

    let (places, _) = try keptOnMonday()
    let fourth = keepingDate(2027, 1, 4)
    let commitments = CommitmentsScreen(
        asOf: fourth, keepingRosterAt: places.roster, keepingRecordAt: places.record,
        keepingOneOffsAt: places.oneOffs)
    #expect(
        commitments.change(
            try #require(commitments.kept.first), toName: "Finances", on: .dayOfMonth(10),
            keptFrom: januaryFirst, under: nil) == nil)
    let changed = keepingScreen(asOf: fourth, at: places)
    changed.showDay(monday)
    try changed.tick(changed.dayView.rows[0])
    #expect(changed.dayView.rows.map(\.isKept) == [false])
    #expect(changed.dayView.rows.map(\.rhythmInWords) == ["from Fri 25 Dec"])
}

@MainActor
@Test("a waiting day-of-month row a shift had moved offers every day its due day's own row offers")
func aWaitingDayOfMonthRowAShiftHadMovedOffersEveryDayItsDueDaysOwnRowOffers() throws {
    let places = KeepingPlaces()
    let finances = finances()
    let landing = keepingDate(2027, 1, 20)
    let store = try RosterStore(at: places.roster)
    try store.add(finances)
    #expect(try store.shift(finances, from: keepingDate(2026, 12, 25), to: landing))

    let day = keepingScreen(asOf: keepingDate(2027, 1, 22), at: places)
    #expect(day.dayView.rows.map(\.rhythmInWords) == ["since Wed 20 Jan"])
    let offered = day.shiftDays(for: day.dayView.rows[0])
    #expect(offered.count == 59)
    #expect(offered.first?.date == keepingDate(2026, 11, 26))
    #expect(offered.first?.words == "Thu 26 Nov")
    #expect(offered.last?.date == keepingDate(2027, 1, 24))
    #expect(offered.last?.words == "Sun 24 Jan")

    day.showDay(landing)
    #expect(day.shiftDays(for: day.dayView.rows[0]) == offered)
}
