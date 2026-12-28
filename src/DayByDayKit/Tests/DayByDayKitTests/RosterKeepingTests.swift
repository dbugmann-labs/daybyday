import Foundation
import Testing

@testable import DayByDayKit

private func date(_ year: Int, _ month: Int, _ day: Int) -> CalendarDate {
    CalendarDate(year: year, month: month, day: day)!
}

private let augustSixth = date(2026, 8, 6)
private let augustTwentyFifth = date(2026, 8, 25)

private func lenses() -> Commitment {
    Commitment(
        name: "Contact lenses",
        schedule: .everyNDays(DayInterval(days: 14)!, from: augustTwentyFifth),
        keptFrom: augustTwentyFifth)!
}

private func nails() -> Commitment {
    Commitment(
        name: "Nails", schedule: .everyNDays(DayInterval(days: 4)!, from: augustSixth),
        keptFrom: augustSixth)!
}

@Test("a roster makes a keeping's shift only from the day waiting on the date it is handed")
func aRosterMakesAKeepingsShiftOnlyFromTheDayWaitingOnTheDateItIsHanded() {
    var roster = Roster()
    let contactLenses = lenses()
    let gym = Commitment(
        name: "Gym", schedule: .weekdays([.monday, .wednesday, .saturday]),
        keptFrom: date(2026, 1, 1))!
    _ = roster.add(contactLenses)
    _ = roster.add(gym)
    let nothing = History()
    let thursday = date(2026, 9, 10)

    let onADueDay = roster.keepWaitingDay(
        of: contactLenses, on: date(2026, 9, 22), recordedIn: nothing)
    let ofGym = roster.keepWaitingDay(of: gym, on: thursday, recordedIn: nothing)
    let ofOneItDoesNotHold = roster.keepWaitingDay(of: nails(), on: thursday, recordedIn: nothing)

    #expect([onADueDay, ofGym, ofOneItDoesNotHold] == [false, false, false])
    #expect(roster.commitments.allSatisfy { $0.shifts.isEmpty })

    var ticked = History()
    ticked.add(Tick(contactLenses, on: date(2026, 9, 8))!)
    let overARecord = roster.keepWaitingDay(of: contactLenses, on: thursday, recordedIn: ticked)
    #expect(!overARecord)

    let moved = roster.keepWaitingDay(of: contactLenses, on: thursday, recordedIn: nothing)

    #expect(moved)
    let keeps = roster.commitments[0]
    #expect(keeps.isDue(on: thursday))
    #expect(keeps.isDue(on: date(2026, 9, 24)))
    #expect(!keeps.isDue(on: date(2026, 9, 8)))
    #expect(!keeps.isDue(on: date(2026, 9, 22)))
}

@Test("a commitment stopped before the date asked about has no day waiting on it")
func aCommitmentStoppedBeforeTheDateAskedAboutHasNoDayWaitingOnIt() {
    var roster = Roster()
    let contactLenses = lenses()
    _ = roster.add(contactLenses)
    _ = roster.retire(contactLenses, keptUntil: date(2026, 9, 9))

    let waiting = roster.waitingDay(
        of: contactLenses, on: date(2026, 9, 10), recordedIn: History())

    #expect(waiting == nil)
}

@Test("a commitment is not due on a day one shift put a due day on and another took it from, and its count runs on from the last")
func aCommitmentIsNotDueOnADayOneShiftPutADueDayOnAndAnotherTookItFromAndItsCountRunsOnFromTheLast() {
    var roster = Roster()
    let commitment = nails()
    _ = roster.add(commitment)
    _ = roster.shift(commitment, from: date(2026, 8, 30), to: date(2026, 8, 31))
    let moved = roster.keepWaitingDay(of: commitment, on: date(2026, 9, 3), recordedIn: History())
    #expect(moved)

    let keeps = roster.commitments[0]
    let asked: [CalendarDate] =
        (26...31).map { date(2026, 8, $0) } + (1...11).map { date(2026, 9, $0) }
    let due = asked.filter { keeps.isDue(on: $0) }

    #expect(asked.count == 17)
    #expect(due == [date(2026, 8, 26), date(2026, 9, 3), date(2026, 9, 7), date(2026, 9, 11)])
}
