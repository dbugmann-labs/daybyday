import Foundation

public struct Commitment: Sendable {
    /// What makes two commitments the same commitment, given once when a commitment is first
    /// formed and never derived from, or changed by, anything else about it. Never shown to a
    /// person. `openspec/changes/give-a-commitment-an-identity/design.md` § *The seam*.
    public struct Identity: Hashable, Sendable {
        private let value: UUID

        fileprivate init() {
            value = UUID()
        }

        /// The identity of the entry at `index` of `content`, a roster kept before a commitment
        /// had one: the same content answers the same identity to every store, screen and launch,
        /// which two screens open at once need, the fold being made again at every read and
        /// writing nothing. FNV-1a over 128 bits, spelled out since the kit also builds where
        /// there is no CryptoKit. Marked as a UUID of version 8, so it is never one `init()`
        /// gives, those being of version 4.
        init(derivedFrom content: Data, at index: Int) {
            var high: UInt64 = 0x6c62_272e_07bb_0142
            var low: UInt64 = 0x62b8_2175_6295_c58d
            func take(_ byte: UInt8) {
                low ^= UInt64(byte)
                // Times the FNV prime, 2^88 + 0x13B, modulo 2^128.
                let product = low.multipliedFullWidth(by: 0x13B)
                high = high &* 0x13B &+ product.high &+ (low &<< 24)
                low = product.low
            }
            content.forEach(take)
            withUnsafeBytes(of: UInt64(index).bigEndian) { $0.forEach(take) }

            high = high & ~0xf000 | 0x8000
            low = low & ~(0b11 << 62) | (0b10 << 62)
            var bytes = UUID().uuid
            withUnsafeMutableBytes(of: &bytes) {
                $0.storeBytes(of: high.bigEndian, toByteOffset: 0, as: UInt64.self)
                $0.storeBytes(of: low.bigEndian, toByteOffset: 8, as: UInt64.self)
            }
            value = UUID(uuid: bytes)
        }

        /// Reconstructs the identity `uuidString` names — `nil` where it does not read as a
        /// UUID. Package-internal: `CommitmentRecord.commitment()` is the one caller, reading a
        /// stored identity back exactly rather than minting a new one. `design.md` § *The form on
        /// disk*.
        init?(_ uuidString: String) {
            guard let value = UUID(uuidString: uuidString) else {
                return nil
            }
            self.value = value
        }

        /// This identity, written as its UUID string — the one way it is ever put on disk.
        /// Package-internal, on the same footing as `init?(_:)`.
        var uuidString: String { value.uuidString }
    }

    /// An amount a total commitment offers to add in one tap, with the name a person gave it or
    /// none. `openspec/changes/add-usual-amounts/design.md` § *The seam*.
    public struct UsualAmount: Hashable, Sendable {
        public let amount: Decimal
        public let name: String?

        public init?(_ amount: Decimal, named name: String?) {
            guard amount > 0 else {
                return nil
            }

            self.amount = amount
            self.name = name.flatMap { Blank.saysNothing($0) ? nil : $0 }
        }
    }

    public let identity: Identity
    public let name: String
    let schedule: Schedule
    let keptFrom: CalendarDate
    public let kind: Kind

    /// The shifts made of this commitment's due days, each from the day a shift took a due day
    /// from to the day it is on, written alike on every era of it. Empty where none has been made.
    /// Equality ignores it, as it ignores every part but the identity; nothing may decide to
    /// write, redraw or carry by comparing two commitments. `docs/adr/1066-a-shift-is-part-of-
    /// the-commitment.md`.
    let shifts: [CalendarDate: CalendarDate]

    /// The days the shifts a keeping made took a due day from: the keys of `shifts` whose shift
    /// a keeping made rather than a person, written alike on every era. `docs/adr/1070-a-waiting-
    /// day-is-worked-out-and-keeping-it-is-a-marked-shift.md`.
    let keepings: Set<CalendarDate>

    public init?(name: String, schedule: Schedule, keptFrom: CalendarDate, kind: Kind = .tick) {
        guard !Blank.saysNothing(name) else {
            return nil
        }

        self.identity = Identity()
        self.name = name
        self.schedule = schedule
        self.keptFrom = keptFrom
        self.kind = kind
        self.shifts = [:]
        self.keepings = []
    }

    /// Forms a further era of `of` — the same commitment, carrying its identity and its name,
    /// on a different schedule, day kept from and kind. `openspec/changes/
    /// give-a-commitment-an-identity/design.md` § *Equality is the identity, and an era is an
    /// entry*.
    public init?(era of: Commitment, schedule: Schedule, keptFrom: CalendarDate, kind: Kind) {
        self.identity = of.identity
        self.name = of.name
        self.schedule = schedule
        self.keptFrom = keptFrom
        self.kind = kind
        self.shifts = of.shifts
        self.keepings = of.keepings
    }

    /// Re-forms a commitment carrying `identity` already given, rather than minting a new one —
    /// for a store reading one back exactly as it was written. Package-internal:
    /// `CommitmentRecord.commitment()` is the one caller. `design.md` § *The form on disk*.
    init?(
        identity: Identity, name: String, schedule: Schedule, keptFrom: CalendarDate, kind: Kind,
        shifts: [CalendarDate: CalendarDate] = [:], keepings: Set<CalendarDate> = []
    ) {
        guard !Blank.saysNothing(name) else {
            return nil
        }

        self.identity = identity
        self.name = name
        self.schedule = schedule
        self.keptFrom = keptFrom
        self.kind = kind
        self.shifts = shifts
        self.keepings = keepings
    }

