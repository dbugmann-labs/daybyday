import Foundation

/// A number recorded for a number commitment on a calendar date it is due on. See
/// `openspec/specs/record/spec.md` § *A number is of a number commitment on a calendar date it is
/// due on* for the behaviour contract and this change's `design.md` for why the seam is shaped
/// this way.
public struct Number: Hashable, Sendable {
    let commitment: Commitment
    let date: CalendarDate
    let number: Decimal

    public init?(_ number: Decimal, for commitment: Commitment, on date: CalendarDate) {
        self.init(number, readBackFor: commitment, on: date)

        if case .number(let range?) = commitment.kind {
            guard range.lowest <= number, number <= range.highest else {
                return nil
            }
        }
    }

    /// A number as it comes off a record place: formed as one is entered but for the range, which
    /// a later change of the commitment can move and so is judged where a record is made and never
    /// where it is read. For reading alone.
    init?(_ number: Decimal, readBackFor commitment: Commitment, on date: CalendarDate) {
        guard commitment.isDue(on: date) else {
            return nil
        }

        guard case .number = commitment.kind else {
            return nil
        }

        guard !number.isNaN else {
            return nil
        }

        self.commitment = commitment
        self.date = date
        self.number = number
    }
}

/// A commitment on a day. Internal: it is how a history and a store each hold at most one number
/// per commitment per day, without either of them enforcing it.
struct RecordedDay: Hashable, Sendable {
    let commitment: Commitment
    let date: CalendarDate
}
