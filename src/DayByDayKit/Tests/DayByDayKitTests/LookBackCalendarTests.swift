import Foundation
import Testing

@testable import DayByDayKit

private func date(_ year: Int, _ month: Int, _ day: Int) -> CalendarDate {
    CalendarDate(year: year, month: month, day: day)!
}

private let gymDays: Schedule = .weekdays([.monday, .wednesday, .saturday])
private let everyDay: Schedule = .weekdays([
    .monday, .tuesday, .wednesday, .thursday, .friday, .saturday, .sunday,
])

private func times(_ count: Int) -> Schedule {
    .weeklyQuota(WeeklyQuota(timesPerWeek: count)!)
}

private func commitment(
    _ name: String = "Gym", _ schedule: Schedule = gymDays,
    keptFrom: CalendarDate = date(2026, 1, 1), kind: Commitment.Kind = .tick
) -> Commitment {
    Commitment(name: name, schedule: schedule, keptFrom: keptFrom, kind: kind)!
}

private let lenses = commitment(
    "Contact lenses", .everyNDays(DayInterval(days: 14)!, from: date(2026, 8, 25)),
    keptFrom: date(2026, 8, 25))

/// A roster file and a record file under one fresh temporary directory.
private struct Places {
    let roster: URL
    let record: URL
    let oneOffs: URL

    init() {
        let directory = FileManager.default.temporaryDirectory
            .appendingPathComponent(UUID().uuidString, isDirectory: true)
        roster = directory.appendingPathComponent("roster.json")
        record = directory.appendingPathComponent("record.json")
        oneOffs = directory.appendingPathComponent("oneoffs.json")
    }

    /// A commitments screen opened at these places as of `today`.
    @MainActor
    func screen(asOf today: CalendarDate) -> CommitmentsScreen {
        CommitmentsScreen(
            asOf: today, keepingRosterAt: roster, keepingRecordAt: record,
            keepingOneOffsAt: oneOffs)
    }
}

/// The look-back at `held`, kept until `keptUntil` where it is stopped, as of `today`, over what
/// `record` keeps.
@MainActor
private func lookBack(
    at held: Commitment, keptUntil: CalendarDate? = nil, asOf today: CalendarDate,
    record: (RecordStore) throws -> Void = { _ in }
) throws -> LookBack {
    let places = Places()
    let roster = try RosterStore(at: places.roster)
    try roster.add(held)
    if let keptUntil {
        try roster.retire(held, keptUntil: keptUntil)
    }
    try record(try RecordStore(at: places.record))
    return try #require(places.screen(asOf: today).lookBack(at: held))
}

/// The look-back at the newest of a chain of two eras, the older kept until `until`.
@MainActor
private func lookBack(
    older: Commitment, until: CalendarDate, newer: Commitment, asOf today: CalendarDate,
    record: (RecordStore) throws -> Void = { _ in }
) throws -> LookBack {
    let places = Places()
    let roster = try RosterStore(at: places.roster)
    try roster.add(older)
    try roster.put(era: newer, on: older, keptUntil: until, under: nil)
    try record(try RecordStore(at: places.record))
    return try #require(places.screen(asOf: today).lookBack(at: newer))
}

private func names(_ lookBack: LookBack) -> [String] {
    lookBack.months.map(\.inWords)
}

private func month(_ lookBack: LookBack, _ inWords: String) throws -> LookBack.Month {
    try #require(lookBack.months.first { $0.inWords == inWords })
}

/// The day numbers of each row, `nil` for a place holding no day.
private func places(_ month: LookBack.Month) -> [[Int?]] {
    month.rows.map { row in row.map { $0?.number } }
}

@MainActor
@Test(
    "a look-back at a commitment of any kind says a month calendar for each month since the day it is kept from, newest first"
)
func aLookBackAtACommitmentOfAnyKindSaysAMonthCalendarForEachMonth() throws {
    let today = date(2026, 3, 15)
    let since = ["March 2026", "February 2026", "January 2026"]

    #expect(names(try lookBack(at: commitment(), asOf: today)) == since)
    #expect(names(try lookBack(at: commitment("Gym", times(3)), asOf: today)) == since)

    let total = Commitment.Kind.total(target: Commitment.Target(120)!)
    for kind in [Commitment.Kind.number(range: nil), total, .note] {
        let said = try lookBack(at: commitment("Gym", everyDay, kind: kind), asOf: today)
        #expect(names(said) == since)
        #expect(said.graph == nil)
        #expect(said.notes.isEmpty)
        #expect(said.lines.isEmpty)
    }
}

