import Foundation

/// The wire shape of a `Commitment`, shared byte-for-byte by `RecordDocument` and
/// `RosterDocument`: both keep a commitment the same way, so a fifth `Schedule` case is one
/// compile error in this one exhaustive `switch` rather than two. `design.md` § *The form on
/// disk* fixes the shape below by hand, in the record's own words, rather than deriving `Codable`
/// on the engine types: the file's shape is a contract independent of how `Schedule` and
/// `Commitment` happen to be laid out in Swift.
/// `Hashable`, and `public`, so `RosterStore.fold` — `design.md` § *The seam* — can key a
/// dictionary by it whole, wire shape and all, without asking `Commitment` or any engine type to
/// carry the pre-identity form. Its own members stay unelevated: a caller outside this package
/// reads one back only as an opaque, comparable key, never by field.
public struct CommitmentRecord: Codable, Hashable {
    var name: String
    var keptFrom: DateRecord
    var schedule: ScheduleRecord
    var kind: KindRecord?
    /// The identity this commitment was given, written as its UUID string — present exactly at
    /// forms at or after `RosterDocument.identityIntroducedInVersion` and
    /// `RecordDocument.identityIntroducedInVersion`, and absent entirely at every form before,
    /// on the same footing as `RosterEntryRecord.category`. `identityKeyPresent` tells that apart
    /// from a key that was present but empty, which this app never writes.
    var identity: String?
    var identityKeyPresent: Bool
    /// The day a shift took a due day from, kept beside a record on the day that shift put a due
    /// day on — present only in a record store, only at forms at or after
    /// `RecordDocument.shiftsIntroducedInVersion`, and only beside such a record. A roster keeps
    /// its shifts on the entry instead (`RosterEntryRecord.shifts`), and `bare` leaves this out.
    var shiftedFrom: DateRecord?
    /// The day that same shift put the due day on, kept beside a record of an every-N-days
    /// commitment on a later day its count runs on to from that day — the record on the landing
    /// itself needs only `shiftedFrom`. Present only at forms at or after
    /// `RecordDocument.shiftedToIntroducedInVersion`, and `bare` leaves it out.
    var shiftedTo: DateRecord?

    private enum CodingKeys: String, CodingKey {
        case name, keptFrom, schedule, kind, identity, shiftedFrom, shiftedTo
    }

    init(_ commitment: Commitment) {
        name = commitment.name
        keptFrom = DateRecord(commitment.keptFrom)
        schedule = ScheduleRecord(commitment.schedule)
        kind = KindRecord(commitment.kind)
        identity = commitment.identity.uuidString
        identityKeyPresent = true
        shiftedFrom = nil
        shiftedTo = nil
    }

    /// `commitment` as a record made on `date` keeps it: whole, and beside it the day the shift
    /// that put a due day on `date` took it from — nothing where no shift did — or, on a later day
    /// of an every-N-days count that runs on from a shift, both days of that shift; no other
    /// shift. Where the commitment is every N days and that shift's two days are N or more apart,
    /// no shift, and the schedule starting on the day the shift put the due day on. `design.md` §
    /// *A record is read whatever its commitment was changed to*.
    init(_ commitment: Commitment, recordedOn date: CalendarDate) {
        self.init(commitment)
        let landed = commitment.shifts.first { $0.value == date }
        guard let shift = landed ?? commitment.shiftItsCountRunsOn(askedAbout: date) else {
            return
        }
        if case .everyNDays(let interval, from: _) = commitment.schedule,
            abs(shift.key.days(until: shift.value)) >= interval.days
        {
            schedule = ScheduleRecord(.everyNDays(interval, from: shift.value))
            return
        }
        shiftedFrom = DateRecord(shift.key)
        if landed == nil {
            shiftedTo = DateRecord(shift.value)
        }
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        keptFrom = try container.decode(DateRecord.self, forKey: .keptFrom)
        schedule = try container.decode(ScheduleRecord.self, forKey: .schedule)
        kind = try container.decodeIfPresent(KindRecord.self, forKey: .kind)
        identityKeyPresent = container.contains(.identity)
        identity = try container.decodeIfPresent(String.self, forKey: .identity)
        shiftedFrom = try container.decodeIfPresent(DateRecord.self, forKey: .shiftedFrom)
        shiftedTo = try container.decodeIfPresent(DateRecord.self, forKey: .shiftedTo)
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encode(keptFrom, forKey: .keptFrom)
        try container.encode(schedule, forKey: .schedule)
        try container.encodeIfPresent(kind, forKey: .kind)
        try container.encodeIfPresent(identity, forKey: .identity)
        try container.encodeIfPresent(shiftedFrom, forKey: .shiftedFrom)
        try container.encodeIfPresent(shiftedTo, forKey: .shiftedTo)
    }

