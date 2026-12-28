import Foundation
import Testing

@testable import DayByDayKit

private func date(_ year: Int, _ month: Int, _ day: Int) -> CalendarDate {
    CalendarDate(year: year, month: month, day: day)!
}

private struct Places {
    let record: URL
    let roster: URL
    let oneOffs: URL
    let rhythmSwitch: URL

    init() {
        let directory = FileManager.default.temporaryDirectory
            .appendingPathComponent(UUID().uuidString, isDirectory: true)
        record = directory.appendingPathComponent("record.json")
        roster = directory.appendingPathComponent("roster.json")
        oneOffs = directory.appendingPathComponent("one-offs.json")
        rhythmSwitch = directory.appendingPathComponent("rhythm-switch.json")
    }
}

private let januaryFirst = date(2026, 1, 1)
private let augustSixth = date(2026, 8, 6)
private let augustTwentyFifth = date(2026, 8, 25)
private let allWeekdays = Schedule.weekdays([
    .monday, .tuesday, .wednesday, .thursday, .friday, .saturday, .sunday,
])

private func everyNDays(
    _ name: String, _ days: Int, from start: CalendarDate, kind: Commitment.Kind = .tick
) -> Commitment {
    Commitment(
        name: name, schedule: .everyNDays(DayInterval(days: days)!, from: start), keptFrom: start,
        kind: kind)!
}

private func lenses() -> Commitment {
    everyNDays("Contact lenses", 14, from: augustTwentyFifth)
}

private func daily(_ name: String) -> Commitment {
    Commitment(name: name, schedule: allWeekdays, keptFrom: januaryFirst)!
}

@MainActor
private func screen(
    of commitments: [Commitment], asOf today: CalendarDate, at places: Places,
    rhythmSwitch: RhythmSwitch? = nil
) -> DayScreen {
    DayScreen(
        startingFrom: commitments, asOf: today, keepingRecordAt: places.record,
        keepingRosterAt: places.roster, keepingOneOffsAt: places.oneOffs,
        sayingRhythmsWhileOn: rhythmSwitch)
}

@MainActor
@Test("an every-N-days due day that went by with nothing recorded waits on the today, in its commitment's own place")
func anEveryNDaysDueDayThatWentByWithNothingRecordedWaitsOnTheTodayInItsCommitmentsOwnPlace() {
    let today = date(2026, 9, 10)
    let contactLenses = lenses()
    let day = screen(
        of: [daily("Creatine"), contactLenses, daily("Magnesium")], asOf: today, at: Places())

    #expect(day.dayView.rows.map(\.name) == ["Creatine", "Contact lenses", "Magnesium"])
    #expect(day.dayView.rows.map(\.isWaiting) == [false, true, false])

    let waiting = day.dayView.rows[1]
    #expect(!waiting.isKept)
    let tick = waiting.tick(asOf: today)
    #expect(tick?.commitment == contactLenses)
    #expect(tick?.date == today)

    #expect(day.previousDayView?.rows.map(\.name).contains("Contact lenses") == false)
    #expect(day.nextDayView?.rows.map(\.name).contains("Contact lenses") == false)

    day.showNextDay()
    #expect(day.previousDayView?.rows.filter(\.isWaiting).map(\.name) == ["Contact lenses"])
}

@MainActor
@Test("a due day waits until the day before its commitment's next due day, and is let go on it")
func aDueDayWaitsUntilTheDayBeforeItsCommitmentsNextDueDayAndIsLetGoOnIt() {
    let contactLenses = lenses()
    let first = screen(of: [contactLenses], asOf: date(2026, 9, 21), at: Places())
    let second = screen(of: [contactLenses], asOf: date(2026, 9, 22), at: Places())
    let third = screen(of: [contactLenses], asOf: date(2026, 9, 23), at: Places())

    #expect(first.dayView.rows.map(\.isWaiting) == [true])
    #expect(first.dayView.rows.map(\.rhythmInWords) == ["since Tue 8 Sep"])

    #expect(second.dayView.rows.map(\.isWaiting) == [false])
    let tick = second.dayView.rows.first?.tick(asOf: date(2026, 9, 22))
    #expect(tick?.commitment == contactLenses)
    #expect(tick?.date == date(2026, 9, 22))

    #expect(third.dayView.rows.map(\.isWaiting) == [true])
    #expect(third.dayView.rows.map(\.rhythmInWords) == ["since Tue 22 Sep"])
}

@MainActor
@Test("a due day holding any record does not wait, a decline and a total short of its target included")
func aDueDayHoldingAnyRecordDoesNotWaitADeclineAndATotalShortOfItsTargetIncluded() throws {
    let places = Places()
    let contactLenses = lenses()
    let filter = everyNDays("Filter", 14, from: augustTwentyFifth)
    let razor = everyNDays("Razor", 14, from: augustTwentyFifth)
    let water = everyNDays(
        "Water", 14, from: augustTwentyFifth, kind: .total(target: Commitment.Target(140)!))
    let dueDay = date(2026, 9, 8)
    let records = try RecordStore(at: places.record)
    try records.add(Tick(contactLenses, on: dueDay)!)
    try records.add(Decline(for: filter, on: dueDay, reason: nil)!)
    try records.add(Addition(37, for: water, on: dueDay)!)

    let day = screen(of: [contactLenses, filter, razor, water], asOf: date(2026, 9, 10), at: places)

    #expect(day.dayView.rows.map(\.name) == ["Razor"])
    #expect(day.dayView.rows.map(\.isWaiting) == [true])
}