@MainActor
@Test("a stopped commitment's month calendars end with the month of the day it was kept until")
func aStoppedCommitmentsMonthCalendarsEndWithTheMonthOfTheDayItWasKeptUntil() throws {
    let stopped = try lookBack(
        at: commitment(), keptUntil: date(2026, 2, 28), asOf: date(2026, 3, 15))

    #expect(names(stopped) == ["February 2026", "January 2026"])
}

@MainActor
@Test("a look-back at a commitment kept from a day after today says no month calendar")
func aLookBackAtACommitmentKeptFromADayAfterTodaySaysNoMonthCalendar() throws {
    let today = date(2026, 3, 15)
    let april = date(2026, 4, 1)

    #expect(try lookBack(at: commitment(keptFrom: april), asOf: today).months.isEmpty)

    let weight = commitment("Weight", everyDay, keptFrom: april, kind: .number(range: nil))
    #expect(try lookBack(at: weight, asOf: today).months.isEmpty)
}

@MainActor
@Test("a month calendar says every day of its month in the place of its weekday, Monday first")
func aMonthCalendarSaysEveryDayOfItsMonthInThePlaceOfItsWeekday() throws {
    let held = try lookBack(
        at: commitment(keptFrom: date(2026, 2, 1)), asOf: date(2026, 3, 15))

    let march = places(try month(held, "March 2026"))
    #expect(march.count == 6)
    #expect(march.allSatisfy { $0.count == 7 })
    #expect(march.flatMap { $0 }.compactMap { $0 } == Array(1...31))
    #expect(march.first == [nil, nil, nil, nil, nil, nil, 1])
    #expect(march.last == [30, 31, nil, nil, nil, nil, nil])

    let february = places(try month(held, "February 2026"))
    #expect(february.count == 5)
    #expect(february.flatMap { $0 }.compactMap { $0 } == Array(1...28))
    #expect(february.first == [nil, nil, nil, nil, nil, nil, 1])
    #expect(february.last?.last == .some(nil))

    let later = try lookBack(
        at: commitment(keptFrom: date(2026, 6, 1)), asOf: date(2026, 6, 30))
    let june = places(try month(later, "June 2026"))
    #expect(june.count == 5)
    #expect(june.flatMap { $0 }.compactMap { $0 } == Array(1...30))
    #expect(june.first?.first == .some(1))
}

private func day(_ lookBack: LookBack, _ inWords: String, _ number: Int) throws -> LookBack.Day {
    try #require(try month(lookBack, inWords).rows.joined().compactMap { $0 }.first {
        $0.number == number
    })
}

/// The numbers of the month's days saying `outcome`.
private func days(_ lookBack: LookBack, _ inWords: String, _ outcome: DayOutcome) throws -> [Int] {
    try month(lookBack, inWords).rows.joined().compactMap { $0 }
        .filter { $0.outcome == outcome }.map(\.number)
}

