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

@MainActor
@Test(
    "a happening's month calendar says the days after today as still to come, and none before the earliest occurrence"
)
func aHappeningsMonthCalendarSaysTheDaysAfterTodayAsStillToComeAndNoneBeforeTheEarliestOccurrence()
    throws
{
    let place = freshHappeningPlace()
    let kopfweh = try makeHappenings(["Kopfweh"], at: place)[0]
    try note(kopfweh, on: date(2026, 7, 14), at: time(18, 0), at: place)

    let lookBack = try #require(screen(asOf: date(2026, 7, 20), at: place).lookBack(at: kopfweh))

    let july = try days(of: "July 2026", in: lookBack)
    #expect(july.filter(\.isToCome).map(\.number) == Array(21...31))
    #expect(july.filter(\.isToday).map(\.number) == [20])

    let later = try #require(screen(asOf: date(2026, 8, 1), at: place).lookBack(at: kopfweh))
    let julyLater = try days(of: "July 2026", in: later)
    #expect(julyLater.count == 31)
    #expect(julyLater.allSatisfy { !$0.isToCome && !$0.isToday })
    let august = try days(of: "August 2026", in: later)
    #expect(august.filter(\.isToCome).map(\.number) == Array(2...31))
}

@MainActor
@Test(
    "a day after today that holds an occurrence is not still to come in a happening's month calendar"
)
func aDayAfterTodayThatHoldsAnOccurrenceIsNotStillToComeInAHappeningsMonthCalendar() throws {
    let place = freshHappeningPlace()
    let kopfweh = try makeHappenings(["Kopfweh"], at: place)[0]
    try note(kopfweh, on: date(2026, 10, 20), at: time(9, 0), at: place)
    try note(kopfweh, on: date(2026, 11, 4), at: time(9, 0), at: place)

    let lookBack = try #require(screen(asOf: date(2026, 10, 31), at: place).lookBack(at: kopfweh))

    let november = try days(of: "November 2026", in: lookBack)
    #expect(november.count == 30)
    let fourth = try #require(november.first { $0.number == 4 })
    #expect(fourth.occurrences.count == 1)
    #expect(!fourth.isToCome)
    #expect(november.filter(\.isToCome).map(\.number) == Array(1...30).filter { $0 != 4 })
    #expect(november.allSatisfy { !$0.isToday })
}

@MainActor
@Test("days away change nothing a happening's month calendar says")
func daysAwayChangeNothingAHappeningsMonthCalendarSays() throws {
    let place = freshHappeningPlace()
    let kopfweh = try makeHappenings(["Kopfweh"], at: place)[0]
    try note(kopfweh, on: date(2026, 10, 13), at: time(9, 0), at: place)
    let directory = freshDirectory()
    let roster = directory.appendingPathComponent("roster.json")
    let record = directory.appendingPathComponent("record.json")
    let gym = try #require(
        Commitment(
            name: "Gym",
            schedule: .weekdays([
                .monday, .tuesday, .wednesday, .thursday, .friday, .saturday, .sunday,
            ]),
            keptFrom: date(2026, 10, 1), kind: .tick))
    try RosterStore(at: roster).add(gym)
    func commitments(asOf day: CalendarDate) -> CommitmentsScreen {
        CommitmentsScreen(
            asOf: day, keepingRosterAt: roster, keepingRecordAt: record,
            keepingHappeningsAt: place)
    }
    #expect(
        commitments(asOf: date(2026, 10, 12)).sayDaysAway(
            named: "Mallorca", from: date(2026, 10, 12), through: date(2026, 10, 18), over: [gym])
            == nil)

    let lookBack = try #require(commitments(asOf: date(2026, 10, 15)).lookBack(at: kopfweh))

    let october = try days(of: "October 2026", in: lookBack)
    #expect(october.filter { !$0.occurrences.isEmpty }.map(\.number) == [13])
    #expect(october.first { $0.number == 13 }?.occurrences.count == 1)
    #expect(october.filter(\.isToCome).map(\.number) == Array(16...31))
    let withoutARoster = screen(asOf: date(2026, 10, 15), at: place).lookBack(at: kopfweh)
    #expect(lookBack == withoutARoster)
}

