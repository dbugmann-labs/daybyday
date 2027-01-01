import Foundation
import Testing

@testable import DayByDayKit

private func date(_ year: Int, _ month: Int, _ day: Int) -> CalendarDate {
    CalendarDate(year: year, month: month, day: day)!
}

private func time(_ hour: Int, _ minute: Int) -> TimeOfDay {
    TimeOfDay(hour: hour, minute: minute)!
}

private func freshDirectory() -> URL {
    FileManager.default.temporaryDirectory
        .appendingPathComponent(UUID().uuidString, isDirectory: true)
}

private func freshHappeningPlace() -> URL {
    freshDirectory().appendingPathComponent("happenings.json")
}

/// Happenings made in order at `place`, answered in the order made.
@discardableResult
private func makeHappenings(_ names: [String], at place: URL) throws -> [Happening] {
    let store = try HappeningStore(at: place)
    return try names.map { name in
        let happening = try #require(Happening(name: name))
        try store.add(happening)
        return happening
    }
}

/// An occurrence noted at `place`.
private func note(
    _ happening: Happening, on day: CalendarDate, at time: TimeOfDay? = nil,
    saying note: String? = nil, at place: URL
) throws {
    let store = try HappeningStore(at: place)
    try store.note(Occurrence(of: happening, on: day, at: time, saying: note))
}

@MainActor
private func screen(asOf day: CalendarDate, at place: URL) -> CommitmentsScreen {
    let directory = freshDirectory()
    return CommitmentsScreen(
        asOf: day, keepingRosterAt: directory.appendingPathComponent("roster.json"),
        keepingRecordAt: directory.appendingPathComponent("record.json"),
        keepingHappeningsAt: place)
}

/// The days of the month calendar named `month`, the 1st first.
private func days(
    of month: String, in lookBack: HappeningLookBack
) throws -> [HappeningLookBack.Day] {
    let calendar = try #require(lookBack.months.first { $0.inWords == month })
    return calendar.rows.flatMap { $0 }.compactMap { $0 }
}

@MainActor
@Test(
    "a happening's look-back says a month calendar for each month it counts, one with no occurrence among them"
)
func aHappeningsLookBackSaysAMonthCalendarForEachMonthItCountsOneWithNoOccurrenceAmongThem() throws
{
    let place = freshHappeningPlace()
    let kopfweh = try makeHappenings(["Kopfweh"], at: place)[0]
    try note(kopfweh, on: date(2026, 7, 14), at: time(18, 0), at: place)
    try note(kopfweh, on: date(2026, 8, 12), at: time(9, 0), at: place)
    try note(kopfweh, on: date(2026, 10, 2), at: time(18, 40), at: place)
    let commitments = screen(asOf: date(2026, 10, 3), at: place)

    let lookBack = try #require(commitments.lookBack(at: kopfweh))

    let named = ["October 2026", "September 2026", "August 2026", "July 2026"]
    #expect(lookBack.months.filter { !$0.rows.isEmpty }.map(\.inWords) == named)
    let september = try days(of: "September 2026", in: lookBack)
    #expect(september.count == 30)
    #expect(september.allSatisfy { $0.occurrences.isEmpty })

    commitments.askToStop(kopfweh)
    #expect(commitments.confirmStoppingHappening() == nil)
    let stopped = try #require(commitments.lookBack(at: kopfweh))
    #expect(stopped.months.filter { !$0.rows.isEmpty }.map(\.inWords) == named)
}

@MainActor
@Test(
    "a happening's month calendar says every day of its month in the place of its weekday, Monday first"
)
func aHappeningsMonthCalendarSaysEveryDayOfItsMonthInThePlaceOfItsWeekdayMondayFirst() throws {
    let place = freshHappeningPlace()
    let kopfweh = try makeHappenings(["Kopfweh"], at: place)[0]
    try note(kopfweh, on: date(2026, 8, 12), at: time(9, 0), at: place)

    let lookBack = try #require(screen(asOf: date(2026, 10, 3), at: place).lookBack(at: kopfweh))

    func numbers(of month: String) throws -> [[Int?]] {
        let calendar = try #require(lookBack.months.first { $0.inWords == month })
        return calendar.rows.map { row in row.map { $0?.number } }
    }
    let october = try numbers(of: "October 2026")
    #expect(october.count == 5)
    #expect(october.allSatisfy { $0.count == 7 })
    #expect(october.first == [nil, nil, nil, 1, 2, 3, 4])
    #expect(october.last == [26, 27, 28, 29, 30, 31, nil])
    #expect(october.flatMap { $0 }.compactMap { $0 } == Array(1...31))
    let august = try numbers(of: "August 2026")
    #expect(august.count == 6)
    #expect(august.allSatisfy { $0.count == 7 })
    #expect(august.first == [nil, nil, nil, nil, nil, 1, 2])
    #expect(august.last == [31, nil, nil, nil, nil, nil, nil])
    #expect(august.flatMap { $0 }.compactMap { $0 } == Array(1...31))
}

@MainActor
@Test("a happening's month calendar says how many times the happening came on each day")
func aHappeningsMonthCalendarSaysHowManyTimesTheHappeningCameOnEachDay() throws {
    let place = freshHappeningPlace()
    let made = try makeHappenings(["Augenmigräne", "Kopfweh"], at: place)
    let (augenmigraene, kopfweh) = (made[0], made[1])
    for day in [2, 5, 19] {
        try note(kopfweh, on: date(2026, 10, day), at: time(7, 15), at: place)
    }
    for day in [8, 25] {
        try note(kopfweh, on: date(2026, 10, day), at: time(7, 15), at: place)
        try note(kopfweh, on: date(2026, 10, day), at: time(18, 40), at: place)
    }
    for _ in 1...3 {
        try note(kopfweh, on: date(2026, 10, 10), at: nil, at: place)
    }
    try note(augenmigraene, on: date(2026, 10, 6), at: nil, at: place)

    let lookBack = try #require(screen(asOf: date(2026, 10, 25), at: place).lookBack(at: kopfweh))

    let counts = Dictionary(
        uniqueKeysWithValues: try days(of: "October 2026", in: lookBack).map {
            ($0.number, $0.occurrences.count)
        })
    #expect(
        counts.filter { $0.value != 0 } == [2: 1, 5: 1, 19: 1, 8: 2, 25: 2, 10: 3])
    #expect(counts.count == 31)
    #expect(counts[6] == 0)
    #expect(lookBack.months.first?.countInWords == "10 times")
}