@MainActor
@Test("a due day does not wait while something of its commitment stands after it")
func aDueDayDoesNotWaitWhileSomethingOfItsCommitmentStandsAfterIt() throws {
    let tuesday = date(2026, 9, 1)

    // A shift with a day after it.
    let shiftedPlaces = Places()
    let nails = everyNDays("Nails", 4, from: augustSixth)
    let store = try RosterStore(at: shiftedPlaces.roster)
    try store.add(nails)
    try store.shift(nails, from: date(2026, 9, 3), to: date(2026, 9, 5))
    #expect(screen(of: [], asOf: tuesday, at: shiftedPlaces).dayView.rows.isEmpty)

    // An era kept from a day after it.
    let changedPlaces = Places()
    let ranged = everyNDays(
        "Nails", 4, from: augustSixth,
        kind: .number(range: Commitment.Range(lowest: 1, highest: 10)!))
    try RosterStore(at: changedPlaces.roster).add(ranged)
    let commitments = CommitmentsScreen(
        asOf: date(2026, 8, 31), keepingRosterAt: changedPlaces.roster,
        keepingRecordAt: changedPlaces.record, keepingOneOffsAt: changedPlaces.oneOffs)
    let refusal = commitments.change(
        ranged, toName: "Nails", on: .everyNDays(4), keptFrom: augustSixth, under: nil,
        lowest: "1", highest: "5")
    #expect(refusal == nil)
    #expect(try RosterStore(at: changedPlaces.roster).roster.eras(of: ranged).count == 2)
    #expect(screen(of: [], asOf: tuesday, at: changedPlaces).dayView.rows.isEmpty)

    // A record on a day after it.
    let recordedPlaces = Places()
    let day = screen(of: [nails], asOf: date(2026, 9, 3), at: recordedPlaces)
    try day.tick(day.dayView.rows[0])
    day.shown(asOf: date(2026, 9, 2))
    #expect(day.dayView.rows.isEmpty)
}

@MainActor
@Test("nothing waits while days away cover the today, and the count begun again after them is waited for from there")
func nothingWaitsWhileDaysAwayCoverTheTodayAndTheCountBegunAgainAfterThemIsWaitedForFromThere() throws {
    let places = Places()
    let nails = everyNDays("Nails", 4, from: augustSixth)
    let store = try RosterStore(at: places.roster)
    try store.add(nails)
    var away = store.roster
    away.sayDaysAway(named: nil, from: date(2026, 9, 1), through: date(2026, 9, 5), over: [nails])
    try store.replace(with: away)

    func rows(asOf today: CalendarDate) -> [DayView.Row] {
        screen(of: [], asOf: today, at: places).dayView.rows
    }

    #expect(rows(asOf: date(2026, 8, 31)).map(\.isWaiting) == [true])
    #expect(rows(asOf: date(2026, 8, 31)).map(\.rhythmInWords) == ["since Sun 30 Aug"])
    #expect(rows(asOf: date(2026, 9, 1)).isEmpty)
    #expect(rows(asOf: date(2026, 9, 5)).isEmpty)
    #expect(rows(asOf: date(2026, 9, 6)).map(\.isWaiting) == [false])
    #expect(rows(asOf: date(2026, 9, 7)).map(\.isWaiting) == [true])
    #expect(rows(asOf: date(2026, 9, 7)).map(\.rhythmInWords) == ["since Sun 6 Sep"])
}

@MainActor
@Test("a commitment on any other schedule, one due every day and one stopped have no day waiting")
func aCommitmentOnAnyOtherScheduleOneDueEveryDayAndOneStoppedHaveNoDayWaiting() throws {
    let places = Places()
    let gym = Commitment(
        name: "Gym", schedule: .weekdays([.monday, .wednesday, .saturday]), keptFrom: januaryFirst)!
    let finances = Commitment(
        name: "Finances", schedule: .dayOfMonth(DayOfMonth(day: 31)!), keptFrom: januaryFirst)!
    let reading = Commitment(
        name: "Reading", schedule: .weeklyQuota(WeeklyQuota(timesPerWeek: 3)!),
        keptFrom: januaryFirst)!
    let stretch = everyNDays("Stretch", 1, from: date(2026, 8, 20))
    let nails = everyNDays("Nails", 4, from: augustSixth)
    let store = try RosterStore(at: places.roster)
    for commitment in [gym, finances, reading, stretch, nails] {
        try store.add(commitment)
    }
    try store.retire(finances, keptUntil: date(2026, 8, 31))
    try store.retire(nails, keptUntil: date(2026, 8, 31))

    let day = screen(of: [], asOf: date(2026, 9, 1), at: places)

    #expect(day.dayView.rows.map(\.name) == ["Reading", "Stretch"])
    #expect(day.dayView.rows.map(\.isWaiting) == [false, false])
}

