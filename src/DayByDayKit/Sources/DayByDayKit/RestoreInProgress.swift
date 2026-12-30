import Foundation

/// The state a restore keeps beside the record place before it writes anything, and undoes if it
/// stops before it is whole — mirroring `SaveInProgress`'s own place, but spanning all seven
/// places rather than two. `openspec/changes/restore-from-a-copy/design.md` § *Whole or nothing,
/// across a stop* (ADR-1056): "Before it writes anything, a restore keeps a restore in progress
/// beside the record place, in one atomic file. It holds the bytes that stood at the three places
/// and at the save-in-progress place, or that nothing stood there. The restore then takes away
/// the save in progress, writes the record, the roster and the one-offs, and takes the file away.
/// If a write fails, it puts the bytes back and takes the file away, and if that fails too the
/// file stays."
struct RestoreInProgress: Codable {
    let record: Data?
    let roster: Data?
    let oneOffs: Data?
    let saveInProgress: Data?
    /// The birthday place's own snapshot — `nil` where this restore in progress was written
    /// before restores wrote the birthday place at all (an older-form file), told apart from a
    /// snapshot of a birthday place that held nothing (`PlaceSnapshot(bytes: nil)`).
    /// `design.md` § *Migration*.
    let birthdayTicks: PlaceSnapshot?
    /// The happening place's own snapshot — `nil` where this restore in progress was written
    /// before restores wrote the happening place at all, told apart from a snapshot of a place
    /// that held nothing. `design.md` § *Migration*.
    var happenings: PlaceSnapshot?
    /// The present-idea place's own snapshot — `nil` where this restore in progress was written
    /// before restores wrote the present-idea place at all, told apart from a snapshot of a place
    /// that held nothing. `design.md` § *Migration*.
    var presentIdeas: PlaceSnapshot?
    /// The meal place's own snapshot — `nil` where this restore never wrote the meal place: its
    /// copy said nothing of meals, or it was kept before restores wrote that place. Nothing is
    /// put back there then, neither bytes nor "nothing stood there".
    var meals: PlaceSnapshot?

    /// Wraps a place's bytes, or that nothing stood there, so the outer `Data?` on
    /// `birthdayTicks` and `happenings` can carry a third meaning — "this restore in progress
    /// predates that place" — without colliding with "that place held nothing".
    struct PlaceSnapshot: Codable {
        let bytes: Data?
    }

    /// `restore-in-progress.json`, beside `recordPlace` — the same directory `SaveInProgress`
    /// keeps its own file in, so no initializer gains a parameter no caller ever chooses.
    static func place(besideRecordAt recordPlace: URL) -> URL {
        recordPlace.deletingLastPathComponent().appendingPathComponent("restore-in-progress.json")
    }

    /// The bytes at `place`, or `nil` where nothing stands there — never throws: a place this
    /// reads from before writing anything is read on a best-effort basis, and a place that cannot
    /// be read here fails the write that follows instead.
    private static func bytes(at place: URL) -> Data? {
        try? Data(contentsOf: place)
    }

    /// Puts `bytes` at `place`, or takes away whatever is there when `bytes` is `nil` — the one
    /// write both taking a snapshot's contents and rolling one back go through, so "nothing stood
    /// there" and "something stands there" are put back the same way they were read.
    private static func put(_ bytes: Data?, at place: URL) throws {
        guard let bytes else {
            if FileManager.default.fileExists(atPath: place.path) {
                try FileManager.default.removeItem(at: place)
            }
            return
        }
        try FileManager.default.createDirectory(
            at: place.deletingLastPathComponent(), withIntermediateDirectories: true)
        try bytes.write(to: place, options: .atomic)
    }

