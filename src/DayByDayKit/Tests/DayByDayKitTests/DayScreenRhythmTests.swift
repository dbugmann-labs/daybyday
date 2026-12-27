import Foundation
import Testing

@testable import DayByDayKit

private func date(_ year: Int, _ month: Int, _ day: Int) -> CalendarDate {
    CalendarDate(year: year, month: month, day: day)!
}

private let januaryFirst = date(2026, 1, 1)
private let monday = date(2026, 8, 31)

private let everyDay: Schedule = .weekdays([
    .monday, .tuesday, .wednesday, .thursday, .friday, .saturday, .sunday,
])
private let gymSchedule = Schedule.weekdays([.monday, .wednesday, .saturday])

/// Fresh temporary places of their own, the rhythm switch's included.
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

private func commitment(
    _ name: String, _ schedule: Schedule, kind: Commitment.Kind = .tick
) -> Commitment {
    Commitment(name: name, schedule: schedule, keptFrom: januaryFirst, kind: kind)!
}

@MainActor
private func screen(
    of commitments: [Commitment], asOf today: CalendarDate = monday, at places: Places,
    rhythmSwitch: RhythmSwitch?
) -> DayScreen {
    DayScreen(
        startingFrom: commitments, asOf: today, keepingRecordAt: places.record,
        keepingRosterAt: places.roster, keepingOneOffsAt: places.oneOffs,
        sayingRhythmsWhileOn: rhythmSwitch)
}

@MainActor
private func switchOff(at places: Places) -> RhythmSwitch {
    RhythmSwitch(at: places.rhythmSwitch)
}

/// What `screen` says in the rhythm's place of each row of `view`, in order.
@MainActor
private func said(_ screen: DayScreen, _ view: DayView?) -> [String?] {
    (view?.rows ?? []).map { screen.wordsInRhythmsPlace(of: $0) }
}

@MainActor
@Test(
    "a row on a weekday set, an interval or a day of the month says nothing in the rhythm's place while the rhythm switch is off"
)
func aRowOnAWeekdaySetAnIntervalOrADayOfTheMonthSaysNothingInTheRhythmsPlaceWhileTheRhythmSwitchIsOff() {
    let commitments = [
        commitment("Creatine", everyDay),
        commitment("Gym", gymSchedule),
        commitment("Contact lenses", .everyNDays(DayInterval(days: 14)!, from: monday)),
        commitment("Finances", .dayOfMonth(DayOfMonth(day: 31)!)),
    ]
    let places = Places()
    let day = screen(of: commitments, at: places, rhythmSwitch: switchOff(at: places))

    #expect(said(day, day.dayView) == [nil, nil, nil, nil])
    #expect(
        day.dayView.rows.map(\.rhythmInWords)
            == ["Every day", "Mon, Wed, Sat", "Every 14 days", "The 31st"])

    let others = Places()
    let handedNone = screen(of: commitments, at: others, rhythmSwitch: nil)

    #expect(said(handedNone, handedNone.dayView) == [nil, nil, nil, nil])
}

@MainActor
@Test(
    "a weekly-quota row says its standing in the rhythm's place while the rhythm switch is off, met or not and on any day"
)
func aWeeklyQuotaRowSaysItsStandingInTheRhythmsPlaceWhileTheRhythmSwitchIsOffMetOrNotAndOnAnyDay()
    throws
{
    let reading = commitment("Reading", .weeklyQuota(WeeklyQuota(timesPerWeek: 3)!))
    let wednesday = date(2026, 9, 2)

    let places = Places()
    try RecordStore(at: places.record).add(Tick(reading, on: monday)!)
    let day = screen(of: [reading], asOf: wednesday, at: places, rhythmSwitch: switchOff(at: places))

    #expect(said(day, day.dayView) == ["1/3x a week"])
    #expect(said(day, day.previousDayView) == ["1/3x a week"])
    #expect(said(day, day.nextDayView) == ["1/3x a week"])

    let met = Places()
    let store = try RecordStore(at: met.record)
    for ticked in [monday, date(2026, 9, 1), wednesday] {
        try store.add(Tick(reading, on: ticked)!)
    }
    let kept = screen(of: [reading], asOf: wednesday, at: met, rhythmSwitch: switchOff(at: met))

    #expect(said(kept, kept.dayView) == ["3/3x a week"])
}

@MainActor
@Test(
    "a shifted row says where its due day came from or went in the rhythm's place while the rhythm switch is off"
)
func aShiftedRowSaysWhereItsDueDayCameFromOrWentInTheRhythmsPlaceWhileTheRhythmSwitchIsOff() throws {
    let places = Places()
    let gym = commitment("Gym", gymSchedule)
    let tuesday = date(2026, 9, 1)
    let store = try RosterStore(at: places.roster)
    try store.add(gym)
    try store.shift(gym, from: monday, to: tuesday)

    let day = screen(of: [], asOf: tuesday, at: places, rhythmSwitch: switchOff(at: places))

    #expect(said(day, day.dayView) == ["from Mon 31 Aug"])
    #expect(said(day, day.previousDayView) == ["to Tue 1 Sep"])
    day.showNextDay()
    #expect(day.dayView.rows.map(\.name) == ["Gym"])
    #expect(said(day, day.dayView) == [nil])
}