    /// Forms `of`, renamed to `name` — the same identity, schedule, day kept from and kind.
    /// Package-internal: `Roster.rename(_:to:)` is the one caller, writing a new name across
    /// every era without disturbing anything else about it.
    init(renaming of: Commitment, to name: String) {
        self.identity = of.identity
        self.name = name
        self.schedule = of.schedule
        self.keptFrom = of.keptFrom
        self.kind = of.kind
        self.shifts = of.shifts
        self.keepings = of.keepings
    }

    /// Forms `of` carrying `shifts`, those of `keepings` among them a keeping's, in place of the
    /// ones it carries — every other part as it was.
    /// Package-internal: `Roster.shift(_:from:to:)` writes a shift on every era of an identity
    /// through it, and a reader gives a stored commitment the shifts its document keeps.
    init(_ of: Commitment, shifts: [CalendarDate: CalendarDate], keepings: Set<CalendarDate> = []) {
        self.identity = of.identity
        self.name = of.name
        self.schedule = of.schedule
        self.keptFrom = of.keptFrom
        self.kind = of.kind
        self.shifts = shifts
        self.keepings = keepings
    }

    /// This era with the shift a keeping makes of `day`'s due day onto `today`, standing beside
    /// every shift it carries. ADR-1070.
    func keeping(_ day: CalendarDate, on today: CalendarDate) -> Commitment {
        var shifts = self.shifts
        shifts[day] = today
        return Commitment(self, shifts: shifts, keepings: keepings.union([day]))
    }

    /// Whether a shift took a due day of this era's commitment from `date`, a day it is kept from.
    func tookDueDay(from date: CalendarDate) -> Bool {
        keptFrom.days(until: date) >= 0 && shiftTook(date)
    }

    /// Whether a shift leaves `date` without its due day: one leads from it, unless it leads to a
    /// day that leads back and `date` is the later of the two. ADR-1070.
    private func shiftTook(_ date: CalendarDate) -> Bool {
        guard let other = shifts[date] else {
            return false
        }
        return !(shifts[other] == date && other.days(until: date) > 0)
    }

    /// The shift an every-N-days count running on to `asked` runs on from: the latest that put a
    /// due day on a day before `asked`, where that day is on or after the earlier of the
    /// schedule's start date and the day this era is kept from, and so is the day the shift took
    /// the due day from or, another shift having put it there, the day that one took it from.
    /// `nil` where the schedule is not every N days or no shift qualifies.
    func shiftItsCountRunsOn(askedAbout asked: CalendarDate) -> (key: CalendarDate, value: CalendarDate)? {
        guard case .everyNDays(_, from: let start) = schedule else {
            return nil
        }
        let earliest = start.days(until: keptFrom) > 0 ? start : keptFrom
        func ofTheCount(_ date: CalendarDate) -> Bool {
            earliest.days(until: date) >= 0
        }
        return shifts
            .filter { shift in
                ofTheCount(shift.value) && shift.value.days(until: asked) > 0
                    && (ofTheCount(shift.key)
                        || shifts.contains { $0.value == shift.key && ofTheCount($0.key) })
            }
            .max { $0.value.days(until: $1.value) > 0 }
            .map { (key: $0.key, value: $0.value) }
    }

    /// Where a shift moved a due day that `date` is one end of: the day a shift took that due day
    /// to, or the day the due day on `date` came from. A day landed on and left again says where
    /// it went alone. The one rule a day view's row and a look-back's read-out both ask.
    enum DueDayMove: Hashable, Sendable {
        case cameFrom(CalendarDate)
        case wentTo(CalendarDate)

        /// The move in words: "to Wed 16 Dec", "from Tue 15 Dec".
        var inWords: String {
            switch self {
            case .cameFrom(let day): "from \(DayTitle.shiftedDayInWords(day))"
            case .wentTo(let day): "to \(DayTitle.shiftedDayInWords(day))"
            }
        }
    }

    func dueDayMove(on date: CalendarDate) -> DueDayMove? {
        if tookDueDay(from: date) {
            return .wentTo(shifts[date]!)
        }
        return shifts.first { $0.value == date }.map { .cameFrom($0.key) }
    }

    /// Which way a shift took the due day on `date`, `nil` where none took one from it.
    func dueDayWent(on date: CalendarDate) -> ShiftDirection? {
        guard case .wentTo(let other) = dueDayMove(on: date) else {
            return nil
        }
        return date.days(until: other) > 0 ? .later : .earlier
    }

    public func isDue(on date: CalendarDate) -> Bool {
        guard keptFrom.days(until: date) >= 0 else {
            return false
        }

        if shiftTook(date) {
            return false
        }
        if shifts.values.contains(date) {
            return true
        }

        if case .everyNDays(let interval, from: _) = schedule,
            let counted = shiftItsCountRunsOn(askedAbout: date)
        {
            return counted.value.days(until: date) % interval.days == 0
        }

        return schedule.isDue(on: date)
    }

    /// The rhythm this commitment runs on, in words. See
    /// `docs/adr/1034-a-schedule-says-its-rhythm-in-words.md`.
    public var rhythmInWords: String { schedule.inWords }
}

extension Commitment: Hashable {
    /// Two commitments are the same commitment exactly when their identities are the same,
    /// whatever their names, schedules, days kept from and kinds — `openspec/changes/
    /// give-a-commitment-an-identity/specs/commitment/spec.md` § *A commitment is an identity, a
    /// name, a schedule, the day it is kept from and the kind its days take*.
    public static func == (lhs: Commitment, rhs: Commitment) -> Bool {
        lhs.identity == rhs.identity
    }

    public func hash(into hasher: inout Hasher) {
        hasher.combine(identity)
    }
}
