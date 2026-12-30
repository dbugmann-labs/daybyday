import Foundation

/// The versioned form a copy is written to and read from disk — its own form, independent of the
/// forms the three stores below it are written in, `design.md` § *A copy is the values, not the
/// files*. Nests `RecordDocument`, `RosterDocument` and `OneOffDocument` exactly as each is
/// written at its own place today, so what a copy holds for a store is byte-for-byte what that
/// store would write for the same value.
struct CopyDocument: Codable {
    /// The form this app writes. Independent of `RecordDocument.currentVersion`,
    /// `RosterDocument.currentVersion` and `OneOffDocument.currentVersion`: a copy's own form
    /// moves on its own schedule, so a later Story can version the copy without touching a store.
    /// 2 as of this Story: a copy now nests the birthday ticks beside the other three.
    /// `design.md` § *The copy's form moves to 2, and form 1 holds no ticks*.
    static let currentVersion = 5

    var version: Int
    var moment: MomentRecord
    var record: RecordDocument
    var roster: RosterDocument
    var oneOffs: OneOffDocument
    /// `nil` where this document was read at form 1, before a copy held birthday ticks at all —
    /// told apart from a form-2 document whose ticks fail to form, which is a damaged copy.
    var birthdayTicks: BirthdayDocument?
    /// `nil` where this document was read below form 3, before a copy held happenings at all —
    /// told apart from a form-3 document whose happenings fail to form, which is a damaged copy.
    var happenings: HappeningDocument?
    /// `nil` where this document was read below form 4, before a copy held present ideas at all —
    /// told apart from a form-4 document whose present ideas fail to form, which is a damaged copy.
    var presentIdeas: PresentIdeaDocument?
    /// `nil` where this document was read below form 5, before a copy held meals at all, and in
    /// one written for a copy that says nothing of them.
    var meals: MealDocument?

    /// Builds the document that exactly represents `copy`, each of the seven stores written in
    /// the form that store writes now.
    init(_ copy: Copy) {
        version = Self.currentVersion
        moment = MomentRecord(copy.moment)

        let parts = copy.history.recordDocumentParts()
        record = RecordDocument(
            ticks: parts.ticks, numbers: parts.numbers, notes: parts.notes,
            additions: parts.additions, declines: parts.declines)
        roster = RosterDocument(copy.roster)
        oneOffs = OneOffDocument(copy.oneOffs)
        birthdayTicks = BirthdayDocument(copy.birthdayTicks)
        happenings = HappeningDocument(copy.happenings)
        presentIdeas = PresentIdeaDocument(copy.presentIdeas)
        meals = copy.meals.map(MealDocument.init)
    }

    /// Re-forms `moment`, and the record, the roster, the one-offs, the birthday ticks and the
    /// happenings this document holds, through the same re-forming each of their own documents
    /// already does. `nil` if the moment or any one of the seven could not be formed. A document at
    /// form 1, from before a copy held birthday ticks, forms as holding none — `design.md` §
    /// *The copy's form moves to 2, and form 1 holds no ticks*; a document at form 2 or later
    /// with no birthday ticks, or ticks that do not form, forms as `nil`.
    func formCopy() -> Copy? {
        guard let formedMoment = moment.moment() else {
            return nil
        }
        guard let ticks = record.formTicks(), let numbers = record.formNumbers(),
            let notes = record.formNotes(), let additions = record.formAdditions(),
            let declines = record.formDeclines()
        else {
            return nil
        }
        guard let formedRoster = roster.formRoster()?.roster else {
            return nil
        }
        guard let formedOneOffs = oneOffs.formOneOffs() else {
            return nil
        }

        let formedBirthdayTicks: BirthdayTicks
        if version >= 2 {
            guard let birthdayTicks, let formed = BirthdayStore.formed(from: birthdayTicks) else {
                return nil
            }
            formedBirthdayTicks = formed
        } else {
            formedBirthdayTicks = BirthdayTicks()
        }

        let formedHappenings: Happenings
        if version >= 3 {
            guard let happenings, let formed = HappeningStore.formed(from: happenings) else {
                return nil
            }
            formedHappenings = formed
        } else {
            formedHappenings = Happenings()
        }

        let formedPresentIdeas: [String: [PresentIdea]]
        if version >= 4 {
            guard let presentIdeas, let formed = PresentIdeaStore.formed(from: presentIdeas) else {
                return nil
            }
            formedPresentIdeas = formed
        } else {
            formedPresentIdeas = [:]
        }

        let formedMeals: Meals?
        if version >= 5 {
            guard let formed = meals?.formMeals() else {
                return nil
            }
            formedMeals = formed
        } else {
            formedMeals = nil
        }

        var formedHistory = History()
        for tick in ticks {
            formedHistory.add(tick)
        }
        for number in numbers {
            formedHistory.add(number)
        }
        for note in notes {
            formedHistory.add(note)
        }
        for addition in additions {
            formedHistory.add(addition)
        }
        for decline in declines {
            formedHistory.add(decline)
        }

        return Copy(
            moment: formedMoment, history: formedHistory, roster: formedRoster,
            oneOffs: formedOneOffs, birthdayTicks: formedBirthdayTicks,
            happenings: formedHappenings, presentIdeas: formedPresentIdeas, meals: formedMeals)
    }

