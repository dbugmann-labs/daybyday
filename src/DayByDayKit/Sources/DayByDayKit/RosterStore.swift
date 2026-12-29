import Foundation

/// A roster kept at a place, across the app being closed and opened again. See
/// `openspec/specs/commitment/spec.md` for the behaviour contract and this change's `design.md`
/// § *The seam* for why the surface is shaped this way.
///
/// More than one may be open at one place. A store writes over what stands there only where it has
/// read it: every change starts from what the place holds, read again where something else has
/// written since, and what cannot be read is never written over. ADR-1071.
public final class RosterStore {
    private let place: URL

    /// The bytes this store last read at `place` or wrote there, `nil` where nothing stood there.
    private var bytes: Data?

    /// Opens the roster store kept at `place`, reading what is there. A place where nothing has
    /// been kept opens holding nothing; a place holding something that cannot be read throws. A
    /// document before `RosterDocument.identityIntroducedInVersion` is folded once, as
    /// `design.md` § *Migration* describes; a later one is read as it stands.
    public init(at place: URL) throws {
        self.place = place

        guard FileManager.default.fileExists(atPath: place.path) else {
            self.roster = Roster()
            self.fold = [:]
            self.erased = []
            return
        }

        let data = try Data(contentsOf: place)

        (self.roster, self.fold, self.erased) = try Self.read(data, at: place)
        self.bytes = data
    }

    /// The roster `data`, standing at `place`, is written as, with what reading it folded and
    /// erased.
    private static func read(_ data: Data, at place: URL) throws -> (
        roster: Roster, fold: [CommitmentRecord: Commitment.Identity?],
        erased: Set<Commitment.Identity>
    ) {
        guard let envelope = try? JSONDecoder().decode(RosterDocumentEnvelope.self, from: data)
        else {
            throw RosterStoreError.notAStore(at: place)
        }
        guard (1...RosterDocument.currentVersion).contains(envelope.version) else {
            if envelope.version > RosterDocument.currentVersion {
                throw RosterStoreError.laterForm(at: place, version: envelope.version)
            }
            throw RosterStoreError.notAStore(at: place)
        }
        guard let document = try? JSONDecoder().decode(RosterDocument.self, from: data),
            Self.shapeAgrees(with: document)
        else {
            throw RosterStoreError.notAStore(at: place)
        }

        if document.version < RosterDocument.identityIntroducedInVersion {
            guard let fold = document.folded(readFrom: data) else {
                throw RosterStoreError.notAStore(at: place)
            }
            return (fold.roster, fold.identities, [])
        }
        guard let formed = document.formRoster() else {
            throw RosterStoreError.notAStore(at: place)
        }
        return (formed.roster, [:], formed.erased)
    }

    /// Takes on what stands at `place` where something else has written there since this store
    /// last read or wrote it, and answers the roster it then holds. Nothing there is no news: the
    /// store goes on holding what it holds. Throws `.cannotWrite`, holding what it held, where
    /// what is there cannot be read as a roster, since it is never to be written over. ADR-1071.
    @discardableResult
    func caughtUp() throws -> Roster {
        do {
            guard let data = try standing(), data != bytes else {
                return roster
            }
            (roster, fold, erased) = try Self.read(data, at: place)
            bytes = data
            return roster
        } catch {
            throw RosterStoreError.cannotWrite(at: place)
        }
    }

    /// What stands at `place` now, `nil` where nothing does.
    private func standing() throws -> Data? {
        guard FileManager.default.fileExists(atPath: place.path) else {
            return nil
        }
        return try Data(contentsOf: place)
    }

