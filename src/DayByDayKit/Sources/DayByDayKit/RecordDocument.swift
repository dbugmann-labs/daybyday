import Foundation

/// The versioned form a `RecordStore` writes to and reads from disk. `design.md` § *The form on
/// disk* fixes the shape below by hand, in the record's own words, rather than deriving `Codable`
/// on the engine types: the file's shape is a contract independent of how `Schedule`, `Commitment`
/// and `Tick` happen to be laid out in Swift.
///
/// `RecordDocument` converts to and from a `Set<Tick>` and a `[RecordedDay: Decimal]` rather than a
/// `History`: `History` keeps its own ticks and numbers `private`, by design, and building one back
/// up from a decoded document only needs its public `add(_:)` — reading one out is the direction
/// that has no public way through, so this type works at the one level the engine already opens up.
struct RecordDocument: Codable {
    /// The form this app writes. A document whose `version` is higher is a later form; `Envelope`
    /// below reads it before this whole shape is decoded, as `design.md` requires.
    static let currentVersion = 10

    /// The form `numbers` was introduced at: forms at or after this one carry the key, forms
    /// before it never do. Kept apart from `currentVersion` on purpose — a fourth form would move
    /// `currentVersion` to `4` without moving this, and `RecordStore.init(at:)`'s shape-against-form
    /// guard reads against this constant precisely so raising `currentVersion` alone cannot
    /// silently change which forms are expected to carry `numbers`.
    static let numbersIntroducedInVersion = 3

    /// The form `notes` was introduced at, on the same footing as `numbersIntroducedInVersion`:
    /// judged against the form each part was first written at, never against whichever form
    /// happens to be the newest (`design.md` § *The form on disk moves to 4*).
    static let notesIntroducedInVersion = 4

    /// The form `additions` was introduced at, on the same footing as the two constants above.
    static let additionsIntroducedInVersion = 5

    /// The form a record's commitment first carried an `identity` key at, on the same footing as
    /// the three constants above. A document before this form is read with every record carrying
    /// no identity at all — `commitment()`'s own fallback already mints one — because settling a
    /// folded roster's records onto the identities the fold gave their commitments is a screen's
    /// job, not this store's; `design.md` § *Migration*.
    static let identityIntroducedInVersion = 6

    /// The form a shift was first kept beside a record at: forms at or after this one may carry
    /// `shiftedFrom` on a record's commitment — only beside a record on a day a shift put a due
    /// day on — and forms before it never do. Judged against this constant, never the newest form.
    static let shiftsIntroducedInVersion = 7

    /// The form the day a shift put a due day on was first kept beside a record on a later day of
    /// an every-N-days count: forms at or after this one may carry `shiftedTo`, forms before it
    /// never do. Judged against this constant, never the newest form.
    static let shiftedToIntroducedInVersion = 8

    /// The form `declines` was introduced at, on the same footing as the constants above: forms
    /// at or after this one carry the key, forms before it never do — and a form is judged
    /// against this, never the newest.
    static let declinesIntroducedInVersion = 9

    var version: Int
    var ticks: [TickRecord]

    /// `nil` exactly when the document held no `numbers` key at all — forms 1 and 2 never write
    /// one, and telling that apart from a present-but-empty array is what lets a later guard
    /// refuse a form whose shape and declared version disagree, per `design.md` § *Each form is
    /// read as the shape that form has*. `Codable`'s synthesis decodes a missing key as `nil` for
    /// an `Optional` property and omits the key on encoding one, both without help here.
    var numbers: [NumberRecord]?

    /// `nil` exactly when the document held no `notes` key at all — forms 1 through 3 never write
    /// one, on the same footing as `numbers` above.
    var notes: [NoteRecord]?

    /// `nil` exactly when the document held no `additions` key at all — forms 1 through 4 never
    /// write one, on the same footing as `numbers` and `notes` above. One record per
    /// commitment-day, holding that day's amounts in order, per `design.md` § *A day's additions
    /// are a list, and the file holds them as one record per day*.
    var additions: [AdditionsRecord]?

    /// `nil` exactly when the document held no `declines` key at all — forms 1 through 8 never
    /// write one, on the same footing as `additions` above.
    var declines: [DeclineRecord]?