    /// `commitment`'s name, schedule, day kept from and kind alone, carrying no identity at all —
    /// exactly the shape a roster's pre-identity entries decode as. The one way `History.settle(_:)`
    /// looks a record's commitment up in a fold, which is keyed by exactly that shape.
    static func bare(_ commitment: Commitment) -> CommitmentRecord {
        var record = CommitmentRecord(commitment)
        record.identity = nil
        record.identityKeyPresent = false
        record.shiftedFrom = nil
        record.shiftedTo = nil
        return record
    }

    /// `kind` decoded as `nil` — the form written before a commitment carried a kind — means the
    /// tick kind, per `design.md` § *The form on disk*. `identity` decoded as `nil` — the form
    /// written before a commitment carried one — mints a fresh identity, exactly as forming a
    /// commitment for the first time does, which is a record's alone: a roster's fold gives an
    /// entry its identity before asking. `identity` present but not a UUID refuses the whole
    /// record, as an unreadable `schedule` or `keptFrom` already does.
    func commitment(
        shifts: [CalendarDate: CalendarDate] = [:], keepings: Set<CalendarDate> = []
    ) -> Commitment? {
        guard let schedule = schedule.schedule(), let keptFrom = keptFrom.calendarDate() else {
            return nil
        }

        let resolvedKind: Commitment.Kind
        if let kind {
            guard let decoded = kind.kind() else {
                return nil
            }
            resolvedKind = decoded
        } else {
            resolvedKind = .tick
        }

        guard let identity else {
            return Commitment(name: name, schedule: schedule, keptFrom: keptFrom, kind: resolvedKind)
        }
        guard let identity = Commitment.Identity(identity) else {
            return nil
        }
        return Commitment(
            identity: identity, name: name, schedule: schedule, keptFrom: keptFrom,
            kind: resolvedKind, shifts: shifts, keepings: keepings)
    }

    /// The commitment of a record made on `date`, carrying the shift kept beside it — `nil` where
    /// the commitment will not form, or where that shift landed after `date`. Where the one shift
    /// kept cannot carry an every-N-days count on to `date`, the commitment carries the shift back
    /// beside it, if the count then runs on from the day the kept shift landed and makes `date`
    /// due. Whether `date` is due is the record's to ask, and it is not where the kept shift alone
    /// took its due day from it. How far apart an every-N-days shift's two days lie is judged
    /// where a record is made and never here: a later change of rhythm moves that bound. Every
    /// other rule is the commitment's own, asked again of whatever forms from it.
    func commitment(recordedOn date: CalendarDate) -> Commitment? {
        guard let shiftedFrom else {
            return shiftedTo == nil ? commitment() : nil
        }
        guard let from = shiftedFrom.calendarDate() else {
            return nil
        }
        if case .everyNDays(let interval, from: _)? = schedule.schedule() {
            let landing: CalendarDate
            if let shiftedTo {
                guard let to = shiftedTo.calendarDate() else {
                    return nil
                }
                landing = to
            } else {
                landing = date
            }
            guard from != landing, landing.days(until: date) >= 0 else {
                return nil
            }
            let kept = commitment(shifts: [from: landing])
            // The one shift kept cannot say its count runs where it left a day before this count:
            // another shift, not kept here, had brought it there. The shift back stands for that
            // one, so that the count runs on from the landing and both days are written again.
            if kept?.shiftItsCountRunsOn(askedAbout: date) == nil,
                let paired = commitment(shifts: [from: landing, landing: from]),
                paired.shiftItsCountRunsOn(askedAbout: date)?.value == landing,
                paired.isDue(on: date)
            {
                return paired
            }
            return kept
        }
        guard shiftedTo == nil, from != date else {
            return nil
        }
        return commitment(shifts: [from: date])
    }
}

struct DateRecord: Codable, Equatable, Hashable, Comparable {
    var year: Int
    var month: Int
    var day: Int

    init(_ date: CalendarDate) {
        year = date.year
        month = date.month
        day = date.day
    }

    func calendarDate() -> CalendarDate? {
        CalendarDate(year: year, month: month, day: day)
    }

    static func < (lhs: DateRecord, rhs: DateRecord) -> Bool {
        if lhs.year != rhs.year {
            return lhs.year < rhs.year
        }
        if lhs.month != rhs.month {
            return lhs.month < rhs.month
        }
        return lhs.day < rhs.day
    }
}

/// One of the four shapes `Schedule` has. The conversion from `Schedule` is an exhaustive `switch`,
/// so a fifth case is a compile error here rather than a silent gap — `design.md` § *A fifth
/// schedule shape* names this on purpose.
enum ScheduleRecord: Codable, Equatable, Hashable, Comparable {
    case weekdays([String])
    case dayOfMonth(Int)
    case everyNDays(Int, from: DateRecord)
    case timesPerWeek(Int)