@MainActor
@Test(
    "a happening's month calendar reads out a day's occurrences earliest first, those with no time last"
)
func aHappeningsMonthCalendarReadsOutADaysOccurrencesEarliestFirstThoseWithNoTimeLast() throws {
    let place = freshHappeningPlace()
    let kopfweh = try makeHappenings(["Kopfweh"], at: place)[0]
    let day = date(2026, 10, 8)
    try note(kopfweh, on: day, at: nil, saying: "first", at: place)
    try note(kopfweh, on: day, at: time(18, 40), saying: "Behind the left eye", at: place)
    try note(kopfweh, on: day, at: time(7, 15), saying: "Woke up with it.", at: place)
    try note(kopfweh, on: day, at: time(18, 40), saying: "links", at: place)
    try note(kopfweh, on: day, at: nil, at: place)

    let lookBack = try #require(screen(asOf: date(2026, 10, 25), at: place).lookBack(at: kopfweh))

    let eighth = try #require(
        days(of: "October 2026", in: lookBack).first { $0.number == 8 })
    #expect(eighth.dayInWords == "8 October 2026")
    #expect(
        eighth.occurrences.map(\.timeInWords) == ["07:15", "18:40", "18:40", "no time", "no time"])
    #expect(
        eighth.occurrences.map(\.note)
            == ["Woke up with it.", "Behind the left eye", "links", "first", nil])
    #expect(
        lookBack.occurrences.map(\.timeInWords) == ["18:40", "18:40", "07:15", "no time", "no time"])
    #expect(
        lookBack.occurrences.map(\.note)
            == ["links", "Behind the left eye", "Woke up with it.", nil, "first"])
}

@MainActor
@Test("a happening's month calendar reads out an occurrence's note whole, every line break kept")
func aHappeningsMonthCalendarReadsOutAnOccurrencesNoteWholeEveryLineBreakKept() throws {
    let place = freshHappeningPlace()
    let kopfweh = try makeHappenings(["Kopfweh"], at: place)[0]
    let note5 = "One.\nTwo.\nThree.\nFour.\nFive."
    try note(kopfweh, on: date(2026, 10, 8), at: time(7, 15), saying: note5, at: place)

    let lookBack = try #require(screen(asOf: date(2026, 10, 25), at: place).lookBack(at: kopfweh))

    let eighth = try #require(
        days(of: "October 2026", in: lookBack).first { $0.number == 8 })
    #expect(eighth.occurrences.map(\.timeInWords) == ["07:15"])
    #expect(eighth.occurrences.map(\.note) == ["One.\nTwo.\nThree.\nFour.\nFive."])
}

@MainActor
@Test(
    "a happening's month calendar reads out the days the happening came on and no other, one after today included"
)
func aHappeningsMonthCalendarReadsOutTheDaysTheHappeningCameOnAndNoOtherOneAfterTodayIncluded()
    throws
{
    let place = freshHappeningPlace()
    let made = try makeHappenings(["Augenmigräne", "Kopfweh"], at: place)
    let (augenmigraene, kopfweh) = (made[0], made[1])
    try note(kopfweh, on: date(2026, 10, 2), at: time(18, 40), at: place)
    try note(kopfweh, on: date(2026, 10, 20), at: time(9, 0), at: place)
    try note(augenmigraene, on: date(2026, 10, 1), at: time(9, 0), at: place)

    let lookBack = try #require(screen(asOf: date(2026, 10, 3), at: place).lookBack(at: kopfweh))

    let october = try days(of: "October 2026", in: lookBack)
    let readOut = Dictionary(
        uniqueKeysWithValues: october.filter { !$0.occurrences.isEmpty }.map {
            ($0.number, $0.occurrences.map(\.timeInWords))
        })
    #expect(readOut == [2: ["18:40"], 20: ["09:00"]])
    #expect(october.count == 31)
}

