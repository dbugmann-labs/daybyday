import Foundation
import Testing

@testable import DayByDayKit

/// Which groups of its today a day screen folds, and when. Every place is a fresh temporary one.
private let everyDay: Schedule = .weekdays([
    .monday, .tuesday, .wednesday, .thursday, .friday, .saturday, .sunday,
])

private let thursday = keepingDate(2026, 10, 8)

private func commitment(
    _ name: String, on schedule: Schedule = everyDay,
    from keptFrom: CalendarDate = keepingDate(2026, 1, 1), kind: Commitment.Kind = .tick
) -> Commitment {
    Commitment(name: name, schedule: schedule, keptFrom: keptFrom, kind: kind)!
}

private func timesAWeek(_ times: Int) -> Schedule {
    .weeklyQuota(WeeklyQuota(timesPerWeek: times)!)
}

/// Keeps `commitment` under `category` at the roster place of `places`.
private func put(_ commitment: Commitment, under category: String?, at places: KeepingPlaces) throws {
    try RosterStore(at: places.roster).add(commitment, under: category)
}

/// The group of `view` under `category`.
private func group(_ category: String?, of view: DayView) throws -> DayView.Group {
    try #require(view.groups.first { $0.category == category })
}

/// What `screen` answers for each group of the day it shows, by category.
@MainActor
private func foldings(of screen: DayScreen) -> [String?: DayScreen.Folding] {
    Dictionary(
        uniqueKeysWithValues: screen.dayView.groups.map { ($0.category, screen.folding(of: $0)) })
}

/// The words of the row of `screen`'s day view named `name`.
@MainActor
private func words(_ name: String, of screen: DayScreen) throws -> String {
    try #require(screen.dayView.rows.first { $0.name == name }).rhythmInWords
}

@MainActor
@Test("a group is finished where every row is kept, declined, moved to another day or of a weekly quota already reached")
func aGroupIsFinishedWhereEveryRowIsKeptDeclinedMovedToAnotherDayOrOfAWeeklyQuotaAlreadyReached()
    throws
{
    let places = KeepingPlaces()
    let gym = commitment("Gym")
    let run = commitment("Run", on: .weekdays([.monday, .thursday]))
    let stretch = commitment("Stretch")
    let weight = commitment(
        "Weight", kind: .number(range: Commitment.Range(lowest: 40, highest: 150)!))
    let pulse = commitment("Pulse", kind: .number(range: nil))
    let protein = commitment("Protein", kind: .total(target: Commitment.Target(120)!))
    let water = commitment("Water", kind: .total(target: Commitment.Target(8)!))
    let journal = commitment("Journal", kind: .note)
    let yuno = commitment("Yuno", on: timesAWeek(3))
    let swim = commitment("Swim", on: timesAWeek(5))
    try put(gym, under: "Sport", at: places)
    try put(run, under: "Sport", at: places)
    try put(stretch, under: "Rest", at: places)
    for body in [weight, pulse, protein, water] {
        try put(body, under: "Body", at: places)
    }
    try put(journal, under: "Evening", at: places)
    try put(yuno, under: "Habits", at: places)
    try put(swim, under: "Pool", at: places)
    try RosterStore(at: places.roster).shift(run, from: thursday, to: keepingDate(2026, 10, 9))
    let record = try RecordStore(at: places.record)
    try record.add(Tick(gym, on: thursday)!)
    try record.add(Decline(for: stretch, on: thursday, reason: "Sore")!)
    try record.add(Number(70.5, for: weight, on: thursday)!)
    try record.add(Number(60, for: pulse, on: thursday)!)
    try record.add(Addition(120, for: protein, on: thursday)!)
    try record.add(Addition(9, for: water, on: thursday)!)
    try record.add(Note("Calm", for: journal, on: thursday)!)
    for day in [5, 6, 7] {
        try record.add(Tick(yuno, on: keepingDate(2026, 10, day))!)
    }
    try record.add(Tick(swim, on: thursday)!)

    let day = keepingScreen(asOf: thursday, at: places)

    #expect(
        foldings(of: day) == [
            "Sport": .folded, "Rest": .folded, "Body": .folded, "Evening": .folded,
            "Habits": .folded, "Pool": .folded,
        ])
    #expect(try words("Yuno", of: day) == "3/3x a week")
    #expect(try words("Swim", of: day) == "1/5x a week")

    let saturdayPlaces = KeepingPlaces()
    let saturday = keepingDate(2026, 10, 10)
    try put(commitment("Dance", on: timesAWeek(1), from: saturday), under: "Fun", at: saturdayPlaces)
    let onSaturday = keepingScreen(asOf: saturday, at: saturdayPlaces)

    #expect(foldings(of: onSaturday) == ["Fun": .folded])
    #expect(try words("Dance", of: onSaturday) == "0/0x a week")
}