    private enum CodingKeys: String, CodingKey {
        case weekdays, dayOfMonth, everyNDays, from, timesPerWeek
    }

    /// Monday first, so that two equal sets of weekdays write equal text regardless of `Set`'s own
    /// iteration order — `design.md` § *The form on disk*.
    private static let weekOrder: [Weekday] = [
        .monday, .tuesday, .wednesday, .thursday, .friday, .saturday, .sunday,
    ]

    /// The one wire name per weekday. `weekday(named:)` is this table's inverse, built from it, so
    /// the two directions cannot disagree the way two hand-written `switch`es could.
    private static let wireNames: [Weekday: String] = [
        .monday: "monday",
        .tuesday: "tuesday",
        .wednesday: "wednesday",
        .thursday: "thursday",
        .friday: "friday",
        .saturday: "saturday",
        .sunday: "sunday",
    ]

    private static let weekdaysByWireName: [String: Weekday] = Dictionary(
        uniqueKeysWithValues: wireNames.map { ($0.value, $0.key) })

    private static func name(for weekday: Weekday) -> String {
        wireNames[weekday]!
    }

    private static func weekday(named name: String) -> Weekday? {
        weekdaysByWireName[name]
    }

    init(_ schedule: Schedule) {
        switch schedule {
        case .weekdays(let weekdays):
            let ordered = Self.weekOrder.filter { weekdays.contains($0) }.map(Self.name(for:))
            self = .weekdays(ordered)
        case .dayOfMonth(let dayOfMonth):
            self = .dayOfMonth(dayOfMonth.day)
        case .everyNDays(let interval, from: let start):
            self = .everyNDays(interval.days, from: DateRecord(start))
        case .weeklyQuota(let quota):
            self = .timesPerWeek(quota.timesPerWeek)
        }
    }

    func schedule() -> Schedule? {
        switch self {
        case .weekdays(let names):
            var weekdays = Set<Weekday>()
            for name in names {
                guard let weekday = Self.weekday(named: name) else {
                    return nil
                }
                weekdays.insert(weekday)
            }
            return .weekdays(weekdays)
        case .dayOfMonth(let day):
            guard let dayOfMonth = DayOfMonth(day: day) else {
                return nil
            }
            return .dayOfMonth(dayOfMonth)
        case .everyNDays(let days, from: let start):
            guard let interval = DayInterval(days: days), let start = start.calendarDate() else {
                return nil
            }
            return .everyNDays(interval, from: start)
        case .timesPerWeek(let timesPerWeek):
            guard let quota = WeeklyQuota(timesPerWeek: timesPerWeek) else {
                return nil
            }
            return .weeklyQuota(quota)
        }
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        if let weekdays = try container.decodeIfPresent([String].self, forKey: .weekdays) {
            self = .weekdays(weekdays)
        } else if let dayOfMonth = try container.decodeIfPresent(Int.self, forKey: .dayOfMonth) {
            self = .dayOfMonth(dayOfMonth)
        } else if let everyNDays = try container.decodeIfPresent(Int.self, forKey: .everyNDays) {
            let from = try container.decode(DateRecord.self, forKey: .from)
            self = .everyNDays(everyNDays, from: from)
        } else if let timesPerWeek = try container.decodeIfPresent(Int.self, forKey: .timesPerWeek) {
            self = .timesPerWeek(timesPerWeek)
        } else {
            throw DecodingError.dataCorrupted(
                DecodingError.Context(
                    codingPath: container.codingPath,
                    debugDescription: "no recognised schedule shape"))
        }
    }

    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        switch self {
        case .weekdays(let names):
            try container.encode(names, forKey: .weekdays)
        case .dayOfMonth(let day):
            try container.encode(day, forKey: .dayOfMonth)
        case .everyNDays(let days, from: let start):
            try container.encode(days, forKey: .everyNDays)
            try container.encode(start, forKey: .from)
        case .timesPerWeek(let timesPerWeek):
            try container.encode(timesPerWeek, forKey: .timesPerWeek)
        }
    }

    /// Orders every shape against every other, case first then payload, so `RecordDocument` has a
    /// tiebreaker for two ticks alike in commitment name, kept-from day and date but not schedule.
    static func < (lhs: ScheduleRecord, rhs: ScheduleRecord) -> Bool {
        lhs.sortKey < rhs.sortKey
    }

    private var sortKey: String {
        switch self {
        case .weekdays(let names):
            return "0:" + names.joined(separator: ",")
        case .dayOfMonth(let day):
            return "1:\(day)"
        case .everyNDays(let days, from: let start):
            return "2:\(days):\(start.year)-\(start.month)-\(start.day)"
        case .timesPerWeek(let timesPerWeek):
            return "3:\(timesPerWeek)"
        }
    }
}

