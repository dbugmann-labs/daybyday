import Foundation
import Testing

@testable import DayByDayKit

private let today = keepingDate(2026, 9, 10)

private func weekdays(_ name: String, _ days: Set<Weekday>, kind: Commitment.Kind = .tick)
    -> Commitment
{
    Commitment(
        name: name, schedule: .weekdays(days), keptFrom: keepingDate(2026, 1, 1), kind: kind)!
}

/// Whether the content at `place` holds `date` anywhere.
private func content(at place: URL, holds date: CalendarDate) throws -> Bool {
    func found(_ value: Any) -> Bool {
        if let object = value as? [String: Any] {
            if object["year"] as? Int == date.year, object["month"] as? Int == date.month,
                object["day"] as? Int == date.day
            {
                return true
            }
            return object.values.contains(where: found)
        }
        return (value as? [Any])?.contains(where: found) ?? false
    }
    return found(try JSONSerialization.jsonObject(with: Data(contentsOf: place)))
}

/// The commitment named `name` as the roster at `places` holds it on `day`.
private func held(_ name: String, on day: CalendarDate, at places: KeepingPlaces) throws
    -> Commitment
{
    try #require(
        try RosterStore(at: places.roster).roster.commitments(on: day).first { $0.name == name })
}

@MainActor
private func commitmentsScreen(asOf day: CalendarDate, at places: KeepingPlaces)
    -> CommitmentsScreen
{
    CommitmentsScreen(
        asOf: day, keepingRosterAt: places.roster, keepingRecordAt: places.record,
        keepingOneOffsAt: places.oneOffs)
}

/// Changes the rhythm, the day kept from or the range of the commitment named `name`, on a
/// commitments screen as of `day`, and answers what was refused.
@MainActor
private func change(
    _ name: String, on rhythm: Rhythm, keptFrom: CalendarDate,
    lowest: String = "", highest: String = "", asOf day: CalendarDate, at places: KeepingPlaces
) throws -> CommitmentsScreen.Refusal? {
    let screen = commitmentsScreen(asOf: day, at: places)
    let commitment = try #require(screen.kept.first { $0.name == name })
    return screen.change(
        commitment, toName: name, on: rhythm, keptFrom: keptFrom, under: nil, lowest: lowest,
        highest: highest)
}

@MainActor
private func row(_ name: String, of screen: DayScreen) throws -> DayView.Row {
    try #require(screen.dayView.rows.first { $0.name == name })
}

@MainActor
@Test("a due day shifted to the day its rhythm is then shortened on is kept there, and read back after the app is closed and opened again")
func aDueDayShiftedToTheDayItsRhythmIsThenShortenedOnIsKeptThereAndReadBackAfterTheAppIsClosedAndOpenedAgain() throws {
    let places = KeepingPlaces()
    let start = keepingDate(2026, 8, 18)
    let shiftedFrom = keepingDate(2026, 9, 1)
    let monday = keepingDate(2026, 9, 7)
    let day = keepingScreen(
        of: [
            keepingEveryNDays("Contact lenses", 14, from: start),
            keepingEveryNDays("Nails", 4, from: keepingDate(2026, 8, 6)),
        ], asOf: today, at: places)
    day.showDay(monday)
    try day.tick(row("Nails", of: day))
    day.showDay(shiftedFrom)
    try day.shift(row("Contact lenses", of: day), to: today)

    let refusal = try change(
        "Contact lenses", on: .everyNDays(7), keptFrom: start, asOf: today, at: places)
    day.returnedTo(from: commitmentsScreen(asOf: today, at: places))
    day.showDay(today)
    try day.tick(row("Contact lenses", of: day))

    #expect(refusal == nil)
    #expect(try row("Contact lenses", of: day).isKept)
    #expect(try row("Contact lenses", of: day).rhythmInWords == "from Tue 1 Sep")
    let history = try RecordStore(at: places.record).history
    #expect(history.isKept(try held("Contact lenses", on: today, at: places), on: today))
    #expect(history.isKept(try held("Nails", on: monday, at: places), on: monday))
    #expect(try !content(at: places.record, holds: shiftedFrom))
    let again = keepingScreen(asOf: today, at: places)
    again.showDay(shiftedFrom)
    #expect(try row("Contact lenses", of: again).rhythmInWords == "to Thu 10 Sep")
    again.showDay(keepingDate(2026, 9, 17))
    #expect(again.dayView.rows.contains { $0.name == "Contact lenses" })
}