@MainActor
@Test(
    "a row that is kept, declined or on a day not yet arrived says nothing in the rhythm's place while the rhythm switch is off"
)
func aRowThatIsKeptDeclinedOrOnADayNotYetArrivedSaysNothingInTheRhythmsPlaceWhileTheRhythmSwitchIsOff()
    throws
{
    let creatine = commitment("Creatine", everyDay)
    let gym = commitment("Gym", gymSchedule)
    let places = Places()
    let store = try RecordStore(at: places.record)
    try store.add(Tick(creatine, on: monday)!)
    try store.add(Decline(for: gym, on: monday, reason: "Ill")!)
    let day = screen(of: [creatine, gym], at: places, rhythmSwitch: switchOff(at: places))

    #expect(day.dayView.rows.map(\.name) == ["Creatine", "Gym"])
    #expect(day.dayView.rows[0].isKept)
    #expect(day.dayView.rows[1].isDeclined)
    #expect(day.dayView.rows[1].declineReason == "Ill")
    #expect(said(day, day.dayView) == [nil, nil])

    for view in [day.previousDayView, day.nextDayView] {
        let row = try #require(view?.rows.first { $0.name == "Creatine" })
        #expect(day.wordsInRhythmsPlace(of: row) == nil)
    }
}

@MainActor
@Test("a total row's entry says its sum of its target whether the rhythm switch is off or on")
func aTotalRowsEntrySaysItsSumOfItsTargetWhetherTheRhythmSwitchIsOffOrOn() throws {
    let protein = commitment("Protein", everyDay, kind: .total(target: Commitment.Target(140)!))
    let places = Places()
    try RecordStore(at: places.record).add(Addition(37, for: protein, on: monday)!)
    let rhythmSwitch = switchOff(at: places)
    let day = screen(of: [protein], at: places, rhythmSwitch: rhythmSwitch)

    #expect(said(day, day.dayView) == [nil])
    #expect(day.dayView.rows[0].totalEntry(asOf: monday)?.soFarOfTarget == "37 of 140")

    rhythmSwitch.turnOn()

    #expect(said(day, day.dayView) == ["Every day"])
    #expect(day.dayView.rows[0].totalEntry(asOf: monday)?.soFarOfTarget == "37 of 140")
}

@MainActor
@Test("every row says its own words in the rhythm's place while the rhythm switch is on")
func everyRowSaysItsOwnWordsInTheRhythmsPlaceWhileTheRhythmSwitchIsOn() throws {
    let commitments = [
        commitment("Creatine", everyDay),
        commitment("Gym", gymSchedule),
        commitment("Contact lenses", .everyNDays(DayInterval(days: 14)!, from: monday)),
        commitment("Finances", .dayOfMonth(DayOfMonth(day: 31)!)),
        commitment("Reading", .weeklyQuota(WeeklyQuota(timesPerWeek: 3)!)),
    ]
    let places = Places()
    let rhythmSwitch = switchOff(at: places)
    rhythmSwitch.turnOn()
    let day = screen(of: commitments, at: places, rhythmSwitch: rhythmSwitch)

    #expect(
        said(day, day.dayView)
            == ["Every day", "Mon, Wed, Sat", "Every 14 days", "The 31st", "0/3x a week"])

    try day.shift(day.dayView.rows[1], to: date(2026, 9, 1))

    let shifted = try #require(day.dayView.rows.first { $0.name == "Gym" })
    #expect(day.wordsInRhythmsPlace(of: shifted) == "to Tue 1 Sep")
    let landed = try #require(day.nextDayView?.rows.first { $0.name == "Gym" })
    #expect(day.wordsInRhythmsPlace(of: landed) == "from Mon 31 Aug")
}

private func bytes(_ places: Places) -> [Data?] {
    [places.record, places.roster].map { try? Data(contentsOf: $0) }
}

@MainActor
@Test("a rhythm switch turned on or off is followed at once, and changes nothing else a day screen holds")
func aRhythmSwitchTurnedOnOrOffIsFollowedAtOnceAndChangesNothingElseADayScreenHolds() throws {
    let weight = commitment(
        "Weight", everyDay, kind: .number(range: Commitment.Range(lowest: 40, highest: 150)!))
    let places = Places()
    let rhythmSwitch = switchOff(at: places)
    let day = screen(of: [weight], at: places, rhythmSwitch: rhythmSwitch)
    try day.enter("200", on: day.dayView.rows[0])
    let held = day.dayView
    let kept = bytes(places)

    rhythmSwitch.turnOn()

    #expect(said(day, day.dayView) == ["Every day"])
    #expect(said(day, day.previousDayView) == ["Every day"])
    #expect(said(day, day.nextDayView) == ["Every day"])
    #expect(day.dayView == held)
    #expect(day.notice?.row == day.dayView.rows[0])
    #expect(day.notice?.cause == "Must be between 40 and 150")
    #expect(bytes(places) == kept)

    rhythmSwitch.turnOff()

    #expect(said(day, day.dayView) == [nil])
    #expect(said(day, day.previousDayView) == [nil])
    #expect(said(day, day.nextDayView) == [nil])
}
