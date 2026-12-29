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

/// The day of `number` in the month said `inWords`.
private func day(_ lookBack: LookBack, _ inWords: String, _ number: Int) throws -> LookBack.Day {
    let month = try #require(lookBack.months.first { $0.inWords == inWords })
    return try #require(month.rows.joined().compactMap { $0 }.first { $0.number == number })
}

/// The read-out of that day, `nil` where the month calendar reads nothing out on it.
private func readOut(_ lookBack: LookBack, _ inWords: String, _ number: Int) throws
    -> LookBack.ReadOut?
{
    try day(lookBack, inWords, number).readOut
}

private func tick(_ held: Commitment, _ day: CalendarDate, in record: RecordStore) throws {
    try record.add(try #require(Tick(held, on: day)))
}

private func decline(
    _ held: Commitment, _ day: CalendarDate, _ reason: String? = nil, in record: RecordStore
) throws {
    try record.add(try #require(Decline(for: held, on: day, reason: reason)))
}

@MainActor
@Test("a month calendar reads out a tick's day as what it was, with its date")
func aMonthCalendarReadsOutATicksDayAsWhatItWas() throws {
    let gym = commitment()
    let held = try lookBack(at: gym, asOf: date(2026, 3, 15)) { record in
        try tick(gym, date(2026, 3, 2), in: record)
    }

    for (number, said) in [(2, "kept"), (11, "missed"), (3, "not due")] {
        let readOut = try #require(try readOut(held, "March 2026", number))
        #expect(readOut.headline == said)
        #expect(readOut.dayInWords == "\(number) March 2026")
        #expect(readOut.reason == nil)
        #expect(readOut.note == nil)
        #expect(readOut.cameFrom == nil)
    }

    let quota = commitment("Gym", times(3), keptFrom: date(2026, 2, 23))
    let counted = try lookBack(at: quota, asOf: date(2026, 3, 15)) { record in
        try tick(quota, date(2026, 3, 9), in: record)
    }

    #expect(try readOut(counted, "March 2026", 9)?.headline == "kept")
    #expect(try readOut(counted, "March 2026", 10)?.headline == "not due")
}

@MainActor
@Test("a month calendar reads out a number's day as the number it holds, whatever its range is now")
func aMonthCalendarReadsOutANumbersDayAsTheNumberItHolds() throws {
    let older = commitment(
        "Weight", everyDay, keptFrom: date(2026, 3, 1),
        kind: .number(range: Commitment.Range(lowest: 40, highest: 200)!))
    let newer = Commitment(
        era: older, schedule: everyDay, keptFrom: date(2026, 3, 4),
        kind: .number(range: Commitment.Range(lowest: 40, highest: 150)!))!
    let held = try lookBack(
        older: older, until: date(2026, 3, 3), newer: newer, asOf: date(2026, 3, 8)
    ) { record in
        try record.add(
            try #require(Number(Decimal(string: "160.5")!, for: older, on: date(2026, 3, 2))))
        try record.add(try #require(Number(72, for: newer, on: date(2026, 3, 5))))
    }

    #expect(try readOut(held, "March 2026", 2)?.headline == "160.5")
    #expect(try readOut(held, "March 2026", 5)?.headline == "72")
    #expect(try readOut(held, "March 2026", 6)?.headline == "missed")
}

private func total(_ target: Decimal) -> Commitment.Kind {
    .total(target: Commitment.Target(target)!)
}

private func add(
    _ amount: Decimal, _ held: Commitment, _ day: CalendarDate, in record: RecordStore
) throws {
    try record.add(try #require(Addition(amount, for: held, on: day)))
}

@MainActor
@Test("a month calendar reads out a total's day as its sum of its own era's target, reached or not")
func aMonthCalendarReadsOutATotalsDayAsItsSumOfItsOwnErasTarget() throws {
    let older = commitment("Protein", everyDay, keptFrom: date(2026, 3, 1), kind: total(120))
    let newer = Commitment(
        era: older, schedule: everyDay, keptFrom: date(2026, 3, 4), kind: total(100))!
    let held = try lookBack(
        older: older, until: date(2026, 3, 3), newer: newer, asOf: date(2026, 3, 8)
    ) { record in
        try add(60, older, date(2026, 3, 2), in: record)
        try add(35, older, date(2026, 3, 2), in: record)
        try add(110, newer, date(2026, 3, 5), in: record)
    }

    #expect(try readOut(held, "March 2026", 2)?.headline == "95 of 120")
    #expect(try readOut(held, "March 2026", 5)?.headline == "110 of 100")
    #expect(try readOut(held, "March 2026", 3)?.headline == "missed")

    let quota = commitment("Protein", times(3), keptFrom: date(2026, 2, 23), kind: total(120))
    let counted = try lookBack(at: quota, asOf: date(2026, 3, 15)) { record in
        try add(50, quota, date(2026, 3, 9), in: record)
    }

    #expect(try readOut(counted, "March 2026", 9)?.headline == "50 of 120")
    #expect(try readOut(counted, "March 2026", 10)?.headline == "not due")
}

@MainActor
@Test("a month calendar reads out a note's day as the whole note, every line break kept")
func aMonthCalendarReadsOutANotesDayAsTheWholeNote() throws {
    let journal = commitment("Journal", everyDay, keptFrom: date(2026, 3, 1), kind: .note)
    let text = "One.\nTwo.\nThree.\nFour.\nFive.\nSix.\nSeven.\nEight."
    let held = try lookBack(at: journal, asOf: date(2026, 3, 5)) { record in
        try record.add(try #require(Note(text, for: journal, on: date(2026, 3, 2))))
    }

    let written = try #require(try readOut(held, "March 2026", 2))
    #expect(written.note == text)
    #expect(written.headline == nil)
    #expect(try readOut(held, "March 2026", 3)?.headline == "missed")
}

@MainActor
@Test("a month calendar reads out a due today as due today until it holds something")
func aMonthCalendarReadsOutADueTodayAsDueTodayUntilItHoldsSomething() throws {
    let gym = commitment()
    let today = date(2026, 3, 14)

    let still = try lookBack(at: gym, asOf: today)
    #expect(try readOut(still, "March 2026", 14)?.headline == "due today")
    let kept = try lookBack(at: gym, asOf: today) { try tick(gym, today, in: $0) }
    #expect(try readOut(kept, "March 2026", 14)?.headline == "kept")
    let declined = try lookBack(at: gym, asOf: today) { try decline(gym, today, in: $0) }
    #expect(try readOut(declined, "March 2026", 14)?.headline == "declined")
    let sunday = try lookBack(at: gym, asOf: date(2026, 3, 15))
    #expect(try readOut(sunday, "March 2026", 15)?.headline == "not due")

    let protein = commitment("Protein", everyDay, keptFrom: date(2026, 3, 1), kind: total(120))
    let short = try lookBack(at: protein, asOf: today) { try add(50, protein, today, in: $0) }
    #expect(try readOut(short, "March 2026", 14)?.headline == "50 of 120")
}

@MainActor
@Test("a month calendar reads out no day the look-back does not count, a record there included")
func aMonthCalendarReadsOutNoDayTheLookBackDoesNotCount() throws {
    let later = try lookBack(at: commitment(keptFrom: date(2026, 3, 4)), asOf: date(2026, 3, 12))
    #expect(try readOut(later, "March 2026", 3) == nil)
    #expect(try readOut(later, "March 2026", 13) == nil)
    #expect(try readOut(later, "March 2026", 4)?.headline == "missed")

    let gym = commitment()
    let stopped = try lookBack(at: gym, keptUntil: date(2026, 2, 10), asOf: date(2026, 2, 15)) {
        record in
        try tick(gym, date(2026, 2, 14), in: record)
    }
    #expect(try readOut(stopped, "February 2026", 14) == nil)

    let newer = Commitment(
        era: gym, schedule: gymDays, keptFrom: date(2026, 3, 16), kind: .tick)!
    let gapped = try lookBack(
        older: gym, until: date(2026, 1, 31), newer: newer, asOf: date(2026, 3, 20)
    ) { record in
        try tick(gym, date(2026, 2, 4), in: record)
    }
    #expect(try readOut(gapped, "February 2026", 4) == nil)

    let places = Places()
    let daily = commitment("Gym", everyDay, keptFrom: date(2026, 10, 1))
    try RosterStore(at: places.roster).add(daily)
    try tick(daily, date(2026, 10, 12), in: try RecordStore(at: places.record))
    #expect(
        places.screen(asOf: date(2026, 10, 12)).sayDaysAway(
            named: "", from: date(2026, 10, 12), through: date(2026, 10, 14), over: [daily]) == nil)
    let away = try #require(places.screen(asOf: date(2026, 10, 15)).lookBack(at: daily))
    #expect(try readOut(away, "October 2026", 12)?.headline == "kept")
    #expect(try readOut(away, "October 2026", 13) == nil)
}

@MainActor
@Test("a month calendar reads out a declined day with its whole reason, and with none where none was given")
func aMonthCalendarReadsOutADeclinedDayWithItsWholeReason() throws {
    let gym = commitment()
    let long = String(repeating: "My knee was sore. ", count: 40) + "\nSo I rested."
    #expect(long.count > 700)
    let held = try lookBack(at: gym, asOf: date(2026, 3, 15)) { record in
        try decline(gym, date(2026, 3, 4), "Sore knee", in: record)
        try decline(gym, date(2026, 3, 7), in: record)
        try decline(gym, date(2026, 3, 9), long, in: record)
    }

    for (number, reason) in [(4, "Sore knee"), (7, nil), (9, long)] as [(Int, String?)] {
        let readOut = try #require(try readOut(held, "March 2026", number))
        #expect(readOut.headline == "declined")
        #expect(readOut.reason == reason)
    }
}

@MainActor
@Test("a month calendar reads out neither a decline nor its reason on a day it says not due")
func aMonthCalendarReadsOutNeitherADeclineNorItsReasonOnADayItSaysNotDue() throws {
    let older = commitment()
    let newer = Commitment(era: older, schedule: times(3), keptFrom: date(2026, 3, 4), kind: .tick)!
    let held = try lookBack(
        older: older, until: date(2026, 3, 3), newer: newer, asOf: date(2026, 3, 15)
    ) { record in
        try decline(older, date(2026, 3, 7), "Ill", in: record)
    }

    let readOut = try #require(try readOut(held, "March 2026", 7))
    #expect(readOut.headline == "not due")
    #expect(readOut.reason == nil)
}

private let lenses = commitment(
    "Contact lenses", .everyNDays(DayInterval(days: 14)!, from: date(2026, 8, 25)),
    keptFrom: date(2026, 8, 25))

/// A day screen opened at `places` as of `today`, of no commitment but those its roster holds.
@MainActor
private func dayScreen(at places: Places, asOf today: CalendarDate) -> DayScreen {
    DayScreen(
        startingFrom: [], asOf: today, keepingRecordAt: places.record,
        keepingRosterAt: places.roster, keepingOneOffsAt: places.oneOffs)
}

/// The look-back at the first commitment kept, asked for through a commitments screen opened at
/// `places` as of `today`.
@MainActor
private func lookBack(at places: Places, asOf today: CalendarDate) throws -> LookBack {
    let screen = places.screen(asOf: today)
    return try #require(screen.lookBack(at: screen.kept[0]))
}

@MainActor
@Test("a month calendar reads out a decline made from a waiting row on the due day it declined")
func aMonthCalendarReadsOutADeclineMadeFromAWaitingRow() throws {
    let places = Places()
    try RosterStore(at: places.roster).add(lenses)
    _ = try RecordStore(at: places.record)
    let today = date(2026, 9, 10)
    let screen = dayScreen(at: places, asOf: today)
    let row = try #require(screen.dayView.rows.first)
    #expect(screen.dayView.rows.count == 1)
    #expect(row.isWaiting)
    try screen.decline(row, reason: "Ran out")

    let held = try lookBack(at: places, asOf: today)

    let due = try #require(try readOut(held, "September 2026", 8))
    #expect(due.headline == "declined")
    #expect(due.reason == "Ran out")
    let waited = try #require(try readOut(held, "September 2026", 10))
    #expect(waited.headline == "not due")
    #expect(waited.reason == nil)
}

/// Places holding "Gym", kept from 1 August 2026, its due day on 31 August shifted to
/// 1 September, with a tick there where `ticked`.
private func shiftedGym(ticked: Bool) throws -> Places {
    let places = Places()
    let roster = try RosterStore(at: places.roster)
    try roster.add(commitment(keptFrom: date(2026, 8, 1)))
    try roster.shift(roster.roster.commitments[0], from: date(2026, 8, 31), to: date(2026, 9, 1))
    let record = try RecordStore(at: places.record)
    if ticked {
        try tick(roster.roster.commitments[0], date(2026, 9, 1), in: record)
    }
    return places
}

@MainActor
@Test(
    "a month calendar reads out a moved due day as where it went, and the day it landed on with where it came from"
)
func aMonthCalendarReadsOutAMovedDueDayAsWhereItWent() throws {
    let today = date(2026, 9, 6)
    let held = try lookBack(at: shiftedGym(ticked: true), asOf: today)

    let left = try #require(try readOut(held, "August 2026", 31))
    #expect(left.headline == "to Tue 1 Sep")
    #expect(left.cameFrom == nil)
    let landed = try #require(try readOut(held, "September 2026", 1))
    #expect(landed.headline == "kept")
    #expect(landed.cameFrom == "from Mon 31 Aug")

    let unticked = try lookBack(at: shiftedGym(ticked: false), asOf: today)
    let missed = try #require(try readOut(unticked, "September 2026", 1))
    #expect(missed.headline == "missed")
    #expect(missed.cameFrom == "from Mon 31 Aug")
}

@MainActor
@Test("a month calendar reads out a waiting row kept later on the day it was due and on the day it was kept")
func aMonthCalendarReadsOutAWaitingRowKeptLater() throws {
    let places = Places()
    try RosterStore(at: places.roster).add(lenses)
    _ = try RecordStore(at: places.record)
    let today = date(2026, 9, 10)
    let screen = dayScreen(at: places, asOf: today)
    try screen.tick(try #require(screen.dayView.rows.first))

    let held = try lookBack(at: places, asOf: today)

    #expect(try readOut(held, "September 2026", 8)?.headline == "to Thu 10 Sep")
    let kept = try #require(try readOut(held, "September 2026", 10))
    #expect(kept.headline == "kept")
    #expect(kept.cameFrom == "from Tue 8 Sep")
}

/// Places holding "Contact lenses", its due day on 8 September shifted to 5 September, and its
/// waiting row then ticked on a day screen opened as of `kept`.
@MainActor
private func lensesShiftedBackAndKept(asOf kept: CalendarDate) throws -> Places {
    let places = Places()
    let roster = try RosterStore(at: places.roster)
    try roster.add(lenses)
    try roster.shift(roster.roster.commitments[0], from: date(2026, 9, 8), to: date(2026, 9, 5))
    _ = try RecordStore(at: places.record)
    let screen = dayScreen(at: places, asOf: kept)
    let row = try #require(screen.dayView.rows.first)
    #expect(row.isWaiting)
    try screen.tick(row)
    return places
}

@MainActor
@Test("a month calendar reads out a day a due day landed on and left again as where it went alone")
func aMonthCalendarReadsOutADayADueDayLandedOnAndLeftAgain() throws {
    let places = try lensesShiftedBackAndKept(asOf: date(2026, 9, 9))

    let held = try lookBack(at: places, asOf: date(2026, 9, 30))

    let left = try #require(try readOut(held, "September 2026", 5))
    #expect(left.headline == "to Wed 9 Sep")
    #expect(left.cameFrom == nil)
    #expect(try readOut(held, "September 2026", 8)?.headline == "to Sat 5 Sep")
    let kept = try #require(try readOut(held, "September 2026", 9))
    #expect(kept.headline == "kept")
    #expect(kept.cameFrom == "from Sat 5 Sep")
}

@MainActor
@Test("a month calendar reads out a due day that came back with where it came back from")
func aMonthCalendarReadsOutADueDayThatCameBack() throws {
    let places = try lensesShiftedBackAndKept(asOf: date(2026, 9, 8))

    let held = try lookBack(at: places, asOf: date(2026, 9, 30))

    let back = try #require(try readOut(held, "September 2026", 8))
    #expect(back.headline == "kept")
    #expect(back.cameFrom == "from Sat 5 Sep")
    #expect(try readOut(held, "September 2026", 5)?.headline == "to Tue 8 Sep")
}

@MainActor
@Test("a month calendar reads out a moved due day's other day with no year, counted or not")
func aMonthCalendarReadsOutAMovedDueDaysOtherDayWithNoYear() throws {
    let places = Places()
    try RosterStore(at: places.roster).add(
        commitment("Finances", .dayOfMonth(DayOfMonth(day: 25)!), keptFrom: date(2026, 1, 1)))
    _ = try RecordStore(at: places.record)
    let screen = dayScreen(at: places, asOf: date(2027, 1, 5))
    let row = try #require(screen.dayView.rows.first)
    #expect(row.isWaiting)
    try screen.tick(row)

    let held = try lookBack(at: places, asOf: date(2027, 1, 31))

    #expect(try readOut(held, "December 2026", 25)?.headline == "to Tue 5 Jan")
    let kept = try #require(try readOut(held, "January 2027", 5))
    #expect(kept.headline == "kept")
    #expect(kept.cameFrom == "from Fri 25 Dec")

    let ahead = try lookBack(at: shiftedGym(ticked: false), asOf: date(2026, 8, 31))
    #expect(try readOut(ahead, "August 2026", 31)?.headline == "to Tue 1 Sep")
}

@MainActor
@Test("a month calendar says a day read out aloud as its own words and then what they leave out")
func aMonthCalendarSaysADayReadOutAloudAsItsOwnWordsAndThenWhatTheyLeaveOut() throws {
    let gym = commitment()
    let today = date(2026, 3, 14)
    let held = try lookBack(at: gym, asOf: today) { record in
        try tick(gym, date(2026, 3, 2), in: record)
        try decline(gym, date(2026, 3, 4), "Sore knee", in: record)
    }

    #expect(try day(held, "March 2026", 2).readAloud == "2 March 2026, kept")
    #expect(try day(held, "March 2026", 4).readAloud == "4 March 2026, declined, Sore knee")
    #expect(try day(held, "March 2026", 14).readAloud == "14 March 2026, today, due today")
    #expect(try day(held, "March 2026", 16).readAloud == "16 March 2026")

    let weight = commitment("Weight", everyDay, kind: .number(range: nil))
    let weighed = try lookBack(at: weight, asOf: today) { record in
        try record.add(try #require(Number(72, for: weight, on: date(2026, 3, 5))))
    }
    #expect(try day(weighed, "March 2026", 5).readAloud == "5 March 2026, kept, 72")

    let protein = commitment("Protein", everyDay, kind: total(120))
    let added = try lookBack(at: protein, asOf: today) { record in
        try add(60, protein, date(2026, 3, 2), in: record)
        try add(35, protein, date(2026, 3, 2), in: record)
    }
    #expect(try day(added, "March 2026", 2).readAloud == "2 March 2026, missed, 95 of 120")

    let journal = commitment("Journal", everyDay, kind: .note)
    let written = try lookBack(at: journal, asOf: today) { record in
        try record.add(try #require(Note("Quiet day.", for: journal, on: date(2026, 3, 2))))
    }
    #expect(try day(written, "March 2026", 2).readAloud == "2 March 2026, kept, Quiet day.")
}

@MainActor
@Test(
    "a month calendar says a moved due day aloud with where it went, and the day it landed on with where it came from"
)
func aMonthCalendarSaysAMovedDueDayAloudWithWhereItWent() throws {
    let held = try lookBack(at: shiftedGym(ticked: true), asOf: date(2026, 9, 6))

    #expect(try day(held, "August 2026", 31).readAloud == "31 August 2026, not due, to Tue 1 Sep")
    #expect(
        try day(held, "September 2026", 1).readAloud == "1 September 2026, kept, from Mon 31 Aug")
}

@MainActor
@Test("two look-backs that read out a day differently are not the same, and neither are their calendars")
func twoLookBacksThatReadOutADayDifferentlyAreNotTheSame() throws {
    let gym = commitment()
    let today = date(2026, 3, 15)
    func declined(_ reason: String) throws -> LookBack {
        try lookBack(at: gym, asOf: today) { record in
            try decline(gym, date(2026, 3, 4), reason, in: record)
        }
    }
    func march(_ lookBack: LookBack) throws -> LookBack.Month {
        try #require(lookBack.months.first { $0.inWords == "March 2026" })
    }

    let ill = try declined("Ill")
    let knee = try declined("Sore knee")
    #expect(ill != knee)
    #expect(try march(ill) != march(knee))

    let weight = commitment("Weight", everyDay, kind: .number(range: nil))
    func weighed(_ value: Decimal) throws -> LookBack {
        try lookBack(at: weight, asOf: today) { record in
            try record.add(try #require(Number(value, for: weight, on: date(2026, 3, 4))))
        }
    }
    #expect(try march(weighed(Decimal(string: "72.5")!)) != march(weighed(73)))

    let again = try declined("Ill")
    #expect(ill == again)
    #expect(try march(ill) == march(again))
}

@MainActor
@Test("two look-backs over one record that differ in a target, a schedule or a shift alone are not the same")
func twoLookBacksOverOneRecordThatDifferInTheirErasAreNotTheSame() throws {
    func month(_ lookBack: LookBack, _ inWords: String) throws -> LookBack.Month {
        try #require(lookBack.months.first { $0.inWords == inWords })
    }

    // A target alone: the day is short of either, so its mark and every count stay.
    let protein = commitment("Protein", everyDay, keptFrom: date(2026, 3, 1), kind: total(120))
    let lower = Commitment(
        era: protein, schedule: everyDay, keptFrom: date(2026, 3, 1), kind: total(100))!
    func added(_ held: Commitment) throws -> LookBack {
        try lookBack(at: held, asOf: date(2026, 3, 8)) { record in
            try add(95, held, date(2026, 3, 2), in: record)
        }
    }
    let of120 = try added(protein)
    let of100 = try added(lower)
    #expect(try readOut(of120, "March 2026", 2)?.headline == "95 of 120")
    #expect(try readOut(of100, "March 2026", 2)?.headline == "95 of 100")
    #expect(of120 != of100)
    #expect(try month(of120, "March 2026") != month(of100, "March 2026"))

    // A schedule alone: a read-out turns on it only through the day's mark, so here the marks
    // and lines differ as well.
    let gym = commitment()
    let fridays = Commitment(
        era: gym, schedule: .weekdays([.monday, .wednesday, .friday]), keptFrom: gym.keptFrom,
        kind: .tick)!
    let saturdays = try lookBack(at: gym, asOf: date(2026, 3, 15))
    let onFridays = try lookBack(at: fridays, asOf: date(2026, 3, 15))
    #expect(try readOut(saturdays, "March 2026", 6)?.headline == "not due")
    #expect(try readOut(onFridays, "March 2026", 6)?.headline == "missed")
    #expect(saturdays != onFridays)
    #expect(try month(saturdays, "March 2026") != month(onFridays, "March 2026"))

    // A shift alone: the day it went to is still to come, so every mark and count stays.
    let moving = commitment(keptFrom: date(2026, 8, 1))
    func movedFrom31August(to other: CalendarDate) throws -> LookBack {
        let places = Places()
        let roster = try RosterStore(at: places.roster)
        try roster.add(moving)
        try roster.shift(roster.roster.commitments[0], from: date(2026, 8, 31), to: other)
        return try lookBack(at: places, asOf: date(2026, 8, 31))
    }
    let toTuesday = try movedFrom31August(to: date(2026, 9, 1))
    let toThursday = try movedFrom31August(to: date(2026, 9, 3))
    #expect(try readOut(toTuesday, "August 2026", 31)?.headline == "to Tue 1 Sep")
    #expect(try readOut(toThursday, "August 2026", 31)?.headline == "to Thu 3 Sep")
    #expect(toTuesday != toThursday)
    #expect(try month(toTuesday, "August 2026") != month(toThursday, "August 2026"))
}

@MainActor
@Test("a look-back goes on reading its days out as they stood when it was asked for")
func aLookBackGoesOnReadingItsDaysOutAsTheyStood() throws {
    let places = Places()
    try RosterStore(at: places.roster).add(commitment())
    _ = try RecordStore(at: places.record)
    let today = date(2026, 3, 4)
    let before = try lookBack(at: places, asOf: today)

    let screen = dayScreen(at: places, asOf: today)
    try screen.decline(try #require(screen.dayView.rows.first), reason: "Ill")

    #expect(try readOut(before, "March 2026", 4)?.headline == "due today")
    let afresh = try #require(try readOut(lookBack(at: places, asOf: today), "March 2026", 4))
    #expect(afresh.headline == "declined")
    #expect(afresh.reason == "Ill")
}