/// One of the four shapes `Commitment.Kind` has. `design.md` § *The form on disk* fixes the wire
/// shape: one key per case, and the key's value is that case's payload — an empty object for a
/// kind that carries nothing, so a fifth kind with parameters would not have to break the shape.
/// The conversion from `Commitment.Kind` is an exhaustive `switch`, so a fifth kind is a compile
/// error here, exactly as `ScheduleRecord`'s is. `KindRecord` needs no `Comparable`: `RecordDocument`
/// sorts by kind as its final tiebreaker for two numbers alike in every earlier field, but reaches
/// into these cases with its own `switch` (`kindSortKey(_:)`) rather than asking this type to
/// compare itself.
enum KindRecord: Codable, Hashable {
    case tick
    case number(range: RangeRecord?)
    case note
    case total(target: Decimal)

    private enum CodingKeys: String, CodingKey {
        case tick, number, note, total
    }

    private enum EmptyKeys: CodingKey {}

    private enum RangeKeys: String, CodingKey {
        case lowest, highest
    }

    private enum TotalKeys: String, CodingKey {
        case target
    }

    init(_ kind: Commitment.Kind) {
        switch kind {
        case .tick:
            self = .tick
        case .number(let range):
            self = .number(range: range.map(RangeRecord.init))
        case .note:
            self = .note
        case .total(let target):
            self = .total(target: target.amount)
        }
    }

    func kind() -> Commitment.Kind? {
        switch self {
        case .tick:
            return .tick
        case .number(let range):
            guard let range else {
                return .number(range: nil)
            }
            guard let range = range.range() else {
                return nil
            }
            return .number(range: range)
        case .note:
            return .note
        case .total(let target):
            guard let target = Commitment.Target(target) else {
                return nil
            }
            return .total(target: target)
        }
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        if container.contains(.tick) {
            self = .tick
        } else if container.contains(.number) {
            let payload = try container.nestedContainer(keyedBy: RangeKeys.self, forKey: .number)
            let lowest = try payload.decodeIfPresent(Decimal.self, forKey: .lowest)
            let highest = try payload.decodeIfPresent(Decimal.self, forKey: .highest)
            switch (lowest, highest) {
            case (nil, nil):
                self = .number(range: nil)
            case (let lowest?, let highest?):
                self = .number(range: RangeRecord(lowest: lowest, highest: highest))
            default:
                throw DecodingError.dataCorrupted(
                    DecodingError.Context(
                        codingPath: payload.codingPath,
                        debugDescription: "a range is both ends or neither"))
            }
        } else if container.contains(.note) {
            self = .note
        } else if container.contains(.total) {
            let payload = try container.nestedContainer(keyedBy: TotalKeys.self, forKey: .total)
            let target = try payload.decode(Decimal.self, forKey: .target)
            self = .total(target: target)
        } else {
            throw DecodingError.dataCorrupted(
                DecodingError.Context(
                    codingPath: container.codingPath,
                    debugDescription: "no recognised kind shape"))
        }
    }

    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        switch self {
        case .tick:
            _ = container.nestedContainer(keyedBy: EmptyKeys.self, forKey: .tick)
        case .number(let range):
            var payload = container.nestedContainer(keyedBy: RangeKeys.self, forKey: .number)
            if let range {
                try payload.encode(range.lowest, forKey: .lowest)
                try payload.encode(range.highest, forKey: .highest)
            }
        case .note:
            _ = container.nestedContainer(keyedBy: EmptyKeys.self, forKey: .note)
        case .total(let target):
            var payload = container.nestedContainer(keyedBy: TotalKeys.self, forKey: .total)
            try payload.encode(target, forKey: .target)
        }
    }
}

/// The wire shape of a `Commitment.Range`: a lowest and a highest, both required when present.
struct RangeRecord: Equatable, Hashable {
    var lowest: Decimal
    var highest: Decimal

    init(_ range: Commitment.Range) {
        lowest = range.lowest
        highest = range.highest
    }

    init(lowest: Decimal, highest: Decimal) {
        self.lowest = lowest
        self.highest = highest
    }

    func range() -> Commitment.Range? {
        Commitment.Range(lowest: lowest, highest: highest)
    }
}

/// One shift as a roster entry writes it: the day it took a due day from, the day it put it on and,
/// at forms at or after `RosterDocument.keepingsIntroducedInVersion`, whether a keeping made it.
struct ShiftRecord: Codable, Hashable {
    var from: DateRecord
    var to: DateRecord
    var keeping: Bool?

    init(from: CalendarDate, to: CalendarDate, keeping: Bool) {
        self.from = DateRecord(from)
        self.to = DateRecord(to)
        self.keeping = keeping
    }
}
