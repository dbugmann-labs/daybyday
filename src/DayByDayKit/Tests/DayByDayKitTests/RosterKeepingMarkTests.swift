import Foundation
import Testing

@testable import DayByDayKit

private let dueDay = keepingDate(2026, 9, 8)
private let today = keepingDate(2026, 9, 10)

/// A roster holding "Contact lenses", its due day on Tuesday 8 September 2026 moved to Thursday 10
/// September by a keeping.
private func keptRoster(of commitment: Commitment = keepingLenses()) -> Roster {
    var roster = Roster()
    _ = roster.add(commitment)
    _ = roster.keepWaitingDay(of: commitment, on: today, recordedIn: History())
    return roster
}

@Test("a keeping's shift a person shifts again is a person's from then on")
func aKeepingsShiftAPersonShiftsAgainIsAPersonsFromThenOn() {
    var roster = keptRoster()
    #expect(roster.commitments[0].keepings == [dueDay])

    let moved = roster.shift(roster.commitments[0], from: today, to: keepingDate(2026, 9, 11))

    #expect(moved)
    #expect(roster.commitments[0].shifts == [dueDay: keepingDate(2026, 9, 11)])
    #expect(roster.commitments[0].keepings.isEmpty)
}

@Test("a keeping's shift is still one once its commitment is stopped and taken up again")
func aKeepingsShiftIsStillOneOnceItsCommitmentIsStoppedAndTakenUpAgain() {
    var roster = keptRoster()
    let held = roster.commitments[0]

    let stopped = roster.retire(held, keptUntil: today)
    let takenUp = roster.keepAgain(held, from: keepingDate(2026, 9, 20))

    #expect(stopped && takenUp)
    #expect(roster.eras(of: held).count == 2)
    #expect(roster.eras(of: held).map(\.keepings) == [[dueDay], [dueDay]])
}

@Test("a keeping's shift is still one once its commitment's range, target or rhythm is changed")
func aKeepingsShiftIsStillOneOnceItsCommitmentsRangeTargetOrRhythmIsChanged() {
    let kinds: [(Commitment.Kind, Commitment.Kind)] = [
        (
            .number(range: Commitment.Range(lowest: 1, highest: 10)!),
            .number(range: Commitment.Range(lowest: 1, highest: 5)!)
        ),
        (.total(target: Commitment.Target(140)!), .total(target: Commitment.Target(120)!)),
    ]
    for (before, after) in kinds {
        // Formed before the keeping, as a screen may hand one that carries no shift.
        let unshifted = keepingEveryNDays(
            "Water", 14, from: keepingDate(2026, 8, 25), kind: before)
        var roster = keptRoster(of: unshifted)
        let era = Commitment(
            era: unshifted, schedule: unshifted.schedule, keptFrom: keepingDate(2026, 9, 11),
            kind: after)!

        let put = roster.put(era: era, on: unshifted, keptUntil: today, under: nil)

        #expect(put)
        #expect(roster.eras(of: unshifted).count == 2)
        #expect(roster.eras(of: unshifted).map(\.keepings) == [[dueDay], [dueDay]])
    }

    let unshifted = keepingLenses()
    var roster = keptRoster(of: unshifted)
    let changed = Commitment(
        era: unshifted, schedule: .everyNDays(DayInterval(days: 7)!, from: today),
        keptFrom: unshifted.keptFrom, kind: unshifted.kind)!

    let applied = roster.change(unshifted, to: changed, under: nil)

    #expect(applied)
    #expect(roster.commitments[0].shifts == [dueDay: today])
    #expect(roster.commitments[0].keepings == [dueDay])
}