    /// Builds the document that exactly represents `ticks`, `numbers`, `notes` and `additions`, in
    /// the stable order `design.md` fixes: by commitment name, then kept-from day, then date, then
    /// schedule, then kind as the final tiebreaker — so two equal histories produce byte-identical
    /// files regardless of `Dictionary`'s per-process iteration order. A day holds at most one
    /// number per commitment, so two numbers cannot tie on all five for the *same* commitment —
    /// but two distinct commitments (different kinds, same name, schedule and kept-from day) can
    /// each hold a number on the same date and tie on the first four, which is what `kind` is for.
    /// A tick's commitment is always of the tick kind, so `kind` never actually discriminates two
    /// ticks.
    init(
        ticks: Set<Tick>, numbers: [RecordedDay: Decimal], notes: [RecordedDay: String],
        additions: [RecordedDay: [Decimal]], declines: [RecordedDay: Decline] = [:]
    ) {
        version = Self.currentVersion
        self.ticks = ticks.map(TickRecord.init).sorted(by: Self.isOrderedBefore)
        self.numbers = numbers
            .map {
                NumberRecord(
                    commitment: CommitmentRecord($0.key.commitment, recordedOn: $0.key.date),
                    date: DateRecord($0.key.date),
                    number: $0.value)
            }
            .sorted(by: Self.isOrderedBefore)
        self.notes = notes
            .map {
                NoteRecord(
                    commitment: CommitmentRecord($0.key.commitment, recordedOn: $0.key.date),
                    date: DateRecord($0.key.date),
                    text: $0.value)
            }
            .sorted(by: Self.isOrderedBefore)
        self.additions = additions
            .map {
                AdditionsRecord(
                    commitment: CommitmentRecord($0.key.commitment, recordedOn: $0.key.date),
                    date: DateRecord($0.key.date),
                    amounts: $0.value)
            }
            .sorted(by: Self.isOrderedBefore)
        self.declines = declines
            .map {
                DeclineRecord(
                    commitment: CommitmentRecord($0.key.commitment, recordedOn: $0.key.date),
                    date: DateRecord($0.key.date),
                    reason: $0.value.reason)
            }
            .sorted(by: Self.isOrderedBefore)
    }

    /// Re-forms every tick this document holds, through the engine's failable initializers, so
    /// every invariant the engine has applies to what comes off the disk. `nil` if any one tick in
    /// the document could not be formed — the whole document is refused, not the bad ticks dropped.
    func formTicks() -> Set<Tick>? {
        var result = Set<Tick>()
        for record in ticks {
            guard let tick = record.tick() else {
                return nil
            }
            result.insert(tick)
        }
        return result
    }

    /// Re-forms every number this document holds, exactly as `formTicks()` does for ticks. A
    /// document with no `numbers` key at all holds none, which is not a failure to form — `nil`
    /// here means one of the numbers present could not be formed, the whole document refused, not
    /// the bad ones dropped. Returns the formed `Number`s themselves, not a dictionary keyed by
    /// day: `RecordStore.init(at:)` needs both the dictionary (to hold and later write back) and
    /// each `Number` (to add to `history`), and building the dictionary from the `Number`s is one
    /// line at the call site — forming it here and having the caller re-form each `Number` back
    /// out of it, as this used to, ran `Number.init?` twice over the same three inputs.
    func formNumbers() -> [Number]? {
        var result: [Number] = []
        for record in numbers ?? [] {
            guard let number = record.formed() else {
                return nil
            }
            result.append(number)
        }
        return result
    }

    /// Re-forms every note this document holds, exactly as `formNumbers()` does for numbers. `nil`
    /// here means one of the notes present could not be formed — the whole document refused, not
    /// the bad ones dropped.
    func formNotes() -> [Note]? {
        var result: [Note] = []
        for record in notes ?? [] {
            guard let note = record.formed() else {
                return nil
            }
            result.append(note)
        }
        return result
    }

    /// Re-forms every addition this document holds, one commitment-day at a time and then one
    /// amount at a time within it, exactly as `formNumbers()` does for numbers. `nil` here means
    /// either a day's commitment or date could not be formed, one amount in a day could not be
    /// formed as an `Addition` on its own, or a day's `amounts` was empty — content this app never
    /// writes, per `design.md` § *A day's additions are a list, and the file holds them as one
    /// record per day*. The whole document is refused, not the bad ones dropped.
    func formAdditions() -> [Addition]? {
        var result: [Addition] = []
        for record in additions ?? [] {
            guard let formed = record.formed() else {
                return nil
            }
            result.append(contentsOf: formed)
        }
        return result
    }

    /// Re-forms every decline this document holds, through `Decline.init?` so every rule a
    /// decline is formed by is applied again to what comes off the place. `nil` here means one
    /// of the declines present could not be formed — the whole document refused, not the bad
    /// ones dropped.
    func formDeclines() -> [Decline]? {
        var result: [Decline] = []
        for record in declines ?? [] {
            guard let decline = record.formed() else {
                return nil
            }
            result.append(decline)
        }
        return result
    }

    private static func isOrderedBefore<Record: DatedCommitmentRecord>(
        _ lhs: Record, _ rhs: Record
    ) -> Bool {
        if lhs.commitment.name != rhs.commitment.name {
            return lhs.commitment.name < rhs.commitment.name
        }
        if lhs.commitment.keptFrom != rhs.commitment.keptFrom {
            return lhs.commitment.keptFrom < rhs.commitment.keptFrom
        }
        if lhs.date != rhs.date {
            return lhs.date < rhs.date
        }
        if lhs.commitment.schedule != rhs.commitment.schedule {
            return lhs.commitment.schedule < rhs.commitment.schedule
        }
        return kindSortKey(lhs.commitment.kind) < kindSortKey(rhs.commitment.kind)
    }