    /// Forms the roster `document` holds — folded once where it predates
    /// `identityIntroducedInVersion`, read as it stands otherwise, per `design.md` § *Migration* —
    /// or `nil` where its shape disagrees with its own declared form or it could not be formed.
    /// Shared with `CopyDocument.read`'s own per-store reading, which has no use for a fold's
    /// identities but does need which identities were erased, so it can drop those from the
    /// record it forms alongside this roster — `design.md` § *Migration*: "Copies read through
    /// `formed(from:)` get the same erasure." A document before `identityIntroducedInVersion`
    /// erases nothing here: `folded()`'s own removed-entry handling predates and is unrelated to
    /// deletion, exactly as `init(at:)` answers `erased` empty on that same path.
    static func formed(from document: RosterDocument) -> (roster: Roster, erased: Set<Commitment.Identity>)? {
        guard Self.shapeAgrees(with: document) else {
            return nil
        }
        if document.version < RosterDocument.identityIntroducedInVersion {
            guard let fold = document.folded() else {
                return nil
            }
            return (fold.roster, [])
        }
        guard let formed = document.formRoster() else {
            return nil
        }
        return (formed.roster, formed.erased)
    }

    /// Whether every entry's shape agrees with what `document.version` declares it should carry,
    /// per `design.md` § *The form on disk*: `removed` present on every entry between the form
    /// that introduced it and the form that retired it, and absent at every other form — checked
    /// against `removalIntroducedInVersion` and `removalRetiredInVersion`, not `currentVersion`,
    /// so a later form raising `currentVersion` alone cannot silently move which forms this check
    /// accepts. `category` and `identity` are each checked the same way, against their own
    /// introduced-at constant. The document's own top-level `emptied` is checked the same way
    /// too, against `emptiedIntroducedInVersion` — present exactly at the forms that carry it —
    /// and, where present, MUST NOT say the roster was emptied while an entry is still in it: a
    /// roster that says it was emptied and yet holds a commitment could not have been written by
    /// this app, `design.md` § *A roster store that cannot be read is refused rather than
    /// emptied*. The one place `init(at:)` reads a decoded document into this store's own shape,
    /// shared with `CopyDocument.read`'s own per-store reading — `openspec/changes/
    /// restore-from-a-copy/design.md` § *Reading a copy: the envelope decides, and a later
    /// version outranks damage*.
    private static func shapeAgrees(with document: RosterDocument) -> Bool {
        guard document.version >= 1 else {
            return false
        }
        let entriesAgree = document.commitments.allSatisfy {
            ($0.removed != nil)
                == (document.version >= RosterDocument.removalIntroducedInVersion
                    && document.version < RosterDocument.removalRetiredInVersion)
                && $0.categoryKeyPresent
                    == (document.version >= RosterDocument.categoryIntroducedInVersion)
                && $0.commitment.identityKeyPresent
                    == (document.version >= RosterDocument.identityIntroducedInVersion)
                && $0.usualAmountsKeyPresent
                    == (document.version >= RosterDocument.usualAmountsIntroducedInVersion)
                && $0.shiftsKeyPresent
                    == (document.version >= RosterDocument.shiftsIntroducedInVersion)
                // A shift says whether a keeping made it at the forms that carry that and at no
                // other.
                && ($0.shifts ?? []).allSatisfy {
                    ($0.keeping != nil)
                        == (document.version >= RosterDocument.keepingsIntroducedInVersion)
                }
        }
        let emptiedKeyAgrees =
            (document.emptied != nil)
            == (document.version >= RosterDocument.emptiedIntroducedInVersion)
        let emptiedConsistent = document.emptied != true || document.commitments.isEmpty
        let daysAwayKeyAgrees =
            (document.daysAway != nil)
            == (document.version >= RosterDocument.daysAwayIntroducedInVersion)
        return entriesAgree && emptiedKeyAgrees && emptiedConsistent && daysAwayKeyAgrees
    }

    /// Exactly what is kept at `place`.
    public private(set) var roster: Roster

    /// The mapping the fold made while opening this store — each stored commitment record's
    /// identity, or `nil` where the fold dropped it — or empty where nothing at `place` needed
    /// folding. `design.md` § *The seam* and § *Migration*.
    public private(set) var fold: [CommitmentRecord: Commitment.Identity?]

    /// The identity of every commitment this read erased: one a stored roster held removed, in a
    /// form written before a commitment could be deleted, read as deleted rather than formed.
    /// Empty where nothing at `place` needed erasing. A day screen and a commitments screen hand
    /// this to `RecordStore.erase(_:)` right after settling the fold and before carrying any
    /// orphaned record back. `design.md` § *The seam* and § *Migration*.
    public private(set) var erased: Set<Commitment.Identity>