    /// Restores `copy` at `recordPlace`, `rosterPlace`, `oneOffPlace`, `birthdayPlace`,
    /// `happeningPlace`, `presentIdeaPlace` and `mealPlace`, whole or nothing: keeps a restore in
    /// progress beside `recordPlace` holding what stood at the seven places and at a save in
    /// progress, takes the save in progress away, writes the seven places in the forms they write
    /// now, and takes the restore in progress away. A copy that says nothing of meals has nothing
    /// to do with the meal place, which is neither written nor held. Throws where any write fails;
    /// the places and the save in progress are then put back as they were, and the restore in
    /// progress taken away —
    /// unless that itself fails, in which case the restore in progress stands, for
    /// `undoTornRestore` to put right when the places are next opened.
    ///
    /// `stoppingAfter` a number of the seven writes — record first, then roster, then one-offs,
    /// then the birthday ticks, then the happenings, then the present ideas, then the meals — stops after that
    /// many have happened, leaving the restore in progress standing and attempting no rollback:
    /// the test seam for a restore stopped before it was whole, on the same footing
    /// `SaveInProgress.keep` is for a save torn mid-change. `stoppingAfter: 7` stops with all seven
    /// written, the restore in progress still standing — the crash lands between the last write
    /// and the file being taken away.
    static func restore(
        _ copy: Copy, recordAt recordPlace: URL, rosterAt rosterPlace: URL,
        oneOffsAt oneOffPlace: URL, birthdayTicksAt birthdayPlace: URL,
        happeningsAt happeningPlace: URL? = nil, presentIdeasAt presentIdeaPlace: URL? = nil, mealsAt mealPlace: URL? = nil,
        stoppingAfter writes: Int? = nil
    ) throws {
        let happeningPlace =
            happeningPlace ?? DayScreen.happeningPlace(besideRecordAt: recordPlace)
        let presentIdeaPlace =
            presentIdeaPlace ?? DayScreen.presentIdeaPlace(besideRecordAt: recordPlace)
        let mealPlace = mealPlace ?? DayScreen.mealPlace(besideRecordAt: recordPlace)
        let saveInProgressPlace = SaveInProgress.place(besideRecordAt: recordPlace)
        let restoreInProgressPlace = Self.place(besideRecordAt: recordPlace)

        let snapshot = RestoreInProgress(
            record: bytes(at: recordPlace), roster: bytes(at: rosterPlace),
            oneOffs: bytes(at: oneOffPlace), saveInProgress: bytes(at: saveInProgressPlace),
            birthdayTicks: PlaceSnapshot(bytes: bytes(at: birthdayPlace)),
            happenings: PlaceSnapshot(bytes: bytes(at: happeningPlace)),
            presentIdeas: PlaceSnapshot(bytes: bytes(at: presentIdeaPlace)),
            meals: copy.meals.map { _ in PlaceSnapshot(bytes: bytes(at: mealPlace)) })

        do {
            let encoder = JSONEncoder()
            encoder.outputFormatting = [.sortedKeys]
            let data = try encoder.encode(snapshot)
            try FileManager.default.createDirectory(
                at: restoreInProgressPlace.deletingLastPathComponent(),
                withIntermediateDirectories: true)
            try data.write(to: restoreInProgressPlace, options: .atomic)
        } catch {
            throw RestoreInProgressError.cannotWrite
        }

        let document = CopyDocument(copy)
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.sortedKeys]