@MainActor
@Test("a due day of a weekday set shifted to the day its rhythm becomes every few days on is kept there, and read back after the app is closed and opened again")
func aDueDayOfAWeekdaySetShiftedToTheDayItsRhythmBecomesEveryFewDaysOnIsKeptThereAndReadBackAfterTheAppIsClosedAndOpenedAgain() throws {
    let places = KeepingPlaces()
    let keptFrom = keepingDate(2026, 8, 3)
    let monday = keepingDate(2026, 9, 7)
    let weight = Commitment(
        name: "Weight", schedule: .weekdays([.monday]), keptFrom: keptFrom,
        kind: .number(range: nil))!
    let day = keepingScreen(of: [weight], asOf: today, at: places)
    day.showDay(monday)
    try day.shift(row("Weight", of: day), to: today)

    let refusal = try change(
        "Weight", on: .everyNDays(2), keptFrom: keptFrom, asOf: today, at: places)
    day.returnedTo(from: commitmentsScreen(asOf: today, at: places))
    day.showDay(today)
    try day.enter("72.5", on: row("Weight", of: day))

    #expect(refusal == nil)
    #expect(try row("Weight", of: day).isKept)
    #expect(try row("Weight", of: day).rhythmInWords == "from Mon 7 Sep")
    let history = try RecordStore(at: places.record).history
    #expect(history.number(for: try held("Weight", on: today, at: places), on: today) == 72.5)
}

@MainActor
@Test("a waiting row kept, its rhythm then shortened, taken back and kept again, is read back after the app is closed and opened again")
func aWaitingRowKeptItsRhythmThenShortenedTakenBackAndKeptAgainIsReadBackAfterTheAppIsClosedAndOpenedAgain() throws {
    let places = KeepingPlaces()
    let start = keepingDate(2026, 8, 18)
    let day = keepingScreen(
        of: [keepingEveryNDays("Contact lenses", 14, from: start)], asOf: today, at: places)
    #expect(try row("Contact lenses", of: day).rhythmInWords == "since Tue 1 Sep")
    try day.tick(row("Contact lenses", of: day))
    let refusal = try change(
        "Contact lenses", on: .everyNDays(7), keptFrom: start, asOf: today, at: places)
    day.returnedTo(from: commitmentsScreen(asOf: today, at: places))

    try day.tick(row("Contact lenses", of: day))
    try day.tick(row("Contact lenses", of: day))

    #expect(refusal == nil)
    let lenses = try held("Contact lenses", on: today, at: places)
    #expect(try RecordStore(at: places.record).history.isKept(lenses, on: today))

    try day.tick(row("Contact lenses", of: day))
    try day.decline(row("Contact lenses", of: day), reason: "Ran out")

    let history = try RecordStore(at: places.record).history
    #expect(history.decline(for: lenses, on: today)?.reason == "Ran out")
}

@MainActor
@Test("a record on a day a count runs on to from a shift made under a longer rhythm is read back after the app is closed and opened again")
func aRecordOnADayACountRunsOnToFromAShiftMadeUnderALongerRhythmIsReadBackAfterTheAppIsClosedAndOpenedAgain() throws {
    let places = KeepingPlaces()
    let start = keepingDate(2026, 8, 18)
    let shiftedFrom = keepingDate(2026, 9, 1)
    let thursday = keepingDate(2026, 9, 17)
    let day = keepingScreen(
        of: [keepingEveryNDays("Contact lenses", 14, from: start)], asOf: today, at: places)
    day.showDay(shiftedFrom)
    try day.shift(row("Contact lenses", of: day), to: today)

    let refusals = [
        try change("Contact lenses", on: .everyNDays(7), keptFrom: start, asOf: today, at: places),
        try change("Contact lenses", on: .everyNDays(7), keptFrom: today, asOf: today, at: places),
        try change(
            "Contact lenses", on: .everyNDays(7), keptFrom: keepingDate(2026, 8, 1), asOf: today,
            at: places),
    ]
    let later = keepingScreen(asOf: thursday, at: places)
    try later.tick(row("Contact lenses", of: later))

    #expect(refusals == [nil, nil, nil])
    #expect(try row("Contact lenses", of: later).isKept)
    let history = try RecordStore(at: places.record).history
    #expect(history.isKept(try held("Contact lenses", on: thursday, at: places), on: thursday))
    #expect(try !content(at: places.record, holds: shiftedFrom))
}

private func day(_ date: CalendarDate) -> String {
    #"{"day":\#(date.day),"month":\#(date.month),"year":\#(date.year)}"#
}