    /// Kept at `place` before this returns. Answers what `Roster.add` answers — `false`, without
    /// throwing and without writing, when the roster is already keeping `commitment`.
    @discardableResult
    public func add(_ commitment: Commitment) throws -> Bool {
        var nextRoster = try caughtUp()
        guard nextRoster.add(commitment) else {
            return false
        }
        try write(nextRoster)

        roster = nextRoster
        return true
    }

    /// Kept at `place` before this returns. Answers what `Roster.add(_:under:)` answers —
    /// `false`, without throwing and without writing, when the roster is already keeping
    /// `commitment`.
    @discardableResult
    public func add(_ commitment: Commitment, under category: String?) throws -> Bool {
        var nextRoster = try caughtUp()
        guard nextRoster.add(commitment, under: category) else {
            return false
        }
        try write(nextRoster)

        roster = nextRoster
        return true
    }

    /// Writes `nextRoster` as the whole document, in the byte-stable form `design.md` § *The
    /// form on disk* fixes: `.sortedKeys` so a keyed container's keys do not follow Foundation's
    /// per-process hash order, on top of the roster's own order, which is never sorted. The one
    /// write, and it refuses where the place holds anything this store has not read: ADR-1071.
    private func write(_ nextRoster: Roster) throws {
        let document = RosterDocument(nextRoster)
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.sortedKeys]
        let data = try encoder.encode(document)