        do {
            try Self.put(nil, at: saveInProgressPlace)

            guard writes != 0 else { return }
            try Self.put(try encoder.encode(document.record), at: recordPlace)

            guard writes != 1 else { return }
            try Self.put(try encoder.encode(document.roster), at: rosterPlace)

            guard writes != 2 else { return }
            try Self.put(try encoder.encode(document.oneOffs), at: oneOffPlace)

            guard writes != 3 else { return }
            try Self.put(try encoder.encode(document.birthdayTicks), at: birthdayPlace)

            guard writes != 4 else { return }
            try Self.put(try encoder.encode(document.happenings), at: happeningPlace)

            guard writes != 5 else { return }
            try Self.put(try encoder.encode(document.presentIdeas), at: presentIdeaPlace)

            guard writes != 6 else { return }
            if let meals = document.meals {
                try Self.put(try encoder.encode(meals), at: mealPlace)
            }

            guard writes != 7 else { return }
            try Self.put(nil, at: restoreInProgressPlace)
        } catch {
            do {
                try Self.put(snapshot.record, at: recordPlace)
                try Self.put(snapshot.roster, at: rosterPlace)
                try Self.put(snapshot.oneOffs, at: oneOffPlace)
                try Self.put(snapshot.saveInProgress, at: saveInProgressPlace)
                try Self.put(snapshot.birthdayTicks?.bytes, at: birthdayPlace)
                try Self.put(snapshot.happenings?.bytes, at: happeningPlace)
                try Self.put(snapshot.presentIdeas?.bytes, at: presentIdeaPlace)
                if let mealSnapshot = snapshot.meals {
                    try Self.put(mealSnapshot.bytes, at: mealPlace)
                }
                try Self.put(nil, at: restoreInProgressPlace)
            } catch {
                // The restore in progress stands; `undoTornRestore` puts it right when the
                // places are next opened. `design.md` § *Whole or nothing, across a stop*.
            }
            throw RestoreInProgressError.cannotWrite
        }
    }

    /// Undoes a restore in progress beside `recordPlace`, putting back what it holds at
    /// `recordPlace`, `rosterPlace`, `oneOffPlace`, `birthdayPlace` and the save-in-progress
    /// place beside `recordPlace`, then taking the restore in progress away. Answers `true` where
    /// no restore in progress stood, or where one stood and was undone; `false` where one stands
    /// and could not be undone — it could not be read, or putting any place back, or taking the
    /// file away, failed. Never partly undoes one: every place it holds is put back before the
    /// file itself is taken away. A restore in progress kept before restores wrote the birthday
    /// place holds no snapshot of it (`birthdayTicks == nil`) and leaves the birthday place as it
    /// stands. `design.md` § *Migration*. One that holds no snapshot of the meal place — kept
    /// before restores wrote it, or by a restore of a copy that says nothing of meals — leaves that
    /// place as it stands too.
    static func undoTornRestore(
        recordAt recordPlace: URL, rosterAt rosterPlace: URL, oneOffsAt oneOffPlace: URL,
        birthdayTicksAt birthdayPlace: URL, happeningsAt happeningPlace: URL? = nil,
        presentIdeasAt presentIdeaPlace: URL? = nil, mealsAt mealPlace: URL? = nil
    ) -> Bool {
        let happeningPlace =
            happeningPlace ?? DayScreen.happeningPlace(besideRecordAt: recordPlace)
        let presentIdeaPlace =
            presentIdeaPlace ?? DayScreen.presentIdeaPlace(besideRecordAt: recordPlace)
        let mealPlace = mealPlace ?? DayScreen.mealPlace(besideRecordAt: recordPlace)
        let place = Self.place(besideRecordAt: recordPlace)

        guard FileManager.default.fileExists(atPath: place.path) else {
            return true
        }

        let snapshot: RestoreInProgress
        do {
            let data = try Data(contentsOf: place)
            snapshot = try JSONDecoder().decode(RestoreInProgress.self, from: data)
        } catch {
            return false
        }

        do {
            try Self.put(snapshot.record, at: recordPlace)
            try Self.put(snapshot.roster, at: rosterPlace)
            try Self.put(snapshot.oneOffs, at: oneOffPlace)
            try Self.put(
                snapshot.saveInProgress, at: SaveInProgress.place(besideRecordAt: recordPlace))
            if let birthdaySnapshot = snapshot.birthdayTicks {
                try Self.put(birthdaySnapshot.bytes, at: birthdayPlace)
            }
            if let happeningSnapshot = snapshot.happenings {
                try Self.put(happeningSnapshot.bytes, at: happeningPlace)
            }
            if let presentIdeaSnapshot = snapshot.presentIdeas {
                try Self.put(presentIdeaSnapshot.bytes, at: presentIdeaPlace)
            }
            if let mealSnapshot = snapshot.meals {
                try Self.put(mealSnapshot.bytes, at: mealPlace)
            }
            try Self.put(nil, at: place)
        } catch {
            return false
        }

        return true
    }
}

enum RestoreInProgressError: Error, Equatable, Sendable {
    case cannotWrite
}
