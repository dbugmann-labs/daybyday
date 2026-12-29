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