    /// The final tiebreaker: two numbers for two distinct commitments alike in name, kept-from
    /// day, date and schedule but of different kinds tie on every field above this one, so `kind`
    /// closes the order — case first then payload, mirroring `ScheduleRecord`'s own `sortKey`
    /// rather than asking `KindRecord` to compare itself (see its doc comment in
    /// `CommitmentCoding.swift`). `nil` — the form written before a commitment carried a kind —
    /// sorts before every case; no number can be held in that form, so it never actually ties
    /// against one.
    private static func kindSortKey(_ kind: KindRecord?) -> String {
        guard let kind else {
            return ""
        }
        switch kind {
        case .tick:
            return "0"
        case .number(let range):
            guard let range else {
                return "1:"
            }
            return "1:\(range.lowest):\(range.highest)"
        case .note:
            return "2"
        case .total(let target):
            return "3:\(target)"
        }
    }
}

/// What `TickRecord` and `NumberRecord` share: enough to sort either by the one stable key
/// `design.md` § *The form on disk* fixes, so the two record kinds are ordered identically without
/// two copies of the same comparison.
private protocol DatedCommitmentRecord {
    var commitment: CommitmentRecord { get }
    var date: DateRecord { get }
}

/// Reads only `version`, so a later form is told apart from the body before the body is ever
/// decoded — a document whose body this app cannot parse and a document from a newer app must not
/// report the same error.
struct RecordDocumentEnvelope: Decodable {
    var version: Int
}

struct TickRecord: Codable, DatedCommitmentRecord {
    var commitment: CommitmentRecord
    var date: DateRecord

    init(_ tick: Tick) {
        commitment = CommitmentRecord(tick.commitment, recordedOn: tick.date)
        date = DateRecord(tick.date)
    }

    func tick() -> Tick? {
        guard let date = date.calendarDate(),
            let commitment = commitment.commitment(recordedOn: date)
        else {
            return nil
        }
        return Tick(commitment, on: date)
    }
}

struct NumberRecord: Codable, DatedCommitmentRecord {
    var commitment: CommitmentRecord
    var date: DateRecord
    var number: Decimal

    func formed() -> Number? {
        guard let date = date.calendarDate(),
            let commitment = commitment.commitment(recordedOn: date)
        else {
            return nil
        }
        return Number(number, readBackFor: commitment, on: date)
    }
}

struct NoteRecord: Codable, DatedCommitmentRecord {
    var commitment: CommitmentRecord
    var date: DateRecord
    var text: String

    func formed() -> Note? {
        guard let date = date.calendarDate(),
            let commitment = commitment.commitment(recordedOn: date)
        else {
            return nil
        }
        return Note(text, for: commitment, on: date)
    }
}

/// One commitment-day's additions, held as one record per day rather than one per addition —
/// `design.md` § *A day's additions are a list, and the file holds them as one record per day*.
struct AdditionsRecord: Codable, DatedCommitmentRecord {
    var commitment: CommitmentRecord
    var date: DateRecord
    var amounts: [Decimal]

    /// Re-forms this day's additions, each through `Addition.init?` on its own. `nil` when the
    /// commitment or date could not be formed, when any one amount could not be formed as an
    /// `Addition`, or when `amounts` is empty — a day with no additions holds no record, so an
    /// empty array is content this app never writes.
    func formed() -> [Addition]? {
        guard let date = date.calendarDate(),
            let commitment = commitment.commitment(recordedOn: date)
        else {
            return nil
        }
        guard !amounts.isEmpty else {
            return nil
        }

        var result: [Addition] = []
        for amount in amounts {
            guard let addition = Addition(amount, for: commitment, on: date) else {
                return nil
            }
            result.append(addition)
        }
        return result
    }
}

/// A decline: a commitment record, a date, and a reason — written as `null` where there is none.
/// Read back, a `null` and a key left out alike mean no reason.
struct DeclineRecord: Codable, DatedCommitmentRecord {
    var commitment: CommitmentRecord
    var date: DateRecord
    var reason: String?

    init(commitment: CommitmentRecord, date: DateRecord, reason: String?) {
        self.commitment = commitment
        self.date = date
        self.reason = reason
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        commitment = try container.decode(CommitmentRecord.self, forKey: .commitment)
        date = try container.decode(DateRecord.self, forKey: .date)
        reason = try container.decodeIfPresent(String.self, forKey: .reason)
    }

    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(commitment, forKey: .commitment)
        try container.encode(date, forKey: .date)
        try container.encode(reason, forKey: .reason)
    }

    private enum CodingKeys: String, CodingKey {
        case commitment, date, reason
    }

    func formed() -> Decline? {
        guard let date = date.calendarDate(),
            let commitment = commitment.commitment(recordedOn: date)
        else {
            return nil
        }
        return Decline(for: commitment, on: date, reason: reason)
    }
}
