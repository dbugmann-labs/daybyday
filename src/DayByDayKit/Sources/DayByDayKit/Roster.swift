public struct Roster: Hashable, Sendable {
    /// A commitment this roster holds, and the day it was kept until when this roster has
    /// stopped keeping it. `keptUntil` is `nil` for a commitment this roster has not stopped
    /// keeping.
    struct Entry: Hashable, Sendable {
        let commitment: Commitment
        let keptUntil: CalendarDate?
        let category: String?
        /// The usual amounts the commitment declares, written alike on every era of it and held
        /// smallest first. `openspec/changes/add-usual-amounts/design.md` § *Usual amounts are the
        /// roster's*.
        let usualAmounts: [Commitment.UsualAmount]

        /// Whether this era holds `date`: on or after the day it is kept from, and on or before
        /// the day it was kept until where it has one.
        func holds(_ date: CalendarDate) -> Bool {
            commitment.keptFrom.days(until: date) >= 0
                && (keptUntil.map { date.days(until: $0) >= 0 } ?? true)
        }

        /// Whether `date` is a free day of this era, given `shifts` already made of it: held by
        /// this era, not due on its schedule and not put due by a shift.
        func isFree(_ date: CalendarDate, shifts: [CalendarDate: CalendarDate]) -> Bool {
            holds(date) && !commitment.schedule.isDue(on: date) && !shifts.values.contains(date)
        }
    }

    var entries: [Entry]

    /// The days away this roster holds, in the order they were said. `daysAway` reads them in the
    /// order of their first days. ADR-1069.
    var spans: [Span] = []

    /// Whether deleting left this roster holding nothing. `false` for a roster given no
    /// commitment at all — the two are not the same roster. Set by `delete` when the last entry
    /// goes, cleared by any `add`. `design.md` § *Emptied is a mark on the roster, not the file's
    /// absence*.
    var emptied: Bool

    /// A category, or no category at all, together with the commitments under it in the order
    /// the roster holds them. `design.md` § *The seam*.
    public struct Group: Hashable, Sendable {
        public let category: String?
        public let commitments: [Commitment]

        public init(category: String?, commitments: [Commitment]) {
            self.category = category
            self.commitments = commitments
        }
    }

    /// A roster holding no commitments.
    public init() {
        entries = []
        emptied = false
    }

    /// The commitments this roster keeps, in the order it holds them. A commitment it has
    /// stopped keeping is not among them. An earlier era is never among them either: every era
    /// but a commitment's newest carries a kept-until day of its own, the day it gave way to the
    /// one in front of it, so this needs no clause of its own to leave earlier eras out.
    public var commitments: [Commitment] {
        entries.compactMap { $0.keptUntil == nil ? $0.commitment : nil }
    }

    /// The commitments this roster has stopped keeping, in the order it holds them — each read
    /// back at its newest era. An earlier era of a stopped commitment is in neither this list nor
    /// `commitments`: unlike `commitments`, which an earlier era's own kept-until day already
    /// excludes, an earlier era of an actively-kept commitment also carries one, so this walks
    /// each identity once and asks only its first — its newest — era. A deleted commitment holds
    /// no entry at all, so it is in neither list without a clause of its own.
    /// `openspec/changes/give-a-commitment-an-identity/design.md` § *Equality is the identity,
    /// and an era is an entry*.
    public var stopped: [Commitment] {
        var seenIdentities: Set<Commitment.Identity> = []
        var result: [Commitment] = []
        for entry in entries {
            guard seenIdentities.insert(entry.commitment.identity).inserted else {
                continue
            }
            if entry.keptUntil != nil {
                result.append(entry.commitment)
            }
        }
        return result
    }

    /// Every era of the commitment `commitment` identifies, newest first — the order this roster
    /// already holds a commitment's eras in. Empty where this roster does not hold that identity
    /// at all. `design.md` § *The seam*.
    public func eras(of commitment: Commitment) -> [Commitment] {
        entries.filter { $0.commitment.identity == commitment.identity }.map(\.commitment)
    }

    /// The day the commitment `commitment` identifies is kept from — its earliest era's, the
    /// last in `eras(of:)` — or `nil` where this roster does not hold that identity at all.
    public func keptFrom(of commitment: Commitment) -> CalendarDate? {
        eras(of: commitment).last?.keptFrom
    }

    /// The earliest calendar date any commitment this roster holds is kept from, or `nil` where
    /// it holds none at all. `openspec/changes/add-day-picker/design.md` § *The seam*.
    public var earliestKeptFrom: CalendarDate? {
        entries.map(\.commitment.keptFrom).min { $0.days(until: $1) > 0 }
    }

    /// The commitments this roster keeps, in **groups**: a group is a category, or no category
    /// at all, together with the commitments under it, in the order this roster holds them. A
    /// group sits where its first commitment sits, walking the commitments in this roster's own
    /// order; the group of the commitments under no category comes last, wherever the first of
    /// them sits, and is absent where every commitment is under a category. A roster keeping
    /// nothing reads back no groups at all rather than one empty group.
    public var groups: [Group] {
        Self.grouped(entries.compactMap { $0.keptUntil == nil ? $0 : nil })
    }

    /// The groups this roster answers about `date` — the commitments it had not stopped keeping
    /// on that date and days away leave it, each under the category it is under. A commitment
    /// days away hide on `date` is not among them, and one counted every N days is read with its
    /// count begun again as days away over it leave it. `recordedIn` is the record that keeps a
    /// day from being hidden; with none, every day days away cover is hidden. `design.md` §
    /// *The model: days away are a mask*.
    public func groups(on date: CalendarDate, recordedIn history: History? = nil) -> [Group] {
        readGroups(on: date, takingIn: [], recordedIn: history).map { group in
            Group(category: group.category, commitments: group.items.compactMap(\.commitment))
        }
    }

    /// The order `groups(on:recordedIn:)` answers in, as places in this roster's entries, with the
    /// entries at `others` taken in at the places they are held whether or not this roster keeps
    /// them on `date` — a week screen's rows. `openspec/changes/add-week-screen/design.md` §
    /// *The day screen's groups, with the week's other rows taken in*.
    func entryGroups(
        on date: CalendarDate, takingIn others: Set<Int>, recordedIn history: History?
    ) -> [(category: String?, places: [Int])] {
        readGroups(on: date, takingIn: others, recordedIn: history)
            .map { (category: $0.category, places: $0.items.map(\.place)) }
    }

    /// One entry as it is grouped: its place, its category, and its commitment where it was read.
    private struct Read {
        let place: Int
        let category: String?
        let commitment: Commitment?
    }

    /// `entryGroups`, each place beside its commitment as read on `date`, so that nothing is read
    /// a second time: `nil` for one of `others`, which is taken in without being read.
    private func readGroups(
        on date: CalendarDate, takingIn others: Set<Int>, recordedIn history: History?
    ) -> [(category: String?, items: [Read])] {
        let read = entries.indices.compactMap { place -> Read? in
            if others.contains(place) {
                return Read(place: place, category: entries[place].category, commitment: nil)
            }
            let entry = entries[place]
            if let keptUntil = entry.keptUntil, date.days(until: keptUntil) < 0 {
                return nil
            }
            return self.read(entry, on: date, recordedIn: history).map {
                Read(place: place, category: entry.category, commitment: $0)
            }
        }
        return Self.byCategory(read)
    }

    /// Groups `entries`, in the order they are given, by category.
    private static func grouped(_ entries: [Entry]) -> [Group] {
        let items = entries.indices.map {
            Read(place: $0, category: entries[$0].category, commitment: entries[$0].commitment)
        }
        return byCategory(items).map {
            Group(category: $0.category, commitments: $0.items.compactMap(\.commitment))
        }
    }

    /// Groups `items`, in the order they are given, by category — a group sits where its first
    /// item sits, and the group of those under no category comes last.
    private static func byCategory(_ items: [Read]) -> [(category: String?, items: [Read])] {
        var categorisedOrder: [String] = []
        var categorised: [String: [Read]] = [:]
        var uncategorised: [Read] = []

        for item in items {
            guard let category = item.category else {
                uncategorised.append(item)
                continue
            }

            if categorised[category] == nil {
                categorised[category] = []
                categorisedOrder.append(category)
            }
            categorised[category]!.append(item)
        }

        var groups = categorisedOrder.map { (category: String?.some($0), items: categorised[$0]!) }
        if !uncategorised.isEmpty {
            groups.append((category: nil, items: uncategorised))
        }
        return groups
    }

    /// The usual amounts `commitment` declares, smallest first — none where it declares none or
    /// this roster does not hold it.
    public func usualAmounts(of commitment: Commitment) -> [Commitment.UsualAmount] {
        entries.first { $0.commitment.identity == commitment.identity }?.usualAmounts ?? []
    }

    /// Declares `usualAmounts` on `commitment`, kept or stopped, writing them on every era of it
    /// in place of the ones it held, and answers `true`. Puts no era on and changes nothing else.
    @discardableResult
    public mutating func declare(
        _ usualAmounts: [Commitment.UsualAmount], for commitment: Commitment
    ) -> Bool {
        guard
            let newest = entries.first(where: { $0.commitment.identity == commitment.identity }),
            Self.couldDeclare(usualAmounts, on: newest.commitment.kind)
        else {
            return false
        }

        let smallestFirst = Self.smallestFirst(usualAmounts)

        for index in entries.indices
        where entries[index].commitment.identity == commitment.identity {
            entries[index] = Entry(
                commitment: entries[index].commitment, keptUntil: entries[index].keptUntil,
                category: entries[index].category, usualAmounts: smallestFirst)
        }
        return true
    }

    /// Whether a commitment of `kind` could declare `usualAmounts`: it is a total, the list holds
    /// no more than five, and no two in it are alike. Package-internal: `RosterDocument` asks it of
    /// what a stored roster says.
    static func couldDeclare(_ usualAmounts: [Commitment.UsualAmount], on kind: Commitment.Kind)
        -> Bool
    {
        guard case .total = kind else {
            return false
        }
        return usualAmounts.count <= 5 && !holdsTwoAlike(usualAmounts)
    }

    /// `usualAmounts` smallest amount first; of two with one amount the unnamed first, and two
    /// names character by character with case and blank space at either end disregarded.
    static func smallestFirst(_ usualAmounts: [Commitment.UsualAmount]) -> [Commitment.UsualAmount]
    {
        usualAmounts.sorted { lhs, rhs in
            if lhs.amount != rhs.amount {
                return lhs.amount < rhs.amount
            }
            switch (lhs.name, rhs.name) {
            case (nil, _?):
                return true
            case (let lhsName?, let rhsName?):
                return Blank.trimmed(lhsName).lowercased() < Blank.trimmed(rhsName).lowercased()
            default:
                return false
            }
        }
    }

    /// Whether two of `usualAmounts` are alike: their amounts equal and either neither named or
    /// their names one name, as two commitment names are one — `sameName`. Package-internal:
    /// `CommitmentsScreen` reads a typed usual amount against those already read by it.
    static func holdsTwoAlike(_ usualAmounts: [Commitment.UsualAmount]) -> Bool {
        for (index, first) in usualAmounts.enumerated() {
            for second in usualAmounts[(index + 1)...] where first.amount == second.amount {
                switch (first.name, second.name) {
                case (nil, nil):
                    return true
                case (let lhs?, let rhs?) where sameName(lhs, rhs):
                    return true
                default:
                    continue
                }
            }
        }
        return false
    }

    /// Adds `commitment` after every commitment already held, and answers `true`. When this
    /// roster holds it stopped, takes it up again in the place it has — clearing the day it was
    /// kept until — and answers `true`. Answers `false` and changes nothing when this roster is
    /// already keeping it.
    public mutating func add(_ commitment: Commitment) -> Bool {
        addWithNoCategorySaid(commitment)
    }

    /// Adds `commitment` under `category` — or under none where `category` is `nil` — after
    /// every commitment already held, and answers `true`. When this roster holds it stopped,
    /// takes it up again in the place it has, putting it under `category` whatever
    /// category it was under before. Answers `false` and changes nothing when this roster is
    /// already keeping it. `design.md` § *A commitment is offered with a category or without
    /// one*: this is the form used by something that has a category to say, and it always wins.
    public mutating func add(_ commitment: Commitment, under category: String?) -> Bool {
        let normalized = Self.normalized(category)
        return addTakingUpAgain(commitment, category: { _ in normalized })
    }

    /// `category` with nothing but blank space, or nothing at all, normalized to `nil` — "under
    /// none" — and every other category kept exactly as given. `Blank` is the one test this
    /// package uses to decide whether a text says anything; `docs/adr/1039-blank-is-one-test
    /// -asked-in-one-place.md`.
    private static func normalized(_ category: String?) -> String? {
        category.flatMap {
            Blank.saysNothing($0) ? nil : $0
        }
    }

    /// The one-argument form of the offer: something with nothing to say about categories,
    /// which leaves the category a commitment is under exactly as it is — none for a commitment
    /// not held at all, whatever it already was for one taken up again.
    private mutating func addWithNoCategorySaid(_ commitment: Commitment) -> Bool {
        addTakingUpAgain(commitment, category: { existing in existing })
    }

    /// The shared act behind both forms of the offer: `category` is asked what to put the
    /// commitment under, given the category it already holds (`nil` for one not held at all).
    /// Refuses wherever `commitment`'s name is already held by a kept or a stopped commitment
    /// other than itself — `nameIsHeldByAnother(_:notIdentity:)` — whether this is a brand-new
    /// commitment or one taken up again by identity; a name a roster has deleted a commitment
    /// under, and a name only an earlier era carries, are both free, because that check already
    /// reads `commitments` and `stopped` alone. A successful add or take-up-again clears
    /// `emptied`: this roster is never both emptied and holding something.
    /// `openspec/changes/give-a-commitment-an-identity/specs/commitment/spec.md` § *A roster
    /// refuses a commitment whose name one it keeps or has stopped already has*.
    private mutating func addTakingUpAgain(
        _ commitment: Commitment, category: (String?) -> String?
    ) -> Bool {
        guard !nameIsHeldByAnother(commitment.name, notIdentity: commitment.identity) else {
            return false
        }

        if let index = entries.firstIndex(where: { $0.commitment.identity == commitment.identity })
        {
            guard entries[index].keptUntil != nil else {
                return false
            }

            entries[index] = Entry(
                commitment: entries[index].commitment, keptUntil: nil,
                category: category(entries[index].category),
                usualAmounts: entries[index].usualAmounts)
            emptied = false
            return true
        }

        entries.append(
            Entry(
                commitment: commitment, keptUntil: nil, category: category(nil), usualAmounts: []))
        emptied = false
        return true
    }

    /// Whether `name` — compared as two names are compared throughout this type: the same but
    /// for the case of a letter or blank space at either end — already belongs to a commitment
    /// this roster keeps or has stopped keeping, other than the one `identity` names. A
    /// commitment this roster has deleted holds no name against one offered, and neither does an
    /// earlier era beyond the name its own commitment carries: `commitments` and `stopped` each
    /// already answer one commitment per identity, at its newest era alone.
    private func nameIsHeldByAnother(_ name: String, notIdentity identity: Commitment.Identity)
        -> Bool
    {
        (commitments + stopped).contains {
            $0.identity != identity && Self.sameName($0.name, name)
        }
    }

    /// Whether `lhs` and `rhs` are one name for the roster's name refusal: the same but for the
    /// case of a letter, or for blank space at the start or the end of either — every other
    /// difference, blank space inside a name included, makes two names. `Blank.trimmed` is the
    /// one place this package trims blank space from a name; `docs/adr/1039-blank-is-one-test
    /// -asked-in-one-place.md`.
    private static func sameName(_ lhs: String, _ rhs: String) -> Bool {
        Blank.trimmed(lhs).lowercased() == Blank.trimmed(rhs).lowercased()
    }

    /// Renames `commitment` to `name`, writing it on every era of it, and answers `true`. Each
    /// era's schedule, day kept from, kind and day kept until, the commitment's identity, its
    /// state, its category and its place in the roster's order are left exactly as they were.
    /// Refuses, leaving this roster exactly as it was, where it does not hold `commitment` at
    /// all, and where `name` is already held by another commitment it keeps or has stopped
    /// keeping — `nameIsHeldByAnother(_:notIdentity:)`, which already reads `commitments` and
    /// `stopped` alone, so a name only a deleted commitment held is free. Renaming a commitment
    /// to the name it already has is not refused: `nameIsHeldByAnother` excludes `commitment`'s
    /// own identity, so this never trips on itself. `openspec/changes/
    /// give-a-commitment-an-identity/design.md` § *The seam*.
    @discardableResult
    public mutating func rename(_ commitment: Commitment, to name: String) -> Bool {
        guard entries.contains(where: { $0.commitment.identity == commitment.identity }) else {
            return false
        }

        guard !nameIsHeldByAnother(name, notIdentity: commitment.identity) else {
            return false
        }

        for index in entries.indices
        where entries[index].commitment.identity == commitment.identity {
            entries[index] = Entry(
                commitment: Commitment(renaming: entries[index].commitment, to: name),
                keptUntil: entries[index].keptUntil, category: entries[index].category,
                usualAmounts: entries[index].usualAmounts)
        }
        return true
    }

    /// Stops keeping `commitment` as of `date`, the last day it was kept, and answers `true`.
    /// Holds the whole identity mended afterwards, `mended(_:)`, so a stop as of a day before the
    /// newest era began — one that then holds no day — drops that era and stops the one behind
    /// it instead, exactly as a stored roster already reads such an era; every other stop leaves
    /// the chain exactly as `mended(_:)` already found it, `retire`'s own mend a no-op on top of
    /// one already run by `add` or `put(era:on:keptUntil:under:)`. Answers `false` and changes
    /// nothing when this roster does not hold it, or has already stopped keeping it.
    public mutating func retire(_ commitment: Commitment, keptUntil date: CalendarDate) -> Bool {
        guard let index = entries.firstIndex(where: { $0.commitment == commitment }) else {
            return false
        }

        guard entries[index].keptUntil == nil else {
            return false
        }

        entries[index] = Entry(
            commitment: entries[index].commitment, keptUntil: date,
            category: entries[index].category, usualAmounts: entries[index].usualAmounts)

        let runLength = entries[index...].prefix { $0.commitment.identity == commitment.identity }.count
        entries.replaceSubrange(
            index..<(index + runLength), with: Self.mended(Array(entries[index..<(index + runLength)])))

        return true
    }

    /// Takes up again, from `date`, the commitment `commitment` identifies where this roster has
    /// stopped keeping it, and answers `true`, reporting that this roster now keeps it. Puts a
    /// new era in front of the stopped one, on its schedule, kind, range and target — an
    /// interval's own count beginning there — kept from `date` or the stopped era's own day kept
    /// from where that is later, under the category the commitment already had, keeping the
    /// stopped era's own day kept until, and then holds the whole identity mended, `mended(_:)`:
    /// two alike eras with no day between them join, exactly as `put(era:on:keptUntil:under:)`
    /// already joins one it puts on. Where the new era would begin no later than the day after
    /// that day kept until, drops that day instead rather than putting an era on — the same
    /// collapse a same-day rhythm change already makes, so a resume the day after a stop, or
    /// earlier, is one era, as though it had never been stopped. Answers `false` and changes
    /// nothing when this roster does not hold `commitment` at all, is currently keeping it, or has
    /// deleted it, or when `commitment`'s name is already held by another commitment this roster
    /// keeps or has stopped keeping — `nameIsHeldByAnother(_:notIdentity:)` — refusing on no date.
    /// `openspec/changes/stop-and-resume-as-eras/design.md` § *A resume is a dated
    /// take-up-again, and `add` stays the undo* and § *A resumed era is kept from the later of the
    /// resume day and the stopped era's day*.
    @discardableResult
    public mutating func keepAgain(_ commitment: Commitment, from date: CalendarDate) -> Bool {
        guard let index = entries.firstIndex(where: { $0.commitment.identity == commitment.identity }),
            let keptUntil = entries[index].keptUntil
        else {
            return false
        }

        guard !nameIsHeldByAnother(commitment.name, notIdentity: commitment.identity) else {
            return false
        }

        let stoppedEra = entries[index].commitment
        let category = entries[index].category
        let usualAmounts = entries[index].usualAmounts
        let resumeDate = date.days(until: stoppedEra.keptFrom) > 0 ? stoppedEra.keptFrom : date

        guard resumeDate.days(until: keptUntil) < -1 else {
            // The new era would begin no later than the day after the day it was kept until:
            // dropped, leaving the stopped era in place with its kept-until day cleared, as though
            // it had never been stopped.
            entries[index] = Entry(
                commitment: stoppedEra, keptUntil: nil, category: category, usualAmounts: usualAmounts)
            emptied = false
            return true
        }

        var resumedSchedule = stoppedEra.schedule
        if case .everyNDays(let interval, from: _) = resumedSchedule {
            resumedSchedule = .everyNDays(interval, from: resumeDate)
        }
        let resumedEra = Commitment(
            era: stoppedEra, schedule: resumedSchedule, keptFrom: resumeDate, kind: stoppedEra.kind)!

        let precedingEntry = Entry(
            commitment: stoppedEra, keptUntil: keptUntil, category: category,
            usualAmounts: usualAmounts)
        entries[index] = Entry(
            commitment: resumedEra, keptUntil: nil, category: category, usualAmounts: usualAmounts)
        entries.insert(precedingEntry, at: index + 1)

        let runLength = entries[index...].prefix { $0.commitment.identity == commitment.identity }.count
        entries.replaceSubrange(
            index..<(index + runLength), with: Self.mended(Array(entries[index..<(index + runLength)])))

        emptied = false
        return true
    }

    /// Deletes `commitment` — every era of it — and answers `true`, whatever state this roster
    /// holds it in, kept or stopped. The roster answers with it on no date afterwards, and every
    /// other commitment is left exactly as it was, in the order it was in. A roster this leaves
    /// holding no commitment at all becomes `emptied`. Answers `false` and changes nothing when
    /// this roster does not hold `commitment` — one it does not hold at all, one already deleted
    /// included.
    public mutating func delete(_ commitment: Commitment) -> Bool {
        guard entries.contains(where: { $0.commitment.identity == commitment.identity }) else {
            return false
        }

        entries.removeAll { $0.commitment.identity == commitment.identity }
        if entries.isEmpty {
            emptied = true
        }
        return true
    }

    /// Puts `commitment`, which this roster is keeping, under `category`, or under none where
    /// `category` is `nil` or holds nothing but blank space, and answers `true`. Every other
    /// category is kept exactly as given — no trimming, no folding of case. Changes nothing else
    /// about this roster: not the commitment, not its state, not its place in the order. Answers
    /// `false` and changes nothing when this roster is not currently keeping `commitment` — one
    /// it does not hold at all, one it has stopped keeping, or one it has deleted.
    public mutating func put(_ commitment: Commitment, under category: String?) -> Bool {
        guard let index = entries.firstIndex(where: { $0.commitment == commitment }),
            entries[index].keptUntil == nil
        else {
            return false
        }

        entries[index] = Entry(
            commitment: entries[index].commitment, keptUntil: entries[index].keptUntil,
            category: Self.normalized(category), usualAmounts: entries[index].usualAmounts)
        return true
    }

    /// Puts `era` on `commitment`, which this roster is keeping, as of `date` — the day the era
    /// it gives way to was kept until — under `category`, or under none where `category` is
    /// `nil` or holds nothing but blank space, and answers `true`. `era` takes the place
    /// `commitment` held and becomes its newest era; the era it gives way to carries `date` as
    /// the day it was kept until and sits immediately behind it, holding the category
    /// `commitment` had — and the whole identity is then mended, `mended(_:)`: every era it
    /// leaves holding no day is dropped, the one it reaches behind is cut to the day before, and
    /// an era alike the new one joins it. Any date is accepted, including one earlier than the
    /// day the era it gives way to is kept from, which the mend then drops. Answers `false` and
    /// changes nothing when this roster is not currently keeping `commitment` — one it does not
    /// hold at all, one it has stopped keeping, or one it has deleted — or when `era` does not
    /// carry `commitment`'s identity, its name, or the sort of its kind.
    /// `openspec/changes/collapse-a-same-day-rhythm-change/specs/commitment/spec.md` § *A roster
    /// puts a new era on a commitment it is keeping, from a day, and keeps no era holding no
    /// day*.
    @discardableResult
    public mutating func put(
        era: Commitment, on commitment: Commitment, keptUntil date: CalendarDate,
        under category: String?
    ) -> Bool {
        guard
            let index = entries.firstIndex(where: { $0.commitment.identity == commitment.identity }
            ), entries[index].keptUntil == nil
        else {
            return false
        }

        guard era.identity == commitment.identity, era.name == commitment.name,
            era.kind.isOfTheSameSort(as: commitment.kind)
        else {
            return false
        }

        let usualAmounts = entries[index].usualAmounts
        let precedingEntry = Entry(
            commitment: entries[index].commitment, keptUntil: date,
            category: entries[index].category, usualAmounts: usualAmounts)
        // An era is formed from a commitment its maker was handed, which may be older than a
        // shift made since: every era of a commitment carries the shifts the roster holds.
        entries[index] = Entry(
            commitment: Commitment(
                era, shifts: entries[index].commitment.shifts,
                keepings: entries[index].commitment.keepings), keptUntil: nil, category: Self.normalized(category),
            usualAmounts: usualAmounts)
        entries.insert(precedingEntry, at: index + 1)

        let runLength = entries[index...].prefix { $0.commitment.identity == commitment.identity }.count
        entries.replaceSubrange(
            index..<(index + runLength), with: Self.mended(Array(entries[index..<(index + runLength)])))

        return true
    }

    /// Mends one identity's eras, `entries` — already gathered, adjacent and newest first, the
    /// newest's own `keptUntil` never touched except for one case — as `put(era:on:keptUntil
    /// :under:)`, `retire(_:keptUntil:)`, `keepAgain(_:from:)` and every reader run it, `design.md`
    /// § *One mend carries the gap and the stop's collapse*: each era but the newest is cut to the
    /// day before the era in front of it (in the mended result, not necessarily the one in front
    /// of it here) is kept from, carrying whatever day kept until it already had where that is
    /// earlier; an era that then holds no day is dropped, the newest never among them for that
    /// alone. Two eras left standing side by side with no day between the older's day kept until
    /// and the newer's day kept from, alike in schedule and in kind — range or target included —
    /// join into one, kept from the older's day and carrying the newer's day kept until, state and
    /// category; alike eras with a day between them are left as two. A stopped newest era that
    /// holds no day is dropped where an older era stands behind it, which then carries that
    /// dropped era's category and the earlier of the two days kept until, standing as the newest
    /// itself — repeated against whatever now stands newest until it holds a day or nothing stands
    /// behind it, so a stop that empties more than one era in front never leaves a no-day era
    /// standing; a stopped newest holding no day with nothing behind it is left exactly as it is,
    /// on the same footing as any other newest era. Package-internal: `RosterDocument.formRoster()`
    /// and `RosterDocument.folded()` are the two readers that call this, once per identity, before
    /// either answers.
    static func mended(_ entries: [Entry]) -> [Entry] {
        guard var front = entries.first else {
            return entries
        }
        var rest = Array(entries.dropFirst())

        while let frontKeptUntil = front.keptUntil,
            front.commitment.keptFrom.days(until: frontKeptUntil) < 0,
            let behind = rest.first
        {
            let keptUntil = Self.earlier(frontKeptUntil, behind.keptUntil ?? frontKeptUntil)
            front = Entry(
                commitment: behind.commitment, keptUntil: keptUntil, category: front.category,
                usualAmounts: front.usualAmounts)
            rest.removeFirst()
        }

        var result = [front]

        for entry in rest {
            guard let dayBeforeFront = front.commitment.keptFrom.adding(days: -1) else {
                // The front era's own day kept from is the calendar's first supported date: no
                // day exists before it, so nothing behind it can hold one either.
                continue
            }
            let keptUntil = entry.keptUntil.map { Self.earlier($0, dayBeforeFront) } ?? dayBeforeFront
            guard entry.commitment.keptFrom.days(until: keptUntil) >= 0 else {
                // Holds no day once cut: dropped, and the front stands unchanged for whatever
                // comes next.
                continue
            }

            let cut = Entry(
                commitment: entry.commitment, keptUntil: keptUntil, category: entry.category,
                usualAmounts: entry.usualAmounts)
            if front.commitment.schedule == cut.commitment.schedule,
                front.commitment.kind == cut.commitment.kind, keptUntil == dayBeforeFront
            {
                let joined = Entry(
                    commitment: Commitment(
                        era: front.commitment, schedule: front.commitment.schedule,
                        keptFrom: cut.commitment.keptFrom, kind: front.commitment.kind)!,
                    keptUntil: front.keptUntil, category: front.category,
                    usualAmounts: front.usualAmounts)
                result[result.count - 1] = joined
                front = joined
            } else {
                result.append(cut)
                front = cut
            }
        }

        return result
    }

    /// The earlier of `lhs` and `rhs` — the one `mended(_:)` needs to cut a day kept until down
    /// to whichever bound is tighter, never widening one already narrower than the fresh cut.
    private static func earlier(_ lhs: CalendarDate, _ rhs: CalendarDate) -> CalendarDate {
        lhs.days(until: rhs) < 0 ? rhs : lhs
    }

    /// Moves `commitment` to `offset`, a place counted over the commitments this roster is
    /// keeping as they stand before the move, running from 0 (before the first of them) to the
    /// number it is keeping (after the last), and puts it under `category` — or under none where
    /// `category` is `nil` or holds nothing but blank space. Answers `false` and changes nothing
    /// when this roster is not keeping `commitment`, or when `offset` is below 0 or above the
    /// number of commitments kept.
    ///
    /// Two offsets name the place `commitment` already has — the one it is at among the kept
    /// ones, and the one just after that, naming whichever kept commitment already follows it
    /// (or, when it is the last kept, the number kept) — and on both, nothing is taken out of
    /// `entries` and nothing in it moves, though `category` is still applied. Every other offset
    /// takes `commitment` out of the sequence and puts it back immediately before whichever
    /// commitment stood at `offset` among the kept ones before the move, or after all of them
    /// when `offset` is the number kept; a stopped commitment lying between is passed rather
    /// than pushed. The eras of `commitment` travel together, newest first, as one block, and
    /// the place after all of them is behind every era the last kept commitment has, never
    /// between its eras; `category` goes on its newest era only. Both paths answer `true` and
    /// report that the roster moved `commitment`.
    public mutating func move(_ commitment: Commitment, toOffset offset: Int, under category: String?)
        -> Bool
    {
        guard let sourceIndex = entries.firstIndex(where: { $0.commitment == commitment }),
            entries[sourceIndex].keptUntil == nil
        else {
            return false
        }

        let keptBeforeMove = entries.filter { $0.keptUntil == nil }
        guard (0...keptBeforeMove.count).contains(offset) else {
            return false
        }

        let sourceKeptIndex = keptBeforeMove.firstIndex(where: { $0.commitment == commitment })!
        let normalized = Self.normalized(category)

        // Offset `sourceKeptIndex` names the moved commitment itself, and offset
        // `sourceKeptIndex + 1` names the commitment that already follows it among the ones kept
        // — or, where the moved commitment is the last one kept, is the number kept, again where
        // it already stands. Neither asks a kept commitment to stand anywhere new, so nothing in
        // the sequence moves, and a stopped commitment lying between the two is not passed
        // because nothing goes by it. Checking this before touching `entries` is what keeps that
        // true: computing a destination from a post-removal index, as the general case below
        // does, would walk the moved commitment past exactly such a commitment. The category is
        // still applied here — a carve-out is about the sequence, not the category.
        guard offset != sourceKeptIndex, offset != sourceKeptIndex + 1 else {
            entries[sourceIndex] = Entry(
                commitment: entries[sourceIndex].commitment,
                keptUntil: entries[sourceIndex].keptUntil, category: normalized,
                usualAmounts: entries[sourceIndex].usualAmounts)
            return true
        }

        // The moved commitment travels with every era it has: they stand together, newest first,
        // from `sourceIndex`, and a roster whose eras of one commitment are split by another's is
        // unreadable. The category goes on the newest era only, as `put(era:on:keptUntil:under:)`
        // leaves the older ones under the category they had.
        let runLength = entries[sourceIndex...].prefix {
            $0.commitment.identity == commitment.identity
        }.count
        var run = Array(entries[sourceIndex..<(sourceIndex + runLength)])
        entries.removeSubrange(sourceIndex..<(sourceIndex + runLength))
        run[0] = Entry(
            commitment: run[0].commitment, keptUntil: run[0].keptUntil, category: normalized,
            usualAmounts: run[0].usualAmounts)

        // `offset == keptBeforeMove.count` means "after the last of them"; every other offset
        // names the commitment that stood there before the move, before whose newest era the moved
        // commitment is put back. Neither lookup can miss, and not for the same reason.
        // `keptBeforeMove.last!` cannot trap because `keptBeforeMove` always holds the moved
        // commitment itself, so it is never empty. `entries.firstIndex(...)!` cannot trap
        // because the guard above ruled out `offset == sourceKeptIndex` and `offset ==
        // sourceKeptIndex + 1`, so `target` is never the commitment just removed, and every
        // other member of `keptBeforeMove` is still in `entries` after the removal of the moved
        // commitment's run. After
        // the last, the place is behind the last era the target has, not behind its newest.
        let target = offset == keptBeforeMove.count ? keptBeforeMove.last! : keptBeforeMove[offset]
        let destination: Int
        if offset == keptBeforeMove.count {
            destination =
                entries.lastIndex(where: { $0.commitment.identity == target.commitment.identity })!
                + 1
        } else {
            destination = entries.firstIndex(where: { $0.commitment == target.commitment })!
        }
        entries.insert(contentsOf: run, at: destination)

        return true
    }

    /// Moves the **group** named by `category` to `offset`, a place counted over the groups this
    /// roster is keeping that are under a category, as they stand before the move, running from 0
    /// (before the first of them) to the number of them (after the last). Every commitment under
    /// `category` — kept and stopped alike — travels together as one block, keeping its
    /// order against the others that travel; every commitment that does not travel stays in the
    /// order it was in against every other commitment that does not travel. A commitment is under
    /// `category` when its newest era is, and it travels with all of its eras, whatever the older
    /// ones are under; an older era under `category` whose newest era is not stays where its
    /// commitment is. `design.md` § *A group move is a block move*, ADR-1044.
    ///
    /// `category` goes through the same `Blank` test every other category does (ADR-1039), so a
    /// category of nothing but blank space is the group under no category. Answers `false` and
    /// changes nothing when `category` — normalized — names no group this roster is keeping under
    /// a category: no category at all, one nothing it holds has ever been under, or one only a
    /// stopped commitment is under. Answers `false` and changes nothing when `offset` is
    /// below 0 or above the number of groups kept under a category; not clamped.
    ///
    /// Two offsets name the place the group already has — the one it is at among the groups kept
    /// under a category, and the one just after that — and on both nothing is taken out of
    /// `entries` and nothing in it moves. Every other offset takes every commitment under
    /// `category` out of the sequence and puts the block back immediately before the **first
    /// commitment this roster is keeping** under the category of the group that stood at `offset`,
    /// or immediately after the last commitment under the category of the last group kept under one
    /// when `offset` is the number of them — that second anchor counted over every commitment whose
    /// newest era is under the target category, whatever state it is in, and not only the ones
    /// this roster is keeping, and put behind all the eras of that commitment.
    /// The first is measured over the kept ones because the offset itself is counted over the groups
    /// a person can see; where a stopped commitment under the target lies earlier than its first
    /// kept one, the block lands after that stopped commitment, so a date before the stop reads
    /// the two groups the other way round from today. `design.md` § *Where the
    /// block is put*, ADR-1044. Both paths answer `true` and report that the roster moved the group.
    public mutating func move(group category: String?, toOffset offset: Int) -> Bool {
        guard let normalizedCategory = Self.normalized(category) else {
            return false
        }

        // The groups this roster is keeping under a category, in the order they stand before the
        // move — the same list `CommitmentsScreen.categoriesInUse` reads, `design.md` § *The
        // offset counts the headed groups*.
        var categorisedOrder: [String] = []
        for entry in entries where entry.keptUntil == nil {
            guard let entryCategory = entry.category, !categorisedOrder.contains(entryCategory)
            else { continue }
            categorisedOrder.append(entryCategory)
        }

        guard let sourceGroupIndex = categorisedOrder.firstIndex(of: normalizedCategory) else {
            return false
        }

        guard (0...categorisedOrder.count).contains(offset) else {
            return false
        }

        // Offset `sourceGroupIndex` names the moved group itself, and offset
        // `sourceGroupIndex + 1` names the group that already follows it among the ones kept under
        // a category — or, where the moved group is the last of them, is the number of them,
        // again where it already stands. Neither asks a kept group to stand anywhere new, so
        // nothing in the sequence moves — the carve-out that keeps a scattered group from being
        // gathered by a no-op, `design.md` § *The two offsets that gather nothing*.
        guard offset != sourceGroupIndex, offset != sourceGroupIndex + 1 else {
            return true
        }

        // A commitment travels when its newest era — the first entry of its identity, which is what
        // the screen draws in a group — is under `normalizedCategory`, and it travels with every
        // era it has, whatever category the older ones are under: a roster whose eras of one
        // commitment are split by another's is unreadable.
        var seen: Set<Commitment.Identity> = []
        var travelling: Set<Commitment.Identity> = []
        for entry in entries where seen.insert(entry.commitment.identity).inserted {
            if entry.category == normalizedCategory {
                travelling.insert(entry.commitment.identity)
            }
        }

        var moving: [Entry] = []
        var remaining: [Entry] = []
        for entry in entries {
            if travelling.contains(entry.commitment.identity) {
                moving.append(entry)
            } else {
                remaining.append(entry)
            }
        }

        // `offset == categorisedOrder.count` means "after the last of them"; every other offset
        // names the group that stood there before the move, before whose first **kept**
        // commitment the block is put back — the offset is counted over the groups a person can
        // see, `design.md` § *Where the block is put*. Neither lookup can miss: the guard above
        // ruled out `offset == sourceGroupIndex` and `offset == sourceGroupIndex + 1`, so
        // `targetCategory` is never `normalizedCategory`, and `remaining` still holds every
        // commitment under it — kept and stopped alike — with at least one kept, because
        // being in `categorisedOrder` is exactly what having one means. After the last, the block
        // goes behind the whole run of the last commitment whose newest era is under the target.
        let targetCategory =
            offset == categorisedOrder.count ? categorisedOrder.last! : categorisedOrder[offset]

        if offset == categorisedOrder.count {
            var seenInRemaining: Set<Commitment.Identity> = []
            var lastNewestUnderTarget: Commitment.Identity?
            for entry in remaining where seenInRemaining.insert(entry.commitment.identity).inserted
            {
                if entry.category == targetCategory {
                    lastNewestUnderTarget = entry.commitment.identity
                }
            }
            let endOfRun = remaining.lastIndex(where: {
                $0.commitment.identity == lastNewestUnderTarget!
            })!
            remaining.insert(contentsOf: moving, at: endOfRun + 1)
        } else {
            let firstKeptUnderTarget = remaining.firstIndex(where: {
                $0.category == targetCategory && $0.keptUntil == nil
            })!
            remaining.insert(contentsOf: moving, at: firstKeptUnderTarget)
        }

        entries = remaining
        return true
    }

    /// Changes `era` for `changed`, in the place `era` held, under `category` — or under none
    /// where `category` is `nil` or holds nothing but blank space — and answers `true`. The day
    /// `era` was kept until and the state of its commitment are left exactly as they were, and
    /// nothing else this roster holds moves; asked to change `era` for a value alike to it in
    /// every part, this roster is left exactly as it was but for the category offered, and still
    /// answers `true` — no branch of its own, because that case already satisfies every guard
    /// below and takes the same path. Answers `false` and changes nothing when this roster does
    /// not hold `era` at all — matched on its identity, its schedule, its day kept from and its
    /// kind, because two eras of one commitment share an identity `==` alone cannot tell apart —
    /// or when `changed` does not carry `era`'s identity, its name, or the sort of its kind.
    /// `openspec/changes/give-a-commitment-an-identity/specs/commitment/spec.md` § *A roster
    /// changes an era of a commitment it holds for another of that commitment*.
    @discardableResult
    public mutating func change(
        _ era: Commitment, to changed: Commitment, under category: String?
    ) -> Bool {
        guard
            let index = entries.firstIndex(where: {
                $0.commitment.identity == era.identity && $0.commitment.schedule == era.schedule
                    && $0.commitment.keptFrom == era.keptFrom && $0.commitment.kind == era.kind
            })
        else {
            return false
        }

        guard changed.identity == era.identity, changed.name == era.name,
            changed.kind.isOfTheSameSort(as: era.kind)
        else {
            return false
        }

        entries[index] = Entry(
            commitment: Commitment(
                changed, shifts: entries[index].commitment.shifts,
                keepings: entries[index].commitment.keepings),
            keptUntil: entries[index].keptUntil,
            category: Self.normalized(category), usualAmounts: entries[index].usualAmounts)
        return true
    }

    /// Shifts the due day of `commitment` on `day` to `other`, writing it on every era of the
    /// commitment, and answers `true`. Refuses, answering `false` and changing nothing, wherever
    /// `other` is not a free day of `day`: on a weekday set or a day of the month, one of the week
    /// of the day it came from or between that day's due days either side as the schedule alone has
    /// them; on every N days, one between the due days either side of it. `design.md` § *The seam*.
    @discardableResult
    public mutating func shift(
        _ commitment: Commitment, from day: CalendarDate, to other: CalendarDate
    ) -> Bool {
        let eras = entries.filter { $0.commitment.identity == commitment.identity }
        // A day days away over the commitment hide is neither a due day nor a free day, and an
        // every-N-days era is counted again from the day after them: the era holding `day` is
        // read as days away leave it, `design.md` § *The model: days away are a mask*.
        guard let newest = eras.first, let holding = eras.first(where: { $0.holds(day) }),
            let read = read(holding, on: day, recordedIn: nil)
        else {
            return false
        }
        let holder = Entry(
            commitment: read, keptUntil: holding.keptUntil, category: holding.category,
            usualAmounts: holding.usualAmounts)
        switch holder.commitment.schedule {
        case .weekdays, .dayOfMonth:
            break
        case .everyNDays(let interval, from: _):
            return shiftEveryNDays(
                commitment, from: day, to: other, interval: interval.days, newest: newest,
                holder: holder)
        case .weeklyQuota:
            return false
        }
        guard other != day, holder.commitment.isDue(on: day) else {
            return false
        }

        // A day a shift put a due day on is judged from the day it came from, by the era holding
        // that day: `design.md` § *A shift is judged from the day it came from*.
        var shifts = newest.commitment.shifts
        let cameFrom = shifts.first { $0.value == day }?.key
        let origin = cameFrom ?? day
        guard let originEra = eras.first(where: { $0.holds(origin) }) else {
            return false
        }
        switch originEra.commitment.schedule {
        case .weekdays, .dayOfMonth:
            break
        case .everyNDays, .weeklyQuota:
            return false
        }
        if let cameFrom {
            shifts[cameFrom] = nil
            guard other == cameFrom else {
                guard Self.reaches(other, from: cameFrom, by: originEra.commitment.schedule),
                    originEra.isFree(other, shifts: shifts), !hides(commitment.identity, on: other)
                else {
                    return false
                }
                shifts[cameFrom] = other
                writeShifts(shifts, on: commitment)
                return true
            }
            // The day it came from is free only where an era holding it is due on it by its schedule.
            guard !hides(commitment.identity, on: cameFrom),
                eras.contains(where: { $0.holds(cameFrom) && $0.commitment.schedule.isDue(on: cameFrom) })
            else {
                return false
            }
            writeShifts(shifts, on: commitment)
            return true
        }

        guard Self.reaches(other, from: day, by: originEra.commitment.schedule),
            originEra.isFree(other, shifts: shifts), !hides(commitment.identity, on: other)
        else {
            return false
        }
        shifts[day] = other
        writeShifts(shifts, on: commitment)
        return true
    }

    /// Makes the shift keeping `commitment`'s waiting day on `today` makes, from the day waiting
    /// onto `today` and marked as a keeping's, and answers `true`. A shift that put the due day
    /// there stands as it was. Refuses, answering `false` and changing nothing, where no day of
    /// it waits on `today`. ADR-1070.
    mutating func keepWaitingDay(
        of commitment: Commitment, on today: CalendarDate, recordedIn history: History
    ) -> Bool {
        guard let day = waitingDay(of: commitment, on: today, recordedIn: history),
            let newest = eras(of: commitment).first
        else {
            return false
        }
        let kept = newest.keeping(day, on: today)
        writeShifts(kept.shifts, on: commitment, keeping: day)
        return true
    }

    /// Takes back the shift a keeping made of `commitment` onto `day`, a day `history` holds no
    /// record of it on, and answers `true`. Where something stands after the day it came from, the
    /// shift stays and is a person's from then on. Refuses, answering `false` and changing
    /// nothing, where `day` holds a record or no keeping put a due day there. ADR-1070.
    mutating func takeBackKeeping(
        of commitment: Commitment, on day: CalendarDate, recordedIn history: History
    ) -> Bool {
        guard !history.holdsRecord(of: commitment, on: day), let newest = eras(of: commitment).first,
            let from = newest.keepings.first(where: { newest.shifts[$0] == day })
        else {
            return false
        }
        var shifts = newest.shifts
        if standsAfter(from, through: from, of: commitment, recordedIn: history) {
            writeShifts(shifts, on: commitment, dropping: from)
        } else {
            shifts[from] = nil
            writeShifts(shifts, on: commitment)
        }
        return true
    }

    /// Whether `other` lies in the Monday-to-Sunday week of `origin`, or strictly between the due
    /// days either side of it as `schedule` alone has them — never as a shift left them.
    /// `design.md` § *A shift is judged from the day it came from*.
    private static func reaches(
        _ other: CalendarDate, from origin: CalendarDate, by schedule: Schedule
    ) -> Bool {
        guard WeekQuota.monday(of: other) != WeekQuota.monday(of: origin) else {
            return true
        }
        // Two months is more than a weekday set or a day of the month ever leaves between two due days.
        let widest = 62
        func dueDay(_ step: Int) -> CalendarDate? {
            for apart in 1...widest {
                if let candidate = origin.adding(days: step * apart), schedule.isDue(on: candidate) {
                    return candidate
                }
            }
            return nil
        }
        guard let before = dueDay(-1), let after = dueDay(1) else {
            return false
        }
        return before.days(until: other) > 0 && other.days(until: after) > 0
    }

    /// `shift(_:from:to:)` where the era holding `day` runs every N days: `other` must be a free
    /// day between the due days either side of `day`. `design.md` § *Where each bound is judged*.
    private mutating func shiftEveryNDays(
        _ commitment: Commitment, from day: CalendarDate, to other: CalendarDate, interval: Int,
        newest: Entry, holder: Entry
    ) -> Bool {
        guard holder.commitment.isDue(on: day), other != day, holder.holds(other),
            !hides(commitment.identity, on: other)
        else {
            return false
        }

        // A day a shift put a due day on is shifted as the day it came from would be without that
        // shift: its bounds are that day's, and shifted to that day it leaves no shift.
        var shifts = newest.commitment.shifts
        let cameFrom = shifts.first { $0.value == day }?.key
        let anchor = cameFrom ?? day
        if let cameFrom {
            shifts[cameFrom] = nil
        }

        let bar = day.days(until: anchor) > 0 ? anchor : day
        let laterShift = shifts.contains { bar.days(until: $0.key) > 0 || bar.days(until: $0.value) > 0 }
        let laterEra = entries.contains {
            $0.commitment.identity == commitment.identity && bar.days(until: $0.commitment.keptFrom) > 0
        }
        guard !laterShift, !laterEra else {
            return false
        }

        if other != anchor {
            // Asked only what is due, which no mark changes.
            let without = Commitment(holder.commitment, shifts: shifts, keepings: [])
            // The first due day of a count begun again after days away is the next due day after
            // the last one before them, however near: a free day lies before it. `design.md` §
            // *Shift bounds around days away*.
            let nextRestart = mask(over: commitment.identity).stretches
                .compactMap { $0.last.adding(days: 1) }
                .filter { anchor.days(until: $0) > 0 && holder.holds($0) }
                .min { $0.days(until: $1) > 0 }
            guard anchor.days(until: other) > -interval, anchor.days(until: other) < interval,
                nextRestart.map({ other.days(until: $0) > 0 }) ?? true,
                !without.isDue(on: other), shifts[other] == nil
            else {
                return false
            }
            shifts[anchor] = other
        }
        writeShifts(shifts, on: commitment)
        return true
    }

    /// Writes `shifts` on every era of `commitment`, leaving everything else about each exactly as
    /// it was. A shift left as it was stays a keeping's where it was one; a shift made or moved
    /// is a person's, but the one from `keeping`, which a keeping made, and so is the one from
    /// `dropping`.
    private mutating func writeShifts(
        _ shifts: [CalendarDate: CalendarDate], on commitment: Commitment,
        keeping: CalendarDate? = nil, dropping: CalendarDate? = nil
    ) {
        for index in entries.indices
        where entries[index].commitment.identity == commitment.identity {
            entries[index] = Entry(
                commitment: Commitment(
                    entries[index].commitment, shifts: shifts,
                    keepings: entries[index].commitment.keepings.filter {
                        $0 != dropping && shifts[$0] == entries[index].commitment.shifts[$0]
                    }.union(keeping.map { [$0] } ?? [])),
                keptUntil: entries[index].keptUntil, category: entries[index].category,
                usualAmounts: entries[index].usualAmounts)
        }
    }

    /// The commitments this roster had not stopped keeping on `date`, in the order it holds
    /// them. It applies no other rule: a commitment's own day it is kept from and its
    /// schedule are the commitment's answer, not the roster's. A deleted commitment holds no
    /// entry at all, so it never answers on any date without a clause of its own.
    public func commitments(on date: CalendarDate) -> [Commitment] {
        entries.compactMap { entry in
            guard let keptUntil = entry.keptUntil else {
                return entry.commitment
            }

            return date.days(until: keptUntil) >= 0 ? entry.commitment : nil
        }
    }
}