        do {
            try FileManager.default.createDirectory(
                at: place.deletingLastPathComponent(), withIntermediateDirectories: true)
            if let standing = try standing(), standing != bytes {
                throw RosterStoreError.cannotWrite(at: place)
            }
            try data.write(to: place, options: .atomic)
            bytes = data
        } catch {
            throw RosterStoreError.cannotWrite(at: place)
        }
    }

    /// Kept at `place` before this returns. Answers what `Roster.retire` answers — `false`,
    /// without throwing and without writing, when the roster does not hold `commitment` or has
    /// already stopped keeping it.
    @discardableResult
    public func retire(_ commitment: Commitment, keptUntil date: CalendarDate) throws -> Bool {
        var nextRoster = try caughtUp()
        guard nextRoster.retire(commitment, keptUntil: date) else {
            return false
        }
        try write(nextRoster)

        roster = nextRoster
        return true
    }

    /// Kept at `place` before this returns. Answers what `Roster.keepAgain(_:from:)` answers —
    /// `false`, without throwing and without writing, when the roster does not hold `commitment`
    /// at all, is currently keeping it, or has deleted it, or when its name is already held by
    /// another commitment this roster keeps or has stopped keeping. `design.md` § *The seam*.
    @discardableResult
    public func keepAgain(_ commitment: Commitment, from date: CalendarDate) throws -> Bool {
        var nextRoster = try caughtUp()
        guard nextRoster.keepAgain(commitment, from: date) else {
            return false
        }
        try write(nextRoster)

        roster = nextRoster
        return true
    }

    /// Kept at `place` before this returns. Answers what `Roster.delete` answers — `false`,
    /// without throwing and without writing, when the roster does not hold `commitment` — one it
    /// does not hold at all, one already deleted included.
    @discardableResult
    public func delete(_ commitment: Commitment) throws -> Bool {
        var nextRoster = try caughtUp()
        guard nextRoster.delete(commitment) else {
            return false
        }
        try write(nextRoster)

        roster = nextRoster
        return true
    }

    /// Kept at `place` before this returns, unless the move left the roster exactly as it was.
    /// Answers what `Roster.move` answers — `true` even for a move that changed nothing, and
    /// `false`, without throwing and without writing, when the roster is not keeping
    /// `commitment` or `offset` is outside the commitments it is keeping. A store keeps what a
    /// change made, and a no-op made nothing, so this is the one call that can answer `true`
    /// without writing.
    @discardableResult
    public func move(_ commitment: Commitment, toOffset offset: Int, under category: String?)
        throws -> Bool
    {
        var nextRoster = try caughtUp()
        guard nextRoster.move(commitment, toOffset: offset, under: category) else {
            return false
        }
        if nextRoster != roster {
            try write(nextRoster)
        }

        roster = nextRoster
        return true
    }

    /// Kept at `place` before this returns, unless the move left the roster exactly as it was.
    /// Answers what `Roster.move(group:toOffset:)` answers — `true` even for a move that
    /// changed nothing, and `false`, without throwing and without writing, when `category` —
    /// normalized — names no group this roster is keeping under a category, or `offset` is
    /// outside the groups it is keeping under one.
    @discardableResult
    public func move(group category: String?, toOffset offset: Int) throws -> Bool {
        var nextRoster = try caughtUp()
        guard nextRoster.move(group: category, toOffset: offset) else {
            return false
        }
        if nextRoster != roster {
            try write(nextRoster)
        }

        roster = nextRoster
        return true
    }

    /// Kept at `place` before this returns, unless putting `commitment` under `category` left
    /// the roster exactly as it was. Answers what `Roster.put` answers — `true` even where
    /// nothing changed, and `false`, without throwing and without writing, when the roster is
    /// not currently keeping `commitment`.
    @discardableResult
    public func put(_ commitment: Commitment, under category: String?) throws -> Bool {
        var nextRoster = try caughtUp()
        guard nextRoster.put(commitment, under: category) else {
            return false
        }
        if nextRoster != roster {
            try write(nextRoster)
        }

        roster = nextRoster
        return true
    }

    /// Kept at `place` before this returns, unless renaming `commitment` left the roster exactly
    /// as it was. Answers what `Roster.rename` answers — `false`, without throwing and without
    /// writing, when the roster does not hold `commitment` or `name` is already held by another.
    /// Whether anything changed is judged by the name itself, not `nextRoster != roster`: equality
    /// is the identity now, so two rosters differing in name alone compare equal, and `Roster.rename`
    /// rebuilds every matching entry whether or not `name` is the one it already carries.
    @discardableResult
    public func rename(_ commitment: Commitment, to name: String) throws -> Bool {
        var nextRoster = try caughtUp()
        guard nextRoster.rename(commitment, to: name) else {
            return false
        }
        let alreadyNamed = roster.entries.contains {
            $0.commitment.identity == commitment.identity && $0.commitment.name == name
        }
        if !alreadyNamed {
            try write(nextRoster)
        }

        roster = nextRoster
        return true
    }

    /// Kept at `place` before this returns. Answers what `Roster.put(era:on:keptUntil:under:)`
    /// answers — `false`, without throwing and without writing, when the roster is not currently
    /// keeping `commitment`, or when `era` does not carry its identity, its name or the sort of
    /// its kind.
    @discardableResult
    public func put(
        era: Commitment, on commitment: Commitment, keptUntil date: CalendarDate,
        under category: String?
    ) throws -> Bool {
        var nextRoster = try caughtUp()
        guard nextRoster.put(era: era, on: commitment, keptUntil: date, under: category) else {
            return false
        }
        try write(nextRoster)

        roster = nextRoster
        return true
    }

    /// Kept at `place` before this returns, unless changing `commitment` for itself left the
    /// roster exactly as it was. Answers what `Roster.change` answers — `true` even where
    /// nothing changed, and `false`, without throwing and without writing, when the roster does
    /// not hold `commitment`, or when `changed` is a commitment it already holds. Whether
    /// anything changed is judged by `rostersMatchInEveryField`, not `nextRoster != roster`:
    /// `Roster`'s equality is the identity alone, the same reason `rename`'s own doc comment
    /// gives, and cannot be trusted to notice an era whose schedule, kept-from day or kind
    /// changed while its identity did not.
    @discardableResult
    public func change(_ commitment: Commitment, to changed: Commitment, under category: String?)
        throws -> Bool
    {
        var nextRoster = try caughtUp()
        guard nextRoster.change(commitment, to: changed, under: category) else {
            return false
        }
        if !rostersMatchInEveryField(nextRoster, roster) {
            try write(nextRoster)
        }

        roster = nextRoster
        return true
    }

    /// Kept at `place` before this returns. Answers what `Roster.shift` answers — `false`,
    /// without throwing and without writing, when the roster refuses the shift.
    @discardableResult
    public func shift(_ commitment: Commitment, from day: CalendarDate, to other: CalendarDate)
        throws -> Bool
    {
        var nextRoster = try caughtUp()
        guard nextRoster.shift(commitment, from: day, to: other) else {
            return false
        }
        try write(nextRoster)

        roster = nextRoster
        return true
    }

    /// Kept at `place` before this returns. Answers what `Roster.keepWaitingDay` answers —
    /// `false`, without throwing and without writing, when no day of `commitment` waits on
    /// `today`.
    func keepWaitingDay(
        of commitment: Commitment, on today: CalendarDate, recordedIn history: History
    ) throws -> Bool {
        var nextRoster = try caughtUp()
        guard nextRoster.keepWaitingDay(of: commitment, on: today, recordedIn: history) else {
            return false
        }
        try write(nextRoster)

        roster = nextRoster
        return true
    }

    /// Takes back the shift a keeping made, as `Roster.takeBackKeeping` does, kept at this place
    /// before this returns. `false` is the roster's own refusal, with nothing written.
    func takeBackKeeping(
        of commitment: Commitment, on day: CalendarDate, recordedIn history: History
    ) throws -> Bool {
        var nextRoster = try caughtUp()
        guard nextRoster.takeBackKeeping(of: commitment, on: day, recordedIn: history) else {
            return false
        }
        try write(nextRoster)

        roster = nextRoster
        return true
    }

    /// Kept at `place` in one write, replacing the whole roster with `nextRoster`. For a caller
    /// that must apply more than one `Roster` mutation as a single act — a rename, a day-move and
    /// a new era put on, say — building the combined value first and handing it here keeps them
    /// from ever being kept as separate writes, where a place that goes unwritable partway
    /// through could leave one half kept and the rest refused. Always writes: unlike `rename`'s
    /// own "whether anything changed is judged by the name itself, not `nextRoster != roster`"
    /// (`RosterStore.rename`'s own doc comment), a caller here has already judged for itself that
    /// something changed, and `Roster`'s equality — identity alone — cannot be trusted to agree
    /// when a rename or a day-move is the only thing that did, since neither touches an entry's
    /// identity, its `keptUntil` or its category, the only fields two `Roster` values are
    /// compared on beyond an entry's very presence.
    @discardableResult
    func replace(with nextRoster: Roster) throws -> Bool {
        try write(nextRoster)

        roster = nextRoster
        return true
    }

    /// Whether `lhs` and `rhs` hold the same eras in the same places — every part of each entry,
    /// not only its commitment's identity, which is all `Roster.==` compares. `change`'s own doc
    /// comment is why: an era's schedule, kept-from day and kind can differ while its identity
    /// does not, and `Roster`'s equality, inherited from `Commitment.==`, would call the two
    /// rosters the same.
    private func rostersMatchInEveryField(_ lhs: Roster, _ rhs: Roster) -> Bool {
        guard lhs.entries.count == rhs.entries.count else { return false }
        return zip(lhs.entries, rhs.entries).allSatisfy { a, b in
            a.commitment.identity == b.commitment.identity && a.commitment.name == b.commitment.name
                && a.commitment.schedule == b.commitment.schedule
                && a.commitment.keptFrom == b.commitment.keptFrom
                && a.commitment.kind == b.commitment.kind && a.keptUntil == b.keptUntil
                && a.category == b.category && a.usualAmounts == b.usualAmounts
                && a.commitment.shifts == b.commitment.shifts
                && a.commitment.keepings == b.commitment.keepings
        }
    }
}

public enum RosterStoreError: Error, Equatable, Sendable {
    /// What is at `place` is not a store this app can read, or holds what could not be a roster.
    case notAStore(at: URL)
    /// A store in a form later than this app writes; `version` is the form found.
    case laterForm(at: URL, version: Int)
    /// The change could not be kept at `place`; nothing was held.
    case cannotWrite(at: URL)
}
