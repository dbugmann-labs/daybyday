import Foundation
import Testing

@testable import DayByDayKit

/// Foundation's Gregorian calendar in UTC, which `CalendarDate`'s own arithmetic is held against.
private let foundation: Calendar = {
    var calendar = Calendar(identifier: .gregorian)
    calendar.timeZone = TimeZone(identifier: "UTC")!
    return calendar
}()

private func instant(year: Int, month: Int, day: Int) -> Date {
    foundation.date(from: DateComponents(year: year, month: month, day: day))!
}

/// Whether `date`, reached `steps` days after `first`, is what Foundation says that day is.
private func agrees(_ date: CalendarDate, after steps: Int, from first: CalendarDate) -> Bool {
    let origin = instant(year: first.year, month: first.month, day: first.day)
    let reached = foundation.date(byAdding: .day, value: steps, to: origin)!
    let parts = foundation.dateComponents([.year, .month, .day, .weekday], from: reached)
    return date.year == parts.year && date.month == parts.month && date.day == parts.day
        && date.weekday == Weekday(foundationWeekday: parts.weekday!)
        && date.daysInMonth == foundation.range(of: .day, in: .month, for: reached)!.count
        && first.days(until: date) == steps
        && date.days(until: first) == -steps
        && first.adding(days: steps) == date
}

@Test("every supported day, walked one at a time, is the day Foundation says it is")
func everySupportedDayAgreesWithFoundation() {
    let first = CalendarDate(year: 1583, month: 1, day: 1)!
    var date = first
    var steps = 0
    var disagreements: [CalendarDate] = []

    while let next = date.adding(days: 1) {
        date = next
        steps += 1
        // Asking Foundation costs far more than the walk, so past the first 2,000 days it is
        // asked about every 13th, which reaches every day of the month and of the week.
        if steps <= 2_000 || steps.isMultiple(of: 13), !agrees(date, after: steps, from: first) {
            disagreements.append(date)
        }
    }

    #expect(steps == 3_074_245)
    #expect(date == CalendarDate(year: 9999, month: 12, day: 31))
    #expect(agrees(first, after: 0, from: first))
    #expect(agrees(date, after: steps, from: first))
    #expect(date.adding(days: -steps) == first)
    #expect(disagreements.prefix(5) == [])
}

@Test("a step out of the supported range answers no date, however large")
func aStepOutOfTheSupportedRangeAnswersNoDate() {
    let first = CalendarDate(year: 1583, month: 1, day: 1)!
    let last = CalendarDate(year: 9999, month: 12, day: 31)!

    #expect(first.adding(days: -1) == nil)
    #expect(last.adding(days: 1) == nil)
    for date in [first, last] {
        #expect(date.adding(days: Int.max) == nil)
        #expect(date.adding(days: Int.min) == nil)
        #expect(date.adding(days: 4_000_000) == nil)
        #expect(date.adding(days: -4_000_000) == nil)
    }
}

@Test("a leap day is formed only in a leap year, and no month runs past its end")
func aLeapDayIsFormedOnlyInALeapYear() {
    #expect(CalendarDate(year: 1900, month: 2, day: 29) == nil)
    #expect(CalendarDate(year: 2000, month: 2, day: 29) != nil)
    #expect(CalendarDate(year: 2026, month: 4, day: 31) == nil)
}