    /// Reads `data` as a copy — `openspec/changes/restore-from-a-copy/design.md` § *Reading a
    /// copy: the envelope decides, and a later version outranks damage*. Reads an envelope of
    /// this document's own `version` and `moment` first: where that does not read, or its form is
    /// below 1, `data` is not a copy; where it is above `currentVersion`, it is from a later
    /// version. Next come the envelopes of the seven nested stores, read independently of one
    /// another and of the rest of the document — any one of them holding a later form than that
    /// store reads makes the whole copy one from a later version, whatever state the other six
    /// are in. Only then is the whole document decoded and each store's own shape checked against its
    /// declared form, exactly as that store's `init(at:)` checks its own place; any failure there
    /// is a damaged copy.
    static func read(_ data: Data) -> Result<Copy, CommitmentsScreen.Refusal> {
        struct Envelope: Decodable {
            var version: Int
            var moment: MomentRecord
        }
        guard let envelope = try? JSONDecoder().decode(Envelope.self, from: data),
            envelope.version >= 1, let moment = envelope.moment.moment()
        else {
            return .failure(.notACopy)
        }
        guard envelope.version <= Self.currentVersion else {
            return .failure(.copyFromALaterVersion)
        }

        let storeEnvelopes = try? JSONDecoder().decode(StoreEnvelopes.self, from: data)
        if let recordVersion = storeEnvelopes?.record?.version,
            recordVersion > RecordDocument.currentVersion
        {
            return .failure(.copyFromALaterVersion)
        }
        if let rosterVersion = storeEnvelopes?.roster?.version,
            rosterVersion > RosterDocument.currentVersion
        {
            return .failure(.copyFromALaterVersion)
        }
        if let oneOffsVersion = storeEnvelopes?.oneOffs?.version,
            oneOffsVersion > OneOffDocument.currentVersion
        {
            return .failure(.copyFromALaterVersion)
        }
        if let birthdayTicksVersion = storeEnvelopes?.birthdayTicks?.version,
            birthdayTicksVersion > BirthdayDocument.currentVersion
        {
            return .failure(.copyFromALaterVersion)
        }

        if let happeningsVersion = storeEnvelopes?.happenings?.version,
            happeningsVersion > HappeningDocument.currentVersion
        {
            return .failure(.copyFromALaterVersion)
        }

        if let presentIdeasVersion = storeEnvelopes?.presentIdeas?.version,
            presentIdeasVersion > PresentIdeaDocument.currentVersion
        {
            return .failure(.copyFromALaterVersion)
        }

        if let mealsVersion = storeEnvelopes?.meals?.version,
            mealsVersion > MealDocument.currentVersion
        {
            return .failure(.copyFromALaterVersion)
        }

        guard let document = try? JSONDecoder().decode(CopyDocument.self, from: data),
            let formedRecord = RecordStore.formed(from: document.record),
            let formedRoster = RosterStore.formed(from: document.roster),
            let formedOneOffs = OneOffStore.formed(from: document.oneOffs)
        else {
            return .failure(.damagedCopy)
        }

        // A document at form 1, from before a copy held birthday ticks, holds none — `design.md`
        // § *The copy's form moves to 2, and form 1 holds no ticks*. A document at form 2 or
        // later with no birthday ticks, or ticks that do not form as their own shape, is damaged.
        let formedBirthdayTicks: BirthdayTicks
        if envelope.version >= 2 {
            guard let birthdayTicks = document.birthdayTicks,
                let formed = BirthdayStore.formed(from: birthdayTicks)
            else {
                return .failure(.damagedCopy)
            }
            formedBirthdayTicks = formed
        } else {
            formedBirthdayTicks = BirthdayTicks()
        }

        // Below form 3 a copy holds no happenings; at form 3 or later a missing or unformable
        // one is damaged.
        let formedHappenings: Happenings
        if envelope.version >= 3 {
            guard let happenings = document.happenings,
                let formed = HappeningStore.formed(from: happenings)
            else {
                return .failure(.damagedCopy)
            }
            formedHappenings = formed
        } else {
            formedHappenings = Happenings()
        }

        // Below form 4 a copy holds no present ideas; at form 4 or later a missing or unformable
        // one is damaged.
        let formedPresentIdeas: [String: [PresentIdea]]
        if envelope.version >= 4 {
            guard let presentIdeas = document.presentIdeas,
                let formed = PresentIdeaStore.formed(from: presentIdeas)
            else {
                return .failure(.damagedCopy)
            }
            formedPresentIdeas = formed
        } else {
            formedPresentIdeas = [:]
        }

        // Below form 5 a copy says nothing of meals, which is not the same as holding none; at
        // form 5 or later a missing or unformable one is damaged.
        let formedMeals: Meals?
        if envelope.version >= 5 {
            guard let formed = document.meals?.formMeals() else {
                return .failure(.damagedCopy)
            }
            formedMeals = formed
        } else {
            formedMeals = nil
        }

        // A commitment the nested roster held removed, in a form written before a commitment
        // could be deleted, is read as deleted — its records go with it, exactly as they would
        // reading that roster at its own place. `design.md` § *Migration*.
        var history = formedRecord
        _ = history.erase(formedRoster.erased)

        return .success(
            Copy(
                moment: moment, history: history, roster: formedRoster.roster,
                oneOffs: formedOneOffs, birthdayTicks: formedBirthdayTicks,
                happenings: formedHappenings, presentIdeas: formedPresentIdeas, meals: formedMeals))
    }