@MainActor
@Test(
    "a happening's month calendar says a day in words as its date, whether it is today, and how many times it came"
)
func aHappeningsMonthCalendarSaysADayInWordsAsItsDateWhetherItIsTodayAndHowManyTimesItCame() throws
{
    let place = freshHappeningPlace()
    let kopfweh = try makeHappenings(["Kopfweh"], at: place)[0]
    try note(kopfweh, on: date(2026, 10, 2), at: time(7, 15), at: place)
    try note(kopfweh, on: date(2026, 10, 2), at: time(18, 40), at: place)
    try note(kopfweh, on: date(2026, 10, 3), at: time(9, 0), at: place)

    let lookBack = try #require(screen(asOf: date(2026, 10, 3), at: place).lookBack(at: kopfweh))

    let words = try days(of: "October 2026", in: lookBack).map(\.inWords)
    #expect(
        Array(words.prefix(4)) == [
            "1 October 2026", "2 October 2026, 2 times", "3 October 2026, today, 1 time",
            "4 October 2026",
        ])
    let later = try #require(screen(asOf: date(2026, 10, 4), at: place).lookBack(at: kopfweh))
    let wordsLater = try days(of: "October 2026", in: later).map(\.inWords)
    #expect(wordsLater[2] == "3 October 2026, 1 time")
    #expect(wordsLater[3] == "4 October 2026, today")
}

@MainActor
@Test("a happening's month calendar says a day read out aloud with each occurrence's time and note")
func aHappeningsMonthCalendarSaysADayReadOutAloudWithEachOccurrencesTimeAndNote() throws {
    let place = freshHappeningPlace()
    let kopfweh = try makeHappenings(["Kopfweh"], at: place)[0]
    let day = date(2026, 10, 8)
    try note(kopfweh, on: day, at: nil, saying: "links", at: place)
    try note(kopfweh, on: day, at: time(18, 40), at: place)
    try note(kopfweh, on: day, at: time(7, 15), saying: "Woke up with it", at: place)

    let lookBack = try #require(screen(asOf: date(2026, 10, 25), at: place).lookBack(at: kopfweh))

    let aloud = try days(of: "October 2026", in: lookBack).map(\.readAloud)
    #expect(aloud[7] == "8 October 2026, 3 times, 07:15, Woke up with it, 18:40, no time, links")
    #expect(aloud[8] == "9 October 2026")
    #expect(aloud[24] == "25 October 2026, today")
}

@MainActor
@Test(
    "two of a happening's month calendars that say a day differently are not the same, however alike their lines"
)
func twoOfAHappeningsMonthCalendarsThatSayADayDifferentlyAreNotTheSameHoweverAlikeTheirLines()
    throws
{
    func happeningPlace(second: Int, saying words: String? = nil) throws -> (URL, Happening) {
        let place = freshHappeningPlace()
        let kopfweh = try makeHappenings(["Kopfweh"], at: place)[0]
        try note(kopfweh, on: date(2026, 10, 3), at: time(9, 0), at: place)
        try note(kopfweh, on: date(2026, 10, second), at: time(9, 0), saying: words, at: place)
        return (place, kopfweh)
    }
    let places = [
        try happeningPlace(second: 5), try happeningPlace(second: 6),
        try happeningPlace(second: 5, saying: "links"),
    ]
    func lookBack(_ index: Int, asOf day: CalendarDate) throws -> HappeningLookBack {
        let (place, kopfweh) = places[index]
        return try #require(screen(asOf: day, at: place).lookBack(at: kopfweh))
    }
    let tenth = date(2026, 10, 10)

    let lookBacks = try (0..<3).map { try lookBack($0, asOf: tenth) }

    for said in lookBacks {
        #expect(said.months.map(\.inWords) == ["October 2026"])
        #expect(said.months.map(\.countInWords) == ["2 times"])
    }
    for (first, second) in [(0, 1), (0, 2), (1, 2)] {
        #expect(lookBacks[first].months[0] != lookBacks[second].months[0])
        #expect(lookBacks[first] != lookBacks[second])
    }
    let eleventh = try lookBack(0, asOf: date(2026, 10, 11))
    #expect(eleventh.months[0] != lookBacks[0].months[0])
    #expect(try lookBack(0, asOf: tenth).months[0] == lookBacks[0].months[0])
    #expect(try lookBack(0, asOf: tenth) == lookBacks[0])
}