@MainActor
@Test("a day a shift put a due day on waits as any other due day does")
func aDayAShiftPutADueDayOnWaitsAsAnyOtherDueDayDoes() throws {
    let places = Places()
    let nails = everyNDays("Nails", 4, from: augustSixth)
    let store = try RosterStore(at: places.roster)
    try store.add(nails)
    try store.shift(nails, from: date(2026, 8, 30), to: date(2026, 8, 31))

    let day = screen(of: [], asOf: date(2026, 9, 3), at: places)

    #expect(day.dayView.rows.map(\.isWaiting) == [true])
    #expect(day.dayView.rows.map(\.rhythmInWords) == ["since Mon 31 Aug"])
}

@MainActor
@Test("a day screen that cannot read its record draws no waiting row")
func aDayScreenThatCannotReadItsRecordDrawsNoWaitingRow() throws {
    let places = Places()
    try FileManager.default.createDirectory(
        at: places.record.deletingLastPathComponent(), withIntermediateDirectories: true)
    try Data([0x00, 0xFF, 0x13]).write(to: places.record)

    let day = screen(of: [lenses()], asOf: date(2026, 9, 10), at: places)

    #expect(day.dayView.rows.isEmpty)
}

@MainActor
@Test("a waiting row says the day it waits since in place of its rhythm, by weekday and date")
func aWaitingRowSaysTheDayItWaitsSinceInPlaceOfItsRhythmByWeekdayAndDate() {
    let day = screen(of: [lenses()], asOf: date(2026, 9, 10), at: Places())

    #expect(day.dayView.rows.map(\.isWaiting) == [true])
    #expect(day.dayView.rows.map(\.rhythmInWords) == ["since Tue 8 Sep"])

    day.showDay(date(2026, 9, 8))
    #expect(day.dayView.rows.map(\.isWaiting) == [false])
    #expect(day.dayView.rows.map(\.rhythmInWords) == ["Every 14 days"])
}

@MainActor
@Test("a waiting row says the day it waits since in the rhythm's place while the rhythm switch is off, and while it is on")
func aWaitingRowSaysTheDayItWaitsSinceInTheRhythmsPlaceWhileTheRhythmSwitchIsOffAndWhileItIsOn() {
    let places = Places()
    let rhythmSwitch = RhythmSwitch(at: places.rhythmSwitch)
    rhythmSwitch.turnOff()
    let day = screen(
        of: [lenses()], asOf: date(2026, 9, 10), at: places, rhythmSwitch: rhythmSwitch)

    #expect(day.wordsInRhythmsPlace(of: day.dayView.rows[0]) == "since Tue 8 Sep")

    rhythmSwitch.turnOn()
    #expect(day.wordsInRhythmsPlace(of: day.dayView.rows[0]) == "since Tue 8 Sep")
}

@MainActor
@Test("a waiting row carries the mark Waiting until it is kept")
func aWaitingRowCarriesTheMarkWaitingUntilItIsKept() throws {
    let places = Places()
    let contactLenses = lenses()
    let reading = Commitment(
        name: "Reading", schedule: .weeklyQuota(WeeklyQuota(timesPerWeek: 3)!),
        keptFrom: januaryFirst)!
    let records = try RecordStore(at: places.record)
    try records.add(Tick(reading, on: date(2026, 9, 7))!)
    try records.add(Tick(reading, on: date(2026, 9, 8))!)

    let day = screen(
        of: [contactLenses, reading, daily("Creatine")], asOf: date(2026, 9, 13), at: places)

    func marks() -> [String: String?] {
        Dictionary(uniqueKeysWithValues: day.dayView.rows.map { ($0.name, day.mark(on: $0)) })
    }

    #expect(
        marks() == ["Contact lenses": "Waiting", "Reading": "Needed today", "Creatine": nil])

    try day.tick(day.dayView.rows.first { $0.name == "Contact lenses" }!)

    #expect(marks()["Contact lenses"] == .some(nil))
}

@MainActor
@Test("a waiting row is a different row from the one its due day makes once shifted to the today")
func aWaitingRowIsADifferentRowFromTheOneItsDueDayMakesOnceShiftedToTheToday() throws {
    let today = date(2026, 9, 10)
    let day = screen(of: [lenses()], asOf: today, at: Places())
    let before = day.dayView.rows[0]

    try day.shift(before, to: today)

    let after = day.dayView.rows[0]
    #expect(before != after)
    #expect([before.name, after.name] == ["Contact lenses", "Contact lenses"])
    #expect([before.date, after.date] == [today, today])
    #expect([before.isKept, after.isKept] == [false, false])

    let again = screen(of: [lenses()], asOf: today, at: Places())
    let held = again.dayView.rows[0]
    try again.tick(again.dayView.rows[0])
    try again.tick(again.dayView.rows[0])
    #expect(again.dayView.rows == [held])
}