/// The commitment of a record in the form this app writes, the one `digit` names.
private func commitmentJSON(
    _ digit: Int, _ name: String, schedule: String, keptFrom: CalendarDate,
    kind: String = #"{"tick":{}}"#, shiftedFrom: CalendarDate? = nil,
    shiftedTo: CalendarDate? = nil
) -> String {
    let from = shiftedFrom.map { #","shiftedFrom":\#(day($0))"# } ?? ""
    let to = shiftedTo.map { #","shiftedTo":\#(day($0))"# } ?? ""
    let identity = String(repeating: "\(digit)", count: 8)
    return #"{"identity":"\#(identity)-0000-0000-0000-000000000000","name":"\#(name)","#
        + #""keptFrom":\#(day(keptFrom)),"schedule":\#(schedule),"kind":\#(kind)\#(from)\#(to)}"#
}

private func every(_ days: Int, from start: CalendarDate) -> String {
    #"{"everyNDays":\#(days),"from":\#(day(start))}"#
}

private func recordJSON(
    ticks: [(String, CalendarDate)], numbers: [(String, CalendarDate, Int)] = [],
    declines: [(String, CalendarDate)] = []
) -> Data {
    let ticks = ticks.map { #"{"commitment":\#($0.0),"date":\#(day($0.1))}"# }
    let numbers = numbers.map {
        #"{"commitment":\#($0.0),"date":\#(day($0.1)),"number":\#($0.2)}"#
    }
    let declines = declines.map {
        #"{"commitment":\#($0.0),"date":\#(day($0.1)),"reason":null}"#
    }
    return Data(
        (#"{"additions":[],"declines":[\#(declines.joined(separator: ","))],"notes":[],"#
            + #""numbers":[\#(numbers.joined(separator: ","))],"#
            + #""ticks":[\#(ticks.joined(separator: ","))],"#
            + #""version":\#(RecordDocument.currentVersion)}"#).utf8)
}

private func written(_ bytes: Data) throws -> URL {
    let place = KeepingPlaces().record
    try FileManager.default.createDirectory(
        at: place.deletingLastPathComponent(), withIntermediateDirectories: true)
    try bytes.write(to: place)
    return place
}

@Test("a store holding a record beside a shift as long as its interval is read rather than refused")
func aStoreHoldingARecordBesideAShiftAsLongAsItsIntervalIsReadRatherThanRefused() throws {
    let thursday = keepingDate(2026, 9, 10)
    let augustSixth = keepingDate(2026, 8, 6)
    let friday = keepingDate(2026, 9, 4)
    let sunday = keepingDate(2026, 8, 30)
    let lenses = { (from: CalendarDate) in
        commitmentJSON(
            1, "Contact lenses", schedule: every(7, from: thursday), keptFrom: thursday,
            shiftedFrom: from)
    }
    let sheets = commitmentJSON(
        2, "Bed sheets", schedule: every(2, from: thursday), keptFrom: thursday,
        shiftedFrom: keepingDate(2026, 9, 7))
    let nails = commitmentJSON(
        3, "Nails", schedule: every(4, from: augustSixth), keptFrom: augustSixth,
        shiftedFrom: keepingDate(2026, 8, 26), shiftedTo: keepingDate(2026, 8, 31))
    let creatine = commitmentJSON(
        4, "Creatine", schedule: every(1, from: augustSixth), keptFrom: augustSixth)
    let bytes = recordJSON(
        ticks: [(lenses(keepingDate(2026, 9, 1)), thursday), (nails, friday), (creatine, sunday)],
        declines: [(sheets, thursday)])
    let place = try written(bytes)

    let store = try RecordStore(at: place)

    #expect(try Data(contentsOf: place) == bytes)
    let history = store.history
    func formed(_ digit: Int, _ name: String, _ days: Int, from start: CalendarDate) -> Commitment {
        Commitment(
            identity: Commitment.Identity(
                "\(String(repeating: "\(digit)", count: 8))-0000-0000-0000-000000000000")!,
            name: name, schedule: .everyNDays(DayInterval(days: days)!, from: start),
            keptFrom: start, kind: .tick)!
    }
    let contactLenses = formed(1, "Contact lenses", 7, from: thursday)
    let bedSheets = formed(2, "Bed sheets", 2, from: thursday)
    // Due on the day asked about, counting from the day its shift put the due day on.
    let ofNails = formed(3, "Nails", 4, from: keepingDate(2026, 8, 31))
    let ofCreatine = formed(4, "Creatine", 1, from: augustSixth)
    func answers(_ history: History) -> [Bool] {
        [
            history.isKept(contactLenses, on: thursday), history.isKept(ofNails, on: friday),
            history.isKept(ofCreatine, on: sunday),
            history.datesRecorded(for: bedSheets) == [thursday],
        ]
    }
    #expect(answers(history) == [true, true, true, true])
    #expect(history.decline(for: bedSheets, on: thursday) != nil)

    try store.add(Tick(ofCreatine, on: keepingDate(2026, 9, 3))!)

    for gone in [
        keepingDate(2026, 8, 26), keepingDate(2026, 9, 1), keepingDate(2026, 9, 7),
    ] {
        #expect(try !content(at: place, holds: gone))
    }
    let reopened = try RecordStore(at: place).history
    #expect(answers(reopened) == [true, true, true, true])
    #expect(reopened.decline(for: bedSheets, on: thursday) != nil)

    let refused = try written(recordJSON(ticks: [(lenses(thursday), thursday)]))
    #expect(throws: RecordStoreError.notAStore(at: refused)) { try RecordStore(at: refused) }
}

/// The highest of every number range the content at `place` holds.
private func highestKept(at place: URL) throws -> Set<Int> {
    func found(_ value: Any) -> [Int] {
        if let object = value as? [String: Any] {
            return [object["highest"] as? Int].compactMap { $0 } + object.values.flatMap(found)
        }
        return (value as? [Any])?.flatMap(found) ?? []
    }
    return Set(found(try JSONSerialization.jsonObject(with: Data(contentsOf: place))))
}

@MainActor
@Test("a number corrected after its range is widened is kept with the range it was corrected under, and read back after the app is closed and opened again")
func aNumberCorrectedAfterItsRangeIsWidenedIsKeptWithTheRangeItWasCorrectedUnderAndReadBackAfterTheAppIsClosedAndOpenedAgain() throws {
    let places = KeepingPlaces()
    let monday = keepingDate(2026, 8, 31)
    let days: Set<Weekday> = [.monday, .wednesday, .saturday]
    let weight = weekdays(
        "Weight", days, kind: .number(range: Commitment.Range(lowest: 40, highest: 150)!))
    let day = keepingScreen(of: [weight, weekdays("Gym", days)], asOf: monday, at: places)
    try day.tick(row("Gym", of: day))
    try day.enter("72", on: row("Weight", of: day))

    let refusal = try change(
        "Weight", on: .weekdays(days), keptFrom: keepingDate(2026, 1, 1), lowest: "40",
        highest: "200", asOf: monday, at: places)
    day.returnedTo(from: commitmentsScreen(asOf: monday, at: places))
    try day.enter("180", on: row("Weight", of: day))

    #expect(refusal == nil)
    let history = try RecordStore(at: places.record).history
    #expect(history.number(for: try held("Weight", on: monday, at: places), on: monday) == 180)
    #expect(history.isKept(try held("Gym", on: monday, at: places), on: monday))
    #expect(try highestKept(at: places.record) == [200])
}

@Test("a store holding a number outside the range kept beside it is read rather than refused")
func aStoreHoldingANumberOutsideTheRangeKeptBesideItIsReadRatherThanRefused() throws {
    let monday = keepingDate(2026, 8, 31)
    let wednesday = keepingDate(2026, 9, 2)
    let januaryFirst = keepingDate(2026, 1, 1)
    let days = #"{"weekdays":["monday","wednesday","saturday"]}"#
    let weight = commitmentJSON(
        1, "Weight", schedule: days, keptFrom: januaryFirst,
        kind: #"{"number":{"highest":150,"lowest":40}}"#)
    let gym = commitmentJSON(2, "Gym", schedule: days, keptFrom: januaryFirst)
    let bytes = recordJSON(ticks: [(gym, monday)], numbers: [(weight, monday, 180)])
    let place = try written(bytes)

    let store = try RecordStore(at: place)

    #expect(try Data(contentsOf: place) == bytes)
    let ofWeight = Commitment(
        identity: Commitment.Identity("11111111-0000-0000-0000-000000000000")!, name: "Weight",
        schedule: .weekdays([.monday, .wednesday, .saturday]), keptFrom: januaryFirst,
        kind: .number(range: Commitment.Range(lowest: 40, highest: 150)!))!
    let ofGym = Commitment(
        identity: Commitment.Identity("22222222-0000-0000-0000-000000000000")!, name: "Gym",
        schedule: .weekdays([.monday, .wednesday, .saturday]), keptFrom: januaryFirst,
        kind: .tick)!
    #expect(store.history.number(for: ofWeight, on: monday) == 180)
    #expect(store.history.isKept(ofGym, on: monday))

    try store.add(Tick(ofGym, on: wednesday)!)

    let reopened = try RecordStore(at: place).history
    #expect(reopened.number(for: ofWeight, on: monday) == 180)
    #expect(reopened.isKept(ofGym, on: monday))
}

@MainActor
@Test("a due day shifted to before days away and kept after them runs its count on from the today, whatever is unticked later")
func aDueDayShiftedToBeforeDaysAwayAndKeptAfterThemRunsItsCountOnFromTheTodayWhateverIsUntickedLater() throws {
    let places = KeepingPlaces()
    let lenses = keepingLenses()
    let store = try RosterStore(at: places.roster)
    try store.add(lenses)
    try store.shift(lenses, from: keepingDate(2026, 9, 8), to: keepingDate(2026, 9, 1))
    var away = store.roster
    away.sayDaysAway(
        named: nil, from: keepingDate(2026, 9, 3), through: keepingDate(2026, 9, 7),
        over: [lenses])
    try store.replace(with: away)
    let monday = keepingDate(2026, 9, 14)
    let tuesday = keepingDate(2026, 9, 22)
    let nextMonday = keepingDate(2026, 9, 28)
    let day = keepingScreen(asOf: monday, at: places)

    try day.tick(day.dayView.rows[0])

    #expect(day.dayView.rows.map(\.isKept) == [true])
    #expect(day.dayView.rows.map(\.rhythmInWords) == ["from Tue 1 Sep"])
    #expect(keepingWords(day, on: tuesday).isEmpty)
    #expect(keepingWords(day, on: nextMonday).count == 1)

    let later = keepingScreen(asOf: nextMonday, at: places)
    try later.tick(later.dayView.rows[0])
    later.showDay(monday)
    try later.tick(later.dayView.rows[0])

    let again = keepingScreen(asOf: nextMonday, at: places)
    #expect(again.dayView.rows.map(\.isKept) == [true])
    #expect(keepingWords(again, on: tuesday).isEmpty)
}

/// The two days of the shift kept beside the tick the record at `places` holds on `date`.
private func shiftKept(beside date: CalendarDate, at places: KeepingPlaces) throws
    -> [CalendarDate?]
{
    let document = try JSONDecoder().decode(
        RecordDocument.self, from: Data(contentsOf: places.record))
    let tick = try #require(document.ticks.first { $0.date.calendarDate() == date })
    return [
        tick.commitment.shiftedFrom?.calendarDate(), tick.commitment.shiftedTo?.calendarDate(),
    ]
}

/// Opens the places again as of `day` and ticks "Gym" there, which writes the record again.
@MainActor
private func tickGymAgain(asOf day: CalendarDate, at places: KeepingPlaces) throws {
    let again = keepingScreen(asOf: day, at: places)
    let before = try Data(contentsOf: places.record)
    try again.tick(row("Gym", of: again))
    #expect(try Data(contentsOf: places.record) != before)
}

private func everyDay(_ name: String) -> Commitment {
    weekdays(name, [.monday, .tuesday, .wednesday, .thursday, .friday, .saturday, .sunday])
}

@MainActor
@Test("a record counted from a due day kept after days away keeps both shift days when the record is written again")
func aRecordCountedFromADueDayKeptAfterDaysAwayKeepsBothShiftDaysWhenTheRecordIsWrittenAgain() throws {
    let places = KeepingPlaces()
    let lenses = keepingLenses()
    let store = try RosterStore(at: places.roster)
    try store.add(lenses)
    try store.add(everyDay("Gym"))
    try store.shift(lenses, from: keepingDate(2026, 9, 8), to: keepingDate(2026, 9, 1))
    var away = store.roster
    away.sayDaysAway(
        named: nil, from: keepingDate(2026, 9, 3), through: keepingDate(2026, 9, 7),
        over: [lenses])
    try store.replace(with: away)
    let first = keepingScreen(asOf: keepingDate(2026, 9, 14), at: places)
    try first.tick(row("Contact lenses", of: first))
    let monday = keepingDate(2026, 9, 28)
    let later = keepingScreen(asOf: monday, at: places)
    try later.tick(row("Contact lenses", of: later))
    let written = [keepingDate(2026, 9, 1), keepingDate(2026, 9, 14)]
    #expect(try shiftKept(beside: monday, at: places) == written)

    try tickGymAgain(asOf: monday, at: places)

    #expect(try shiftKept(beside: monday, at: places) == written)
    let again = keepingScreen(asOf: monday, at: places)
    #expect(try row("Contact lenses", of: again).isKept)
}

@MainActor
@Test("a record counted from a due day kept on the day a shift had left keeps both shift days once the day kept from is moved up to it")
func aRecordCountedFromADueDayKeptOnTheDayAShiftHadLeftKeepsBothShiftDaysOnceTheDayKeptFromIsMovedUpToIt() throws {
    let places = KeepingPlaces()
    let start = keepingDate(2026, 8, 20)
    let shiftedTo = keepingDate(2026, 8, 22)
    let thursday = keepingDate(2026, 9, 3)
    let later = keepingDate(2026, 9, 17)
    let day = keepingScreen(
        of: [keepingEveryNDays("Contact lenses", 14, from: start), everyDay("Gym")],
        asOf: thursday, at: places)
    try day.shift(row("Contact lenses", of: day), to: shiftedTo)
    try day.tick(row("Contact lenses", of: day))
    let refusal = try change(
        "Contact lenses", on: .everyNDays(14), keptFrom: thursday, asOf: thursday, at: places)
    #expect(refusal == nil)
    let fortnight = keepingScreen(asOf: later, at: places)
    try fortnight.tick(row("Contact lenses", of: fortnight))
    #expect(try shiftKept(beside: later, at: places) == [shiftedTo, thursday])

    try tickGymAgain(asOf: later, at: places)

    #expect(try shiftKept(beside: later, at: places) == [shiftedTo, thursday])
}

private func expectRefused(_ bytes: Data) throws {
    let place = try written(bytes)
    #expect(throws: RecordStoreError.notAStore(at: place)) { try RecordStore(at: place) }
    #expect(try Data(contentsOf: place) == bytes)
}

@Test("a store holding a record on a count's day its shift took the due day from is refused")
func aStoreHoldingARecordOnACountsDayItsShiftTookTheDueDayFromIsRefused() throws {
    let start = keepingDate(2026, 8, 25)
    let date = keepingDate(2026, 9, 22)
    let lenses = commitmentJSON(
        1, "Contact lenses", schedule: every(14, from: start), keptFrom: start, shiftedFrom: date,
        shiftedTo: keepingDate(2026, 9, 8))

    try expectRefused(recordJSON(ticks: [(lenses, date)]))
}

@Test("a store holding a record counted from a shift that landed before its commitment began is refused")
func aStoreHoldingARecordCountedFromAShiftThatLandedBeforeItsCommitmentBeganIsRefused() throws {
    let start = keepingDate(2026, 8, 6)
    let landing = keepingDate(2026, 8, 1)
    func nails(from: CalendarDate) -> String {
        commitmentJSON(
            1, "Nails", schedule: every(4, from: start), keptFrom: start, shiftedFrom: from,
            shiftedTo: landing)
    }

    // On the count from the landing, and on no due day of the schedule.
    try expectRefused(
        recordJSON(ticks: [(nails(from: keepingDate(2026, 8, 3)), keepingDate(2026, 8, 9))]))
    // On the count from the day the shift left, which no shift from the landing back has made.
    try expectRefused(
        recordJSON(ticks: [(nails(from: keepingDate(2026, 8, 11)), keepingDate(2026, 8, 15))]))
}

@Test("a shift of exactly as many days as the interval is kept beside no record")
func aShiftOfExactlyAsManyDaysAsTheIntervalIsKeptBesideNoRecord() throws {
    let start = keepingDate(2026, 8, 6)
    let landing = keepingDate(2026, 9, 10)
    let later = keepingDate(2026, 9, 17)
    let weekly = keepingEveryNDays("Contact lenses", 7, from: start)
    let shifted = Commitment(weekly, shifts: [keepingDate(2026, 9, 3): landing], keepings: [])
    let places = KeepingPlaces()
    let store = try RecordStore(at: places.record)
    try store.add(try #require(Tick(shifted, on: landing)))
    try store.add(try #require(Tick(shifted, on: later)))

    for date in [landing, later] {
        #expect(try shiftKept(beside: date, at: places) == [nil, nil])
    }
    let history = try RecordStore(at: places.record).history
    #expect(history.datesRecorded(for: weekly).sorted { $0.days(until: $1) > 0 } == [landing, later])
}