    /// The seven nested stores' own envelopes, each read independently — a store whose object is
    /// missing, or is not an object at all, answers `nil` for that store alone rather than failing
    /// the whole decode, so a broken record does not hide a roster written in a later form.
    private struct StoreEnvelopes: Decodable {
        var record: RecordDocumentEnvelope?
        var roster: RosterDocumentEnvelope?
        var oneOffs: OneOffDocumentEnvelope?
        var birthdayTicks: BirthdayDocumentEnvelope?
        var happenings: HappeningDocumentEnvelope?
        var presentIdeas: PresentIdeaDocumentEnvelope?
        var meals: MealDocumentEnvelope?

        private enum CodingKeys: String, CodingKey {
            case record, roster, oneOffs, birthdayTicks, happenings, presentIdeas, meals
        }

        init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            record = try? container.decode(RecordDocumentEnvelope.self, forKey: .record)
            roster = try? container.decode(RosterDocumentEnvelope.self, forKey: .roster)
            oneOffs = try? container.decode(OneOffDocumentEnvelope.self, forKey: .oneOffs)
            birthdayTicks = try? container.decode(
                BirthdayDocumentEnvelope.self, forKey: .birthdayTicks)
            happenings = try? container.decode(
                HappeningDocumentEnvelope.self, forKey: .happenings)
            presentIdeas = try? container.decode(
                PresentIdeaDocumentEnvelope.self, forKey: .presentIdeas)
            meals = try? container.decode(MealDocumentEnvelope.self, forKey: .meals)
        }
    }
}

/// The wire shape of a `Moment`: a `DateRecord` day beside the hour and the minute, exactly as
/// `Moment` itself holds them.
struct MomentRecord: Codable {
    var day: DateRecord
    var hour: Int
    var minute: Int

    init(_ moment: Moment) {
        day = DateRecord(moment.day)
        hour = moment.hour
        minute = moment.minute
    }

    func moment() -> Moment? {
        guard let calendarDay = day.calendarDate() else {
            return nil
        }
        return Moment(on: calendarDay, hour: hour, minute: minute)
    }
}