private func tick(_ held: Commitment, _ dates: CalendarDate..., in record: RecordStore) throws {
    for day in dates {
        try record.add(try #require(Tick(held, on: day)))
    }
}

private func decline(_ held: Commitment, _ day: CalendarDate, in record: RecordStore) throws {
    try record.add(try #require(Decline(for: held, on: day, reason: nil)))
}

@MainActor
@Test("a month calendar says each day of a weekday set as kept, missed, declined or not due")
func aMonthCalendarSaysEachDayOfAWeekdaySetAsKeptMissedDeclinedOrNotDue() throws {
    let gym = commitment()
    let held = try lookBack(at: gym, asOf: date(2026, 3, 15)) { record in
        try tick(gym, date(2026, 3, 2), date(2026, 3, 7), in: record)
        try decline(gym, date(2026, 3, 4), in: record)
    }

    #expect(try days(held, "March 2026", .kept) == [2, 7])
    #expect(try days(held, "March 2026", .declined) == [4])
    #expect(try days(held, "March 2026", .missed) == [9, 11, 14])
    #expect(try days(held, "March 2026", .notDue) == [1, 3, 5, 6, 8, 10, 12, 13, 15])
}

@MainActor
@Test("a month calendar says a due day of a number or a note that holds nothing as missed")
func aMonthCalendarSaysADueDayOfANumberOrANoteThatHoldsNothingAsMissed() throws {
    let march = date(2026, 3, 1)
    let weight = commitment("Weight", everyDay, keptFrom: march, kind: .number(range: nil))
    let journal = commitment("Journal", everyDay, keptFrom: march, kind: .note)
    let today = date(2026, 3, 4)

    let weighed = try lookBack(at: weight, asOf: today) { record in
        try record.add(try #require(Number(Decimal(string: "72.5")!, for: weight, on: march)))
        try decline(weight, date(2026, 3, 3), in: record)
    }
    let written = try lookBack(at: journal, asOf: today) { record in
        try record.add(try #require(Note("Quiet day.", for: journal, on: march)))
        try decline(journal, date(2026, 3, 3), in: record)
    }

    for held in [weighed, written] {
        #expect(try day(held, "March 2026", 1).outcome == .kept)
        #expect(try day(held, "March 2026", 2).outcome == .missed)
        #expect(try day(held, "March 2026", 3).outcome == .declined)
    }
}

@MainActor
@Test(
    "a month calendar says a day short of its own era's target as missed, whatever the newest target is"
)
func aMonthCalendarSaysADayShortOfItsOwnErasTargetAsMissed() throws {
    let older = commitment(
        "Protein", everyDay, keptFrom: date(2026, 3, 1),
        kind: .total(target: Commitment.Target(120)!))
    let newer = Commitment(
        era: older, schedule: everyDay, keptFrom: date(2026, 3, 4),
        kind: .total(target: Commitment.Target(100)!))!
    let held = try lookBack(
        older: older, until: date(2026, 3, 3), newer: newer, asOf: date(2026, 3, 8)
    ) { record in
        try record.add(try #require(Addition(110, for: older, on: date(2026, 3, 2))))
        try record.add(try #require(Addition(110, for: newer, on: date(2026, 3, 5))))
        try record.add(try #require(Addition(90, for: newer, on: date(2026, 3, 6))))
    }

    #expect(try day(held, "March 2026", 2).outcome == .missed)
    #expect(try day(held, "March 2026", 5).outcome == .kept)
    #expect(try day(held, "March 2026", 6).outcome == .missed)
    #expect(try day(held, "March 2026", 3).outcome == .missed)
}

@MainActor
@Test("a month calendar says an unkept day of a weekly quota as not due and never as missed")
func aMonthCalendarSaysAnUnkeptDayOfAWeeklyQuotaAsNotDue() throws {
    let gym = commitment("Gym", times(3), keptFrom: date(2026, 2, 23))
    let held = try lookBack(at: gym, asOf: date(2026, 3, 15)) { record in
        try tick(gym, date(2026, 3, 9), date(2026, 3, 11), in: record)
    }

    #expect(try days(held, "March 2026", .kept) == [9, 11])
    #expect(try days(held, "March 2026", .notDue) == [1, 2, 3, 4, 5, 6, 7, 8, 10, 12, 13, 14, 15])
    #expect(try days(held, "March 2026", .missed) == [])
    #expect(try days(held, "February 2026", .notDue) == [23, 24, 25, 26, 27, 28])
}

@MainActor
@Test("a month calendar reads each day against the rhythm of the era that holds it")
func aMonthCalendarReadsEachDayAgainstTheRhythmOfTheEraThatHoldsIt() throws {
    let older = commitment()
    let newer = Commitment(
        era: older, schedule: .weekdays([.tuesday, .thursday]), keptFrom: date(2026, 3, 4),
        kind: .tick)!
    let held = try lookBack(
        older: older, until: date(2026, 3, 3), newer: newer, asOf: date(2026, 3, 11)
    ) { record in
        try tick(older, date(2026, 3, 2), in: record)
        try tick(newer, date(2026, 3, 5), in: record)
    }

    #expect(try days(held, "March 2026", .kept) == [2, 5])
    #expect(try days(held, "March 2026", .missed) == [10])
    for number in [3, 4, 7, 9] {
        #expect(try day(held, "March 2026", number).outcome == .notDue)
    }

    let quota = commitment("Gym", times(3), keptFrom: date(2026, 2, 23))
    let weekdays = Commitment(
        era: quota, schedule: gymDays, keptFrom: date(2026, 3, 4), kind: .tick)!
    let second = try lookBack(
        older: quota, until: date(2026, 3, 3), newer: weekdays, asOf: date(2026, 3, 11))

    #expect(try day(second, "March 2026", 2).outcome == .notDue)
    #expect(try day(second, "March 2026", 3).outcome == .notDue)
    for number in [4, 7, 9] {
        #expect(try day(second, "March 2026", number).outcome == .missed)
    }
}

@MainActor
@Test("a month calendar says a shifted due day on the day it landed and the day it came from as not due")
func aMonthCalendarSaysAShiftedDueDayOnTheDayItLanded() throws {
    let places = Places()
    let roster = try RosterStore(at: places.roster)
    try roster.add(commitment(keptFrom: date(2026, 8, 1)))
    try roster.shift(roster.roster.commitments[0], from: date(2026, 8, 31), to: date(2026, 9, 1))
    try tick(
        roster.roster.commitments[0], date(2026, 9, 1), in: try RecordStore(at: places.record))
    let screen = places.screen(asOf: date(2026, 9, 6))
    let gym = try #require(screen.lookBack(at: screen.kept[0]))

    #expect(try day(gym, "September 2026", 1).outcome == .kept)
    #expect(try day(gym, "September 2026", 2).outcome == .missed)
    #expect(try day(gym, "September 2026", 5).outcome == .missed)
    #expect(try day(gym, "August 2026", 31).outcome == .notDue)
    #expect(try day(gym, "August 2026", 29).outcome == .missed)

    let lensPlaces = Places()
    let lensRoster = try RosterStore(at: lensPlaces.roster)
    try lensRoster.add(lenses)
    try lensRoster.shift(
        lensRoster.roster.commitments[0], from: date(2026, 9, 8), to: date(2026, 8, 31))
    _ = try RecordStore(at: lensPlaces.record)
    let lensScreen = lensPlaces.screen(asOf: date(2026, 9, 30))
    let held = try #require(lensScreen.lookBack(at: lensScreen.kept[0]))

    #expect(try day(held, "August 2026", 25).outcome == .missed)
    #expect(try day(held, "August 2026", 31).outcome == .missed)
    #expect(try day(held, "September 2026", 14).outcome == .missed)
    #expect(try day(held, "September 2026", 28).outcome == .missed)
    #expect(try day(held, "September 2026", 8).outcome == .notDue)
    #expect(try day(held, "September 2026", 22).outcome == .notDue)
}

@MainActor
@Test("a month calendar says a waiting row's due day as missed until it is kept, and then not due")
func aMonthCalendarSaysAWaitingRowsDueDayAsMissedUntilItIsKept() throws {
    let places = Places()
    try RosterStore(at: places.roster).add(lenses)
    _ = try RecordStore(at: places.record)
    let today = date(2026, 9, 10)
    func looked() throws -> LookBack {
        let screen = places.screen(asOf: today)
        return try #require(screen.lookBack(at: screen.kept[0]))
    }

    let before = try looked()
    #expect(try day(before, "September 2026", 8).outcome == .missed)
    #expect(try day(before, "September 2026", 10).outcome == .notDue)

    let dayScreen = DayScreen(
        startingFrom: [], asOf: today, keepingRecordAt: places.record,
        keepingRosterAt: places.roster, keepingOneOffsAt: places.oneOffs)
    let row = try #require(dayScreen.dayView.rows.first)
    #expect(dayScreen.dayView.rows.count == 1)
    #expect(row.isWaiting)
    try dayScreen.tick(row)

    let after = try looked()
    #expect(try day(after, "September 2026", 8).outcome == .notDue)
    #expect(try day(after, "September 2026", 10).outcome == .kept)
    #expect(try day(before, "August 2026", 25).outcome == .missed)
    #expect(try day(after, "August 2026", 25).outcome == .missed)
}

/// The numbers of the month's days the look-back does not count, each of them saying no outcome.
private func notCounted(_ lookBack: LookBack, _ inWords: String) throws -> [Int] {
    let uncounted = try month(lookBack, inWords).rows.joined().compactMap { $0 }
        .filter { !$0.isCounted }
    #expect(uncounted.allSatisfy { $0.outcome == nil })
    return uncounted.map(\.number)
}

@MainActor
@Test("a month calendar counts no day before the day the commitment is kept from, and none after today")
func aMonthCalendarCountsNoDayBeforeTheDayKeptFromAndNoneAfterToday() throws {
    let held = try lookBack(
        at: commitment(keptFrom: date(2026, 3, 4)), asOf: date(2026, 3, 12))

    #expect(try notCounted(held, "March 2026") == [1, 2, 3] + Array(13...31))
    #expect(try day(held, "March 2026", 4).outcome == .missed)
    #expect(try day(held, "March 2026", 12).isCounted)
}

@MainActor
@Test(
    "a stopped commitment's month calendar counts no day after the day it was kept until, a tick there included"
)
func aStoppedCommitmentsMonthCalendarCountsNoDayAfterTheDayItWasKeptUntil() throws {
    let gym = commitment()
    let held = try lookBack(at: gym, keptUntil: date(2026, 2, 10), asOf: date(2026, 2, 15)) {
        record in
        try tick(gym, date(2026, 2, 14), in: record)
    }

    #expect(try notCounted(held, "February 2026") == Array(11...28))
    #expect(try day(held, "February 2026", 9).outcome == .missed)
    #expect(try day(held, "February 2026", 10).outcome == .notDue)
}

@MainActor
@Test("a month calendar counts no day of a gap, a record there included")
func aMonthCalendarCountsNoDayOfAGap() throws {
    let older = commitment()
    let newer = Commitment(
        era: older, schedule: gymDays, keptFrom: date(2026, 3, 16), kind: .tick)!
    let held = try lookBack(
        older: older, until: date(2026, 1, 31), newer: newer, asOf: date(2026, 3, 20)
    ) { record in
        try tick(older, date(2026, 2, 4), in: record)
    }

    #expect(names(held) == ["March 2026", "February 2026", "January 2026"])
    #expect(try notCounted(held, "February 2026") == Array(1...28))
    #expect(try notCounted(held, "March 2026").filter { $0 <= 20 } == Array(1...15))
    #expect(try day(held, "March 2026", 16).outcome == .missed)
}

@MainActor
@Test("a month calendar counts no day days away hide, and says one holding a record")
func aMonthCalendarCountsNoDayDaysAwayHide() throws {
    let places = Places()
    let gym = commitment("Gym", everyDay, keptFrom: date(2026, 10, 1))
    try RosterStore(at: places.roster).add(gym)
    try tick(gym, date(2026, 10, 12), in: try RecordStore(at: places.record))
    #expect(
        places.screen(asOf: date(2026, 10, 12)).sayDaysAway(
            named: "", from: date(2026, 10, 12), through: date(2026, 10, 14), over: [gym]) == nil)

    let held = try #require(places.screen(asOf: date(2026, 10, 15)).lookBack(at: gym))

    #expect(try day(held, "October 2026", 12).outcome == .kept)
    #expect(try notCounted(held, "October 2026").filter { $0 <= 15 } == [13, 14])
    #expect(try day(held, "October 2026", 11).outcome == .missed)
}

@MainActor
@Test("a month calendar says an every-N-days commitment's due days on the count begun again after days away")
func aMonthCalendarSaysAnEveryNDaysCommitmentsDueDaysOnTheCountBegunAgain() throws {
    let places = Places()
    let nails = commitment(
        "Nails", .everyNDays(DayInterval(days: 4)!, from: date(2026, 10, 1)),
        keptFrom: date(2026, 10, 1))
    try RosterStore(at: places.roster).add(nails)
    _ = try RecordStore(at: places.record)
    #expect(
        places.screen(asOf: date(2026, 10, 12)).sayDaysAway(
            named: "", from: date(2026, 10, 13), through: date(2026, 10, 14), over: [nails]) == nil)
    // Both are due on the count begun again alone, so each is ticked on its day screen's row.
    for day in [date(2026, 10, 15), date(2026, 10, 19)] {
        let screen = DayScreen(
            startingFrom: [], asOf: day, keepingRecordAt: places.record,
            keepingRosterAt: places.roster, keepingOneOffsAt: places.oneOffs)
        try screen.tick(try #require(screen.dayView.rows.first))
    }

    let held = try #require(places.screen(asOf: date(2026, 10, 31)).lookBack(at: nails))

    #expect(try days(held, "October 2026", .kept) == [15, 19])
    for number in [9, 23, 27] {
        #expect(try day(held, "October 2026", number).outcome == .missed)
    }
    #expect(try notCounted(held, "October 2026") == [13, 14])
    #expect(try day(held, "October 2026", 17).outcome == .notDue)
    #expect(try day(held, "October 2026", 21).outcome == .notDue)
}

@MainActor
@Test("a month calendar says no outcome on a due today until it is kept or declined")
func aMonthCalendarSaysNoOutcomeOnADueTodayUntilItIsKeptOrDeclined() throws {
    let gym = commitment()
    let today = date(2026, 3, 14)
    let held = try lookBack(at: gym, asOf: today)

    let still = try day(held, "March 2026", 14)
    #expect(still.isToday)
    #expect(still.isCounted)
    #expect(still.outcome == nil)
    #expect(try day(held, "March 2026", 11).outcome == .missed)
    let every = held.months.flatMap { $0.rows.joined().compactMap { $0 } }
    #expect(every.filter(\.isToday) == [still])
    #expect(try month(held, "March 2026").fraction == "0/6")

    let kept = try lookBack(at: gym, asOf: today) { try tick(gym, today, in: $0) }
    #expect(try day(kept, "March 2026", 14).outcome == .kept)
    let declined = try lookBack(at: gym, asOf: today) { try decline(gym, today, in: $0) }
    #expect(try day(declined, "March 2026", 14).outcome == .declined)

    let protein = commitment(
        "Protein", everyDay, keptFrom: date(2026, 3, 1),
        kind: .total(target: Commitment.Target(120)!))
    let short = try lookBack(at: protein, asOf: today) { record in
        try record.add(try #require(Addition(50, for: protein, on: today)))
    }
    #expect(try day(short, "March 2026", 14).outcome == nil)
}

@MainActor
@Test("a month calendar says a today the commitment is not due on as not due")
func aMonthCalendarSaysATodayTheCommitmentIsNotDueOnAsNotDue() throws {
    for schedule in [gymDays, times(3)] {
        let held = try lookBack(at: commitment("Gym", schedule), asOf: date(2026, 3, 15))
        let today = try day(held, "March 2026", 15)
        #expect(today.isToday)
        #expect(today.outcome == .notDue)
    }
}

@MainActor
@Test("a stopped commitment's month calendar still says which day is today")
func aStoppedCommitmentsMonthCalendarStillSaysWhichDayIsToday() throws {
    let held = try lookBack(at: commitment(), keptUntil: date(2026, 2, 10), asOf: date(2026, 2, 16))

    let today = try day(held, "February 2026", 16)
    #expect(today.isToday)
    #expect(!today.isCounted)
    #expect(today.outcome == nil)
}

@MainActor
@Test("a month calendar says a day in words as its date and its outcome")
func aMonthCalendarSaysADayInWordsAsItsDateAndItsOutcome() throws {
    let gym = commitment()
    let held = try lookBack(at: gym, asOf: date(2026, 3, 15)) { record in
        try tick(gym, date(2026, 3, 2), in: record)
        try decline(gym, date(2026, 3, 4), in: record)
    }

    #expect(try day(held, "March 2026", 2).inWords == "2 March 2026, kept")
    #expect(try day(held, "March 2026", 4).inWords == "4 March 2026, declined")
    #expect(try day(held, "March 2026", 7).inWords == "7 March 2026, missed")
    #expect(try day(held, "March 2026", 3).inWords == "3 March 2026, not due")
    #expect(try day(held, "March 2026", 16).inWords == "16 March 2026")
}

@MainActor
@Test("a month calendar says today in words after its date, and an outcome only where it has one")
func aMonthCalendarSaysTodayInWordsAfterItsDate() throws {
    let gym = commitment()
    let today = date(2026, 3, 14)

    let still = try lookBack(at: gym, asOf: today)
    #expect(try day(still, "March 2026", 14).inWords == "14 March 2026, today")
    let kept = try lookBack(at: gym, asOf: today) { try tick(gym, today, in: $0) }
    #expect(try day(kept, "March 2026", 14).inWords == "14 March 2026, today, kept")
    let stopped = try lookBack(at: gym, keptUntil: date(2026, 3, 10), asOf: today)
    #expect(try day(stopped, "March 2026", 14).inWords == "14 March 2026, today")
}

/// The days of a month that a due day went from, by number, and which way.
private func went(_ lookBack: LookBack, _ inWords: String) throws -> [Int: ShiftDirection] {
    var said: [Int: ShiftDirection] = [:]
    for day in try month(lookBack, inWords).rows.joined().compactMap({ $0 }) {
        said[day.number] = day.dueDayWent
    }
    return said
}

/// Places holding `held`, its due days shifted in the order given, and nothing kept.
private func shifted(
    _ held: Commitment, _ shifts: (from: CalendarDate, to: CalendarDate)...
) throws -> Places {
    let places = Places()
    let roster = try RosterStore(at: places.roster)
    try roster.add(held)
    for shift in shifts {
        #expect(try roster.shift(roster.roster.commitments[0], from: shift.from, to: shift.to))
    }
    _ = try RecordStore(at: places.record)
    return places
}

/// The look-back at the one commitment kept at `places`, as of `today`.
@MainActor
private func lookBack(at places: Places, asOf today: CalendarDate) throws -> LookBack {
    let screen = places.screen(asOf: today)
    return try #require(screen.lookBack(at: screen.kept[0]))
}

@MainActor
@Test(
    "a month calendar says a due day went later from the day a shift took it from, and nothing of the day it landed on"
)
func aMonthCalendarSaysADueDayWentLaterFromTheDayAShiftTookItFrom() throws {
    let total = Commitment.Kind.total(target: Commitment.Target(120)!)
    for kind in [Commitment.Kind.tick, .number(range: nil), total, .note] {
        let gym = commitment(keptFrom: date(2026, 8, 1), kind: kind)
        let held = try lookBack(
            at: shifted(gym, (date(2026, 8, 31), date(2026, 9, 1))), asOf: date(2026, 9, 6))

        #expect(try went(held, "August 2026") == [31: .later])
        #expect(try went(held, "September 2026") == [:])
        let left = try day(held, "August 2026", 31)
        #expect(left.outcome == .notDue)
        #expect(left.inWords == "31 August 2026, not due")
    }
}

@MainActor
@Test(
    "a month calendar says a due day went earlier from a day it was shifted back from, into the month before too"
)
func aMonthCalendarSaysADueDayWentEarlierFromADayItWasShiftedBackFrom() throws {
    let held = try lookBack(
        at: shifted(lenses, (date(2026, 9, 8), date(2026, 9, 5))), asOf: date(2026, 9, 30))

    #expect(try went(held, "September 2026") == [8: .earlier])

    let finances = commitment("Finances", .dayOfMonth(DayOfMonth(day: 1)!))
    let paid = try lookBack(
        at: shifted(finances, (date(2026, 9, 1), date(2026, 8, 31))), asOf: date(2026, 9, 30))

    #expect(try went(paid, "September 2026") == [1: .earlier])
    #expect(try went(paid, "August 2026") == [:])
}

/// Places holding `held`, shifted once, and its waiting row then ticked on a day screen opened
/// as of `kept`.
@MainActor
private func shiftedAndKept(
    _ held: Commitment, from: CalendarDate, to: CalendarDate, asOf kept: CalendarDate
) throws -> Places {
    let places = try shifted(held, (from, to))
    let screen = DayScreen(
        startingFrom: [], asOf: kept, keepingRecordAt: places.record,
        keepingRosterAt: places.roster, keepingOneOffsAt: places.oneOffs)
    let row = try #require(screen.dayView.rows.first)
    #expect(row.isWaiting)
    try screen.tick(row)
    return places
}

@MainActor
@Test("a month calendar says which way a due day went from each of two days it left one after the other")
func aMonthCalendarSaysWhichWayADueDayWentFromEachOfTwoDaysItLeft() throws {
    let monday = commitment(
        "Contact lenses", .everyNDays(DayInterval(days: 14)!, from: date(2026, 9, 7)),
        keptFrom: date(2026, 9, 7))
    let friday = date(2026, 9, 11)
    let held = try lookBack(
        at: shiftedAndKept(monday, from: date(2026, 9, 7), to: date(2026, 9, 9), asOf: friday),
        asOf: friday)

    #expect(try went(held, "September 2026") == [7: .later, 9: .later])
    #expect(try day(held, "September 2026", 11).outcome == .kept)

    let wednesday = date(2026, 9, 9)
    let back = try lookBack(
        at: shiftedAndKept(lenses, from: date(2026, 9, 8), to: date(2026, 9, 5), asOf: wednesday),
        asOf: wednesday)

    #expect(try went(back, "September 2026") == [8: .earlier, 5: .later])
    #expect(try went(back, "August 2026") == [:])
}

@MainActor
@Test("a month calendar says nothing of a day a due day came back to, or a person shifted it on from")
func aMonthCalendarSaysNothingOfADayADueDayCameBackToOrWasShiftedOnFrom() throws {
    let gym = commitment(keptFrom: date(2026, 8, 1))
    let places = try shifted(
        gym, (date(2026, 8, 31), date(2026, 9, 1)), (date(2026, 9, 1), date(2026, 9, 3)))
    let today = date(2026, 9, 6)

    let on = try lookBack(at: places, asOf: today)
    #expect(try went(on, "August 2026") == [31: .later])
    #expect(try went(on, "September 2026") == [:])

    let roster = try RosterStore(at: places.roster)
    #expect(
        try roster.shift(
            roster.roster.commitments[0], from: date(2026, 9, 3), to: date(2026, 8, 31)))

    let back = try lookBack(at: places, asOf: today)
    #expect(try went(back, "August 2026") == [:])
    #expect(try went(back, "September 2026") == [:])

    let tuesday = date(2026, 9, 8)
    let came = try lookBack(
        at: shiftedAndKept(lenses, from: tuesday, to: date(2026, 9, 5), asOf: tuesday),
        asOf: tuesday)
    #expect(try went(came, "September 2026") == [5: .later])
}

@MainActor
@Test("a month calendar says which way a due day went from a day after today, which stays not counted")
func aMonthCalendarSaysWhichWayADueDayWentFromADayAfterToday() throws {
    let gym = commitment(keptFrom: date(2026, 8, 1))
    let places = try shifted(
        gym, (date(2026, 9, 12), date(2026, 9, 10)), (date(2026, 9, 14), date(2026, 9, 15)))

    let held = try lookBack(at: places, asOf: date(2026, 9, 9))

    #expect(try went(held, "September 2026") == [12: .earlier, 14: .later])
    for number in [12, 14] {
        let ahead = try day(held, "September 2026", number)
        #expect(!ahead.isCounted)
        #expect(ahead.outcome == nil)
        #expect(ahead.readOut == nil)
    }
    let saturday = try day(held, "September 2026", 12)
    #expect(saturday.inWords == "12 September 2026")
    #expect(saturday.readAloud == "12 September 2026")

    let onMonday = try lookBack(at: places, asOf: date(2026, 9, 14))
    let monday = try day(onMonday, "September 2026", 14)
    #expect(monday.isToday)
    #expect(monday.outcome == .notDue)
    #expect(monday.dueDayWent == .later)
    #expect(monday.readOut?.headline == "to Tue 15 Sep")
}

@MainActor
@Test("a month calendar says of no day the commitment is not kept on that a due day went from it")
func aMonthCalendarSaysOfNoDayTheCommitmentIsNotKeptOnThatADueDayWentFromIt() throws {
    let gym = commitment(keptFrom: date(2026, 8, 1))
    let monday = date(2026, 9, 7)

    let moved = try shifted(gym, (monday, date(2026, 9, 8)))
    let screen = moved.screen(asOf: date(2026, 9, 13))
    #expect(
        screen.change(
            screen.kept[0], toName: "Gym", on: .weekdays([.monday, .wednesday, .saturday]),
            keptFrom: date(2026, 9, 8), under: nil) == nil)
    let later = try #require(screen.lookBack(at: screen.kept[0]))
    #expect(try !day(later, "September 2026", 7).isCounted)
    #expect(try went(later, "September 2026") == [:])

    let takenUp = try shifted(gym, (monday, date(2026, 9, 8)))
    let stopping = try RosterStore(at: takenUp.roster)
    try stopping.retire(stopping.roster.commitments[0], keptUntil: date(2026, 9, 6))
    let wednesday = takenUp.screen(asOf: date(2026, 9, 9))
    #expect(wednesday.keepAgain(wednesday.stopped[0]) == nil)
    let again = try #require(wednesday.lookBack(at: wednesday.kept[0]))
    #expect(try !day(again, "September 2026", 7).isCounted)
    #expect(try day(again, "September 2026", 9).isCounted)
    #expect(try went(again, "September 2026") == [:])

    let stopped = try shifted(gym, (date(2026, 9, 14), date(2026, 9, 15)))
    let stop = try RosterStore(at: stopped.roster)
    try stop.retire(stop.roster.commitments[0], keptUntil: date(2026, 9, 9))
    let after = stopped.screen(asOf: date(2026, 9, 9))
    let ended = try #require(after.lookBack(at: after.stopped[0]))
    #expect(try !day(ended, "September 2026", 14).isCounted)
    #expect(try went(ended, "September 2026") == [:])
}

@MainActor
@Test("two look-backs that say differently which way a due day went are not the same, and neither are their calendars")
func twoLookBacksThatSayDifferentlyWhichWayADueDayWentAreNotTheSame() throws {
    let gym = commitment(keptFrom: date(2026, 8, 1))
    func asked(movedTo other: CalendarDate) throws -> LookBack {
        try lookBack(at: shifted(gym, (date(2026, 9, 12), other)), asOf: date(2026, 9, 9))
    }

    let earlier = try asked(movedTo: date(2026, 9, 10))
    let later = try asked(movedTo: date(2026, 9, 13))
    #expect(earlier != later)
    #expect(try month(earlier, "September 2026") != month(later, "September 2026"))

    let again = try asked(movedTo: date(2026, 9, 10))
    #expect(earlier == again)
    #expect(try month(earlier, "September 2026") == month(again, "September 2026"))
}
