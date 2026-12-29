import Foundation
import Testing

@testable import DayByDayKit

/// Fresh places, a record and a roster in one temporary directory.
struct WeekPlaces {
    let directory: URL
    let record: URL
    let roster: URL
    let oneOffs: URL

    init() {
        directory = FileManager.default.temporaryDirectory
            .appendingPathComponent(UUID().uuidString, isDirectory: true)
        record = directory.appendingPathComponent("record.json")
        roster = directory.appendingPathComponent("roster.json")
        oneOffs = directory.appendingPathComponent("one-offs.json")
    }

    @MainActor
    func week(asOf today: CalendarDate) -> WeekScreen {
        WeekScreen(asOf: today, keepingRecordAt: record, keepingRosterAt: roster)
    }
}

private func date(_ year: Int, _ month: Int, _ day: Int) -> CalendarDate {
    CalendarDate(year: year, month: month, day: day)!
}

private let letters = ["M", "T", "W", "T", "F", "S", "S"]

@MainActor
@Test("a week screen says its week in words, and each day by its letter and its date")
func aWeekScreenSaysItsWeekInWordsAndEachDayByItsLetterAndItsDate() {
    let screen = WeekPlaces().week(asOf: date(2026, 12, 24))

    #expect(screen.week.inWords == "21–27 Dec 2026")
    #expect(screen.week.days.map(\.letter) == letters)
    #expect(screen.week.days.map(\.date) == (21...27).map { date(2026, 12, $0) })
    #expect(screen.week.days.map(\.isToday) == [false, false, false, true, false, false, false])

    let turn = WeekPlaces().week(asOf: date(2027, 1, 1))
    #expect(turn.week.inWords == "28 Dec 2026 – 3 Jan 2027")
    #expect(turn.week.days.first?.date == date(2026, 12, 28))
    #expect(turn.week.days.last?.date == date(2027, 1, 3))
}

@MainActor
@Test("a week at either end of the calendar holds seven letters, and no date past that end")
func aWeekAtEitherEndOfTheCalendarHoldsSevenLettersAndNoDatePastThatEnd() {
    let first = WeekPlaces().week(asOf: date(1583, 1, 1))

    #expect(first.week.inWords == "1–2 Jan 1583")
    #expect(first.week.days.map(\.letter) == letters)
    #expect(
        first.week.days.map(\.date) == [nil, nil, nil, nil, nil, date(1583, 1, 1), date(1583, 1, 2)])

    let last = WeekPlaces().week(asOf: date(9999, 12, 31))
    #expect(last.week.inWords == "27–31 Dec 9999")
    #expect(last.week.days.map(\.letter) == letters)
    #expect(last.week.days.map(\.date).suffix(2) == [nil, nil])

    #expect(first.previousWeek == nil)
    #expect(first.nextWeek == nil)
    #expect(last.previousWeek == nil)
    #expect(last.nextWeek == nil)
}
